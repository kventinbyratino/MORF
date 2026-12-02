#!/usr/bin/env python3
"""Bounded measurement driver; never an operational MORF compiler/runtime.

MORF parses its source and performs analysis, lowering, emission and ELF writing.
Python only frames existing sections, controls processes and records observations.
No Evolution command is implemented here.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import random
import select
import statistics
import struct
import subprocess
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
ENGINE = ROOT / "bin/morf-engine"
MODULES = ROOT / "selfhost/morf_only/modules"


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def write_json(path, value):
    Path(path).write_text(json.dumps(value, indent=2) + "\n")


def read_exact(stream, count, timeout=60):
    deadline = time.monotonic() + timeout
    result = bytearray()
    while len(result) < count:
        remaining = deadline - time.monotonic()
        if remaining <= 0 or not select.select([stream], [], [], remaining)[0]:
            raise TimeoutError(f"read timed out after {timeout}s: {len(result)}/{count}")
        part = os.read(stream.fileno(), count - len(result))
        if not part:
            raise RuntimeError(f"unexpected EOF: {bytes(result)!r}")
        result.extend(part)
    return bytes(result)


def read_line(stream, timeout=120):
    deadline = time.monotonic() + timeout
    result = bytearray()
    while len(result) < 4096:
        result.extend(read_exact(stream, 1, max(0.001, deadline - time.monotonic())))
        if result[-1] == 10:
            return result.decode("ascii").strip()
    raise RuntimeError("oversized response")


def rss_snapshot(pid):
    text = Path(f"/proc/{pid}/status").read_text()
    values = {}
    for line in text.splitlines():
        key, _, value = line.partition(":")
        if key in ("VmRSS", "VmHWM", "VmSize", "VmData", "VmExe"):
            values[key + "_bytes"] = int(value.split()[0]) * 1024
    if not values.get("VmHWM_bytes"):
        raise RuntimeError("missing VmHWM")
    return values


class Morf:
    def __init__(self):
        self.proc = subprocess.Popen([str(ENGINE)], cwd=ROOT, stdin=subprocess.PIPE,
                                     stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                     bufsize=0)
        self.log = []
        try:
            self.ready = read_line(self.proc.stdout)
            if not self.ready.startswith("READY 0 "):
                raise RuntimeError(self.ready)
        except BaseException:
            self.abort()
            raise

    def command(self, command, timeout=120):
        start = time.perf_counter_ns()
        self.proc.stdin.write((command + "\n").encode("ascii"))
        reply = read_line(self.proc.stdout, timeout)
        elapsed = time.perf_counter_ns() - start
        self.log.append({"command": command, "reply": reply, "wall_ns": elapsed})
        if not reply.startswith("OK "):
            raise RuntimeError(f"{command}: {reply}")
        return reply, elapsed

    def close(self):
        self.proc.stdin.write(b"exit\n")
        bye = read_line(self.proc.stdout)
        code = self.proc.wait(timeout=5)
        error = self.proc.stderr.read()
        if code or error or not bye.startswith("BYE "):
            raise RuntimeError((code, bye, error))
        return bye

    def abort(self):
        if self.proc.poll() is None:
            self.proc.kill()
        self.proc.wait(timeout=5)


def envelope(path, mode, *sections):
    parts = [Path(p).read_bytes() for p in sections]
    if len(parts) > 4 or any(len(p) % 8 for p in parts):
        raise ValueError("invalid section lengths")
    lengths = [len(p) // 8 for p in parts] + [0] * (4 - len(parts))
    with Path(path).open("xb") as out:
        out.write(struct.pack("<7q", 1297044115, 1, mode, *lengths))
        for part in parts:
            out.write(part)


def build_morf():
    out = HERE / "build/morf"
    out.mkdir(parents=True, exist_ok=False)
    engine_hash = sha(ENGINE)
    engine = Morf()
    try:
        for kind in ("scalar", "array"):
            for mode in ("vm", "native"):
                stem = f"{kind}_{mode}"
                engine.command(f"runb {MODULES}/parser.ir.i64 {HERE}/workloads/{stem}.morf.txt {out}/{stem}.ir.i64")
            p = out / kind
            p.mkdir()
            ir = out / f"{kind}_native.ir.i64"
            engine.command(f"run {MODULES}/analysis.ir.i64 {ir} {p}/analysis.i64")
            envelope(p / "lowering.sections.i64", 0, ir, p / "analysis.i64")
            engine.command(f"run {MODULES}/native_inputs.ir.i64 {p}/lowering.sections.i64 {p}/lowering.input.i64")
            engine.command(f"run {MODULES}/native_lowering.ir.i64 {p}/lowering.input.i64 {p}/lowering.i64")
            envelope(p / "emitter.sections.i64", 1, p / "lowering.i64")
            engine.command(f"run {MODULES}/native_inputs.ir.i64 {p}/emitter.sections.i64 {p}/emitter.input.i64")
            engine.command(f"run {MODULES}/native_emitter.ir.i64 {p}/emitter.input.i64 {p}/emitted.i64")
            envelope(p / "elf.sections.i64", 2, ir, MODULES / "optimizer.ir.i64", p / "lowering.i64", p / "emitted.i64")
            engine.command(f"run {MODULES}/native_inputs.ir.i64 {p}/elf.sections.i64 {p}/elf.input.i64")
            engine.command(f"runp {MODULES}/engine_elf.ir.i64 {p}/elf.input.i64 {p}/{kind}.elf")
            print(f"built MORF {kind}", flush=True)
        bye = engine.close()
        if sha(ENGINE) != engine_hash:
            raise RuntimeError("engine changed")
        record = {
            "engine_sha256": engine_hash, "ready": engine.ready, "bye": bye,
            "revision": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(),
            "commands": engine.log,
            "module_sha256": {name: sha(MODULES / f"{name}.ir.i64") for name in
                              ("parser", "analysis", "native_inputs", "native_lowering", "native_emitter", "engine_elf", "optimizer")},
            "workload_sha256": {p.name: sha(p) for p in sorted((HERE / "workloads").glob("*.morf.txt"))},
            "files": {str(p.relative_to(out)): {"bytes": p.stat().st_size, "sha256": sha(p)} for p in sorted(out.rglob("*")) if p.is_file()},
        }
        write_json(out / "manifest.json", record)
    except BaseException:
        write_json(out / "failure.json", {"commands": engine.log})
        engine.abort()
        raise


def expected(kind, n, seed):
    if kind == "scalar":
        return seed * pow(48271, n, 2147483647) % 2147483647
    return sum(((17 * i + seed) % 1009) - 504 for i in range(n))


def native_once(engine, kind, n, seed):
    if engine == "morf_native":
        argv = [str(HERE / f"build/morf/{kind}/{kind}.elf")]
    else:
        argv = [str(HERE / f"build/{engine}"), kind]
    start = time.perf_counter_ns()
    proc = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                            stderr=subprocess.PIPE, bufsize=0)
    try:
        proc.stdin.write(struct.pack("<2q", n, seed))
        raw = read_exact(proc.stdout, 16)
        output_wall_ns = time.perf_counter_ns() - start
        checksum, elapsed = struct.unpack("<2q", raw)
        memory = rss_snapshot(proc.pid)
        proc.stdin.write(b"\x01")
        proc.stdin.close()
        code = proc.wait(timeout=5)
        error = proc.stderr.read()
        extra = proc.stdout.read()
        if code or error or extra:
            raise RuntimeError((argv, code, error, extra))
        if checksum != expected(kind, n, seed) or elapsed < 0:
            raise RuntimeError((argv, n, seed, checksum, elapsed))
        return {"engine": engine, "kind": kind, "n": n, "seed": seed,
                "checksum": checksum, "kernel_ns": elapsed,
                "spawn_to_output_ns": output_wall_ns, **memory}
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait(timeout=5)


def vm_once(kind, n, seed, out, ordinal):
    inpath = out / f"vm-{ordinal}.input.i64"
    outpath = out / f"vm-{ordinal}.output.i64"
    inpath.write_bytes(struct.pack("<2q", n, seed))
    engine = Morf()
    try:
        baseline = rss_snapshot(engine.proc.pid)
        ir = HERE / f"build/morf/{kind}_vm.ir.i64"
        reply, elapsed = engine.command(f"run {ir} {inpath} {outpath}")
        memory = rss_snapshot(engine.proc.pid)
        raw = outpath.read_bytes()
        if len(raw) != 8:
            raise RuntimeError(f"unexpected VM output length: {len(raw)}")
        checksum = struct.unpack("<q", raw)[0]
        if checksum != expected(kind, n, seed):
            raise RuntimeError((kind, n, seed, checksum))
        bye = engine.close()
        return {"engine": "morf_vm", "kind": kind, "n": n, "seed": seed,
                "checksum": checksum, "request_ns": elapsed, "reply": reply,
                "guest_instructions": int(reply.split()[1]), "baseline": baseline,
                "ready": engine.ready, "bye": bye, **memory}
    finally:
        engine.abort()


def summarize(samples):
    groups = {}
    for row in samples:
        if row.get("warmup"):
            continue
        key = (row["engine"], row["kind"], row["n"])
        groups.setdefault(key, []).append(row)
    results = []
    for (engine, kind, n), rows in sorted(groups.items()):
        item = {"engine": engine, "kind": kind, "n": n, "samples": len(rows)}
        for key in ("kernel_ns", "request_ns", "spawn_to_output_ns", "VmHWM_bytes", "VmRSS_bytes"):
            if key in rows[0]:
                values = [r[key] for r in rows]
                item[key] = {"median": statistics.median(values), "min": min(values), "max": max(values)}
        results.append(item)
    return results


def benchmark(args):
    out = HERE / args.output
    out.mkdir(parents=True, exist_ok=False)
    before = sha(ENGINE)
    allowed = sorted(os.sched_getaffinity(0))
    chosen = allowed[0]
    os.sched_setaffinity(0, {chosen})
    cpuinfo = Path("/proc/cpuinfo").read_text()
    cpu = next(x.split(":", 1)[1].strip() for x in cpuinfo.splitlines() if x.startswith("model name"))
    meta = {"started_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
            "user_timezone": "Asia/Yekaterinburg", "cpu": cpu, "cpu_affinity": [chosen],
            "allowed_cpus_before_pin": allowed, "platform": platform.platform(),
            "engine_sha256": before,
            "base_revision": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip(),
            "n": args.n, "seeds": args.seeds, "repetitions": args.repetitions,
            "warmups": args.warmups, "vm_repetitions": args.vm_repetitions,
            "native_time_boundary": "CLOCK_MONOTONIC around allocation, algorithm and free; excludes input/output/startup/ACK",
            "vm_time_boundary": "request write to OK in ready engine; includes load, validate, VM execution and output fsync; excludes startup",
            "memory_boundary": "/proc/PID/status VmHWM after result, before native ACK or engine exit; whole process, not payload only",
            "argv": list(os.sys.argv)}
    write_json(out / "metadata.json", meta)
    samples = []
    try:
        if not args.vm_only:
            # Tiny edge cases are correctness probes, never performance samples.
            probes = []
            for kind in ("scalar", "array"):
                for n, seed in ((0, 1), (1, 65535), (17, 257)):
                    for engine in ("morf_native", "rust", "c"):
                        probes.append(native_once(engine, kind, n, seed))
            write_json(out / "correctness.json", probes)
            rng = random.Random(20261202)
            for kind in ("scalar", "array"):
                for seed in args.seeds:
                    for repetition in range(-args.warmups, args.repetitions):
                        order = ["morf_native", "rust", "c"]
                        rng.shuffle(order)
                        for engine in order:
                            row = native_once(engine, kind, args.n, seed)
                            row.update(repetition=repetition, warmup=repetition < 0)
                            samples.append(row)
                    write_json(out / "samples.json", samples)
                    print(f"native complete {kind} n={args.n} seed={seed}", flush=True)
        for kind in ("scalar", "array"):
            for repetition in range(args.vm_repetitions):
                row = vm_once(kind, args.n, args.seeds[0], out, len(samples))
                row.update(repetition=repetition, warmup=False)
                samples.append(row)
                write_json(out / "samples.json", samples)
                print(f"VM complete {kind} rep={repetition} request_ms={row['request_ns']/1e6:.3f}", flush=True)
        if sha(ENGINE) != before:
            raise RuntimeError("engine changed")
        meta["finished_utc"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
        meta["engine_unchanged"] = True
        write_json(out / "metadata.json", meta)
        write_json(out / "summary.json", summarize(samples))
        print(json.dumps(summarize(samples), indent=2), flush=True)
    except BaseException as exc:
        write_json(out / "samples.json", samples)
        write_json(out / "failure.json", {"type": type(exc).__name__, "message": str(exc)})
        raise


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("action", choices=("build", "bench"))
    parser.add_argument("--output", default="results-v1")
    parser.add_argument("--n", type=int, default=262144)
    parser.add_argument("--seeds", type=int, nargs="+", default=[17, 257, 65521])
    parser.add_argument("--repetitions", type=int, default=7)
    parser.add_argument("--warmups", type=int, default=2)
    parser.add_argument("--vm-repetitions", type=int, default=3)
    parser.add_argument("--vm-only", action="store_true")
    args = parser.parse_args()
    if not 0 <= args.n <= 1048576 or any(not 1 <= s <= 65535 for s in args.seeds):
        parser.error("input outside fixture domain")
    if args.action == "build":
        build_morf()
    else:
        benchmark(args)


if __name__ == "__main__":
    main()
