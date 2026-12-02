#!/usr/bin/env python3
"""Fresh, interleaved comparison against the retained immutable native corpus."""
from __future__ import annotations

import argparse
from functools import lru_cache
import hashlib
import importlib.util
import json
import math
import os
from pathlib import Path
import platform
import random
import statistics
import struct
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OLD = ROOT / "bench/morf-only-comparison"
FROZEN = ROOT / "verification/native-priority-v1/semantic/frozen.json"
SPEC = importlib.util.spec_from_file_location("morf_retained_comparison", OLD / "run.py")
HELPERS = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(HELPERS)
N = 1048576
SEEDS = (17, 257, 65521)
REPETITIONS = 7
WARMUPS = 2


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def dump(path, value):
    Path(path).write_text(json.dumps(value, indent=2) + "\n")


def immutable_hashes():
    expected = json.loads(FROZEN.read_text())["files"]
    result = {}
    for relative, meta in expected.items():
        if relative == "bin/morf-engine" or relative.startswith("bench/morf-only-comparison/"):
            path = ROOT / relative
            actual = sha(path)
            if actual != meta["sha256"]:
                raise RuntimeError(f"frozen artifact changed: {relative}")
            result[relative] = actual
    return result


@lru_cache(maxsize=None)
def checksum(kind, n, seed):
    if kind == "scalar":
        return seed * pow(48271, n, 2147483647) % 2147483647
    return sum(((17 * i + seed) % 1009) - 504 for i in range(n))


def run_one(argv, engine, kind, seed):
    start = time.perf_counter_ns()
    proc = subprocess.Popen(argv, cwd=ROOT, stdin=subprocess.PIPE,
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE, bufsize=0)
    try:
        proc.stdin.write(struct.pack("<2q", N, seed))
        raw = HELPERS.read_exact(proc.stdout, 16, timeout=30)
        outer = time.perf_counter_ns() - start
        value, elapsed = struct.unpack("<2q", raw)
        memory = HELPERS.rss_snapshot(proc.pid)
        proc.stdin.write(b"\x01")
        proc.stdin.close()
        code = proc.wait(timeout=5)
        extra, error = proc.stdout.read(), proc.stderr.read()
        if code or extra or error:
            raise RuntimeError(f"{engine}/{kind}: exit={code}, stdout={extra!r}, stderr={error!r}")
        if value != checksum(kind, N, seed) or elapsed <= 0:
            raise RuntimeError(f"{engine}/{kind}: invalid result {value}, elapsed={elapsed}")
        return {"engine": engine, "kind": kind, "n": N, "seed": seed,
                "checksum": value, "kernel_ns": elapsed,
                "spawn_to_output_ns": outer, **memory}
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait(timeout=5)


def stats(values):
    return {"median": statistics.median(values), "min": min(values),
            "max": max(values), "samples": len(values)}


def summarize(samples):
    groups, pooled = {}, {}
    for row in samples:
        if row["warmup"]:
            continue
        groups.setdefault((row["engine"], row["kind"], row["seed"]), []).append(row)
        pooled.setdefault((row["engine"], row["kind"]), []).append(row)
    fields = ("kernel_ns", "spawn_to_output_ns", "VmHWM_bytes", "VmRSS_bytes")
    per_seed = [{"engine": e, "kind": k, "seed": s,
                 **{f: stats([r[f] for r in rows]) for f in fields}}
                for (e, k, s), rows in sorted(groups.items())]
    summary = [{"engine": e, "kind": k,
                **{f: stats([r[f] for r in rows]) for f in fields}}
               for (e, k), rows in sorted(pooled.items())]
    by_case = {(r["engine"], r["kind"], r["seed"]): r for r in per_seed}
    comparisons = []
    for kind in ("scalar", "array"):
        for seed in SEEDS:
            rows = {e: by_case[e, kind, seed] for e in ("baseline", "candidate", "rust", "c")}
            before = rows["baseline"]["kernel_ns"]["median"]
            after = rows["candidate"]["kernel_ns"]["median"]
            comparisons.append({"kind": kind, "seed": seed,
                                "baseline_over_candidate": before / after,
                                "candidate_over_baseline": after / before,
                                "candidate_over_rust": after / rows["rust"]["kernel_ns"]["median"],
                                "candidate_over_c": after / rows["c"]["kernel_ns"]["median"],
                                "baseline_peak_rss_bytes": rows["baseline"]["VmHWM_bytes"]["median"],
                                "candidate_peak_rss_bytes": rows["candidate"]["VmHWM_bytes"]["median"]})
    geomean = math.exp(statistics.mean(math.log(r["baseline_over_candidate"]) for r in comparisons))
    no_material_regression = all(r["candidate_over_baseline"] <= 1.05 for r in comparisons)
    gate = {"geometric_mean_speedup": geomean, "minimum_speedup": 1.05,
            "maximum_allowed_case_time_ratio": 1.05,
            "no_case_above_regression_limit": no_material_regression,
            "performance_gate_passed": geomean >= 1.05 and no_material_regression,
            "semantic_gate": "separately required; see verification/native-priority-v1/semantic",
            "comparisons": comparisons}
    return {"summary": summary, "per_seed": per_seed, "gate": gate}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--candidate-scalar", required=True, type=Path)
    parser.add_argument("--candidate-array", required=True, type=Path)
    parser.add_argument("--candidate-label", required=True)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    out = args.output.resolve()
    if not out.is_relative_to(ROOT):
        parser.error("output must be inside the MORF worktree")
    before = immutable_hashes()
    candidates = {"scalar": args.candidate_scalar.resolve(), "array": args.candidate_array.resolve()}
    for path in candidates.values():
        if not path.is_file() or path.is_symlink() or not os.access(path, os.X_OK):
            parser.error(f"candidate is not an executable regular file: {path}")
    out.mkdir(parents=True, exist_ok=False)
    allowed = sorted(os.sched_getaffinity(0))
    os.sched_setaffinity(0, {allowed[0]})
    cpu = next(x.split(":", 1)[1].strip() for x in Path("/proc/cpuinfo").read_text().splitlines()
               if x.startswith("model name"))
    binaries = {"baseline": {kind: OLD / f"build/morf/{kind}/{kind}.elf" for kind in candidates},
                "candidate": candidates,
                "rust": {kind: OLD / "build/rust" for kind in candidates},
                "c": {kind: OLD / "build/c" for kind in candidates}}
    file_records = {e: {kind: {"path": str(p.relative_to(ROOT)) if p.is_relative_to(ROOT) else str(p),
                              "sha256": sha(p), "bytes": p.stat().st_size}
                       for kind, p in paths.items()} for e, paths in binaries.items()}
    meta = {"schema": "morf.native_priority.measurement.v1",
            "started_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
            "user_timezone": "Asia/Yekaterinburg", "cpu": cpu, "cpu_affinity": [allowed[0]],
            "platform": platform.platform(), "candidate_label": args.candidate_label,
            "baseline_label": "retained standalone mode 0 ELF from original source 5cf04a4e",
            "n": N, "seeds": SEEDS, "repetitions": REPETITIONS, "warmups": WARMUPS,
            "immutable_hashes": before, "binaries": file_records,
            "protocol_sha256": sha(HERE / "PROTOCOL.md"),
            "driver_sha256": sha(Path(__file__)),
            "working_revision": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(),
            "working_changes": subprocess.check_output(["git", "status", "--short"], cwd=ROOT, text=True),
            "argv": sys.argv,
            "kernel_time_boundary": "internal CLOCK_MONOTONIC around allocation/kernel/free",
            "memory_boundary": "child process VmHWM after result, before ACK; whole-process RSS",
            "seed_for_interleaving": 20261202}
    dump(out / "metadata.json", meta)
    samples = []
    rng = random.Random(20261202)
    try:
        with (out / "samples.jsonl").open("x") as journal:
            for kind in ("scalar", "array"):
                for seed in SEEDS:
                    checksum(kind, N, seed)
                    for repetition in range(-WARMUPS, REPETITIONS):
                        order = ["baseline", "candidate", "rust", "c"]
                        rng.shuffle(order)
                        for engine in order:
                            argv = [str(binaries[engine][kind])]
                            if engine in ("rust", "c"):
                                argv.append(kind)
                            row = run_one(argv, engine, kind, seed)
                            row.update(repetition=repetition, warmup=repetition < 0)
                            samples.append(row)
                            journal.write(json.dumps(row) + "\n")
                            journal.flush()
                    print(f"completed {kind} seed={seed}", flush=True)
        immutable_hashes()
        for engine, paths in binaries.items():
            for kind, path in paths.items():
                if sha(path) != file_records[engine][kind]["sha256"]:
                    raise RuntimeError("benchmark executable changed during measurements")
        dump(out / "samples.json", samples)
        result = summarize(samples)
        dump(out / "results.json", result)
        meta["finished_utc"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
        meta["all_checksums_passed"] = True
        meta["immutable_artifacts_unchanged"] = True
        dump(out / "metadata.json", meta)
        print(json.dumps(result, indent=2), flush=True)
    except BaseException as error:
        dump(out / "failure.json", {"type": type(error).__name__, "message": str(error),
                                    "completed_samples": len(samples)})
        dump(out / "samples.json", samples)
        raise


if __name__ == "__main__":
    main()
