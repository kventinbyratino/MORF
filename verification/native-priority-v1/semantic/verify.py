#!/usr/bin/env python3
"""Focused differential observer; compiler and performance workloads are external.

Each directory contains arithmetic/divide/remainder/loop/syscall subdirectories
with program.elf generated from the canonical fixtures by the real MORF pipeline.
Only the selected helper-free compiler profile differs between directories.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MIN = -(1 << 63)
MAX = (1 << 63) - 1
CASES = {
    "arithmetic": [(5, 7), (-7, 3), (0, 0), (MAX, 1), (MIN, -1),
                   (0, MIN), (3037000500, 3037000500)],
    "divide": [(7, 3), (-7, 3), (7, -3), (MIN, 1), (1, 0), (MIN, -1)],
    "remainder": [(7, 3), (-7, 3), (7, -3), (MIN, 1), (1, 0), (MIN, -1)],
    "loop": [(0, 7), (1, 7), (4, -7), (1, MAX), (2, MAX // 2 + 1)],
    "syscall": [(5, 7), (-7, 3), (0, 0), (3037000500, 3037000500), (0, MIN)],
}
STATIC_STEPS = {"arithmetic": 15, "divide": 7, "remainder": 7, "syscall": 12}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def arithmetic_overflows(value):
    return not MIN <= value <= MAX


def fault(pc, arena2=0, arena3=0, kind=6):
    return {"fault_kind": kind, "fault_pc": pc, "arena2": arena2, "arena3": arena3}


def expected(name, x, y, pid):
    """Independent mathematical checks for fully funded calls, not an IR VM."""
    if name == "arithmetic":
        a = x + y
        if arithmetic_overflows(a):
            return fault(6)
        b = x - y
        if arithmetic_overflows(b):
            return fault(9, a)
        value = x * y
        if arithmetic_overflows(value):
            return fault(11, a, b)
        return {"fault_kind": 0, "result": value, "executed": 15,
                "arena2": a, "arena3": b}
    if name in ("divide", "remainder"):
        if y == 0:
            return fault(5, kind=7)
        if x == MIN and y == -1:
            return fault(5)
        quotient = (abs(x) // abs(y)) * (-1 if (x < 0) != (y < 0) else 1)
        value = quotient if name == "divide" else x - quotient * y
        return {"fault_kind": 0, "result": value, "executed": 7,
                "arena2": 0, "arena3": 0}
    if name == "loop":
        total, seed = 0, y
        for _ in range(max(x, 0)):
            total += seed
            if arithmetic_overflows(total):
                return fault(10)
            seed += 1
            if arithmetic_overflows(seed):
                return fault(11)
        return {"fault_kind": 0, "result": total, "executed": 13 + 6 * max(x, 0),
                "arena2": 0, "arena3": 0}
    if name == "syscall":
        added = x + y
        if arithmetic_overflows(added):
            return fault(5)
        multiplied = x * y
        if arithmetic_overflows(multiplied):
            return fault(8)
        subtracted = pid - added
        if arithmetic_overflows(subtracted):
            return fault(9)
        value = subtracted + multiplied
        if arithmetic_overflows(value):
            return fault(10)
        return {"fault_kind": 0, "result": value, "executed": 12,
                "arena2": 0, "arena3": 0}
    raise ValueError(name)


def invoke(observer, elf, fuel, x, y):
    command = [str(observer), str(elf), str(fuel), str(x), str(y)]
    process = subprocess.run(command, capture_output=True, timeout=3, text=True)
    if process.returncode or process.stderr:
        raise RuntimeError({"command": command, "exit": process.returncode,
                            "stdout": process.stdout, "stderr": process.stderr})
    record = json.loads(process.stdout)
    needed = {"result", "fuel_remaining", "executed", "fault_pc", "fault_kind",
              "arena2", "arena3", "pid"}
    if set(record) != needed or any(type(v) is not int for v in record.values()):
        raise RuntimeError({"malformed_observer_record": record})
    return record


def compare(name, fuel, x, y, left, right):
    errors = []
    for key in ("fault_kind", "arena2", "arena3"):
        if left[key] != right[key]:
            errors.append(f"profile mismatch: {key}")
    if left["fault_kind"] or right["fault_kind"]:
        if left["fault_pc"] != right["fault_pc"]:
            errors.append("profile mismatch: fault_pc")
    else:
        for key in ("executed", "fuel_remaining"):
            if left[key] != right[key]:
                errors.append(f"profile mismatch: {key}")
        a = left["result"] - (left["pid"] if name == "syscall" else 0)
        b = right["result"] - (right["pid"] if name == "syscall" else 0)
        if a != b:
            errors.append("profile mismatch: result (PID-normalized when applicable)")
    for profile, row in (("none", left), ("speed", right)):
        if row["fault_kind"] == 1:
            if row["fuel_remaining"] != 0 or row["executed"] != fuel:
                errors.append(f"{profile}: incorrect exhausted-fuel accounting")
        if row["fault_kind"] == 0:
            if row["fuel_remaining"] + row["executed"] != fuel:
                errors.append(f"{profile}: incorrect success accounting")
        if fuel == 1000 or row["fault_kind"] == 0:
            target = expected(name, x, y, row["pid"])
            for key, value in target.items():
                if row[key] != value:
                    errors.append(f"{profile}: independent oracle {key}, expected {value}, got {row[key]}")
    return errors


def display_path(path):
    return str(path.relative_to(ROOT) if path.is_relative_to(ROOT) else path)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--observer", type=Path, default=HERE / "observe_elf")
    parser.add_argument("--none-dir", required=True, type=Path)
    parser.add_argument("--speed-dir", required=True, type=Path)
    parser.add_argument("--output", type=Path, default=HERE / "results-v1.json")
    args = parser.parse_args()
    if args.output.exists():
        parser.error("output already exists; preserve previous observations")
    observer = args.observer.resolve()
    profiles = {"none": args.none_dir.resolve(), "speed": args.speed_dir.resolve()}
    binaries = {profile: {name: directory / name / "program.elf" for name in CASES}
                for profile, directory in profiles.items()}
    for paths in binaries.values():
        for path in paths.values():
            if not path.is_file():
                parser.error(f"missing generated binary: {path}")
    frozen = json.loads((HERE / "frozen.json").read_text())
    changes = {name: sha(ROOT / name) != details["sha256"]
               for name, details in frozen["files"].items()}
    allowed = {"selfhost/morf_only/modules/native_inputs.ir.i64",
               "selfhost/morf_only/modules/engine_elf.ir.i64"}
    unexpected_changes = [name for name, changed in changes.items() if changed and name not in allowed]
    result = {
        "schema": "morf.native_priority.semantic.results.v1",
        "started_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "profiles": {profile: {name: {"path": display_path(path),
                                       "sha256": sha(path), "bytes": path.stat().st_size}
                               for name, path in paths.items()}
                     for profile, paths in binaries.items()},
        "observer_sha256": sha(observer),
        "observer_source_sha256": sha(HERE / "observe_elf.c"),
        "fixture_sha256": {name: sha(HERE / "fixtures" / f"{name}.morf.txt") for name in CASES},
        "frozen_changes": changes,
        "unexpected_frozen_changes": unexpected_changes,
        "arithmetic_fault_counter_policy": "captured but not required identical; failed calls do not expose partial state/statistics in public contract",
        "observations": [], "failures": [], "passed": False,
    }
    try:
        if unexpected_changes:
            raise RuntimeError(f"frozen files changed unexpectedly: {unexpected_changes}")
        for name, cases in CASES.items():
            for x, y in cases:
                step_bound = 13 + 6 * max(x, 0) if name == "loop" else STATIC_STEPS[name]
                fuels = list(range(step_bound + 2)) + [1000]
                for fuel in fuels:
                    a = invoke(observer, binaries["none"][name], fuel, x, y)
                    b = invoke(observer, binaries["speed"][name], fuel, x, y)
                    row = {"fixture": name, "input": [x, y], "fuel": fuel,
                           "none": a, "speed": b}
                    result["observations"].append(row)
                    errors = compare(name, fuel, x, y, a, b)
                    if errors:
                        result["failures"].append({"observation_index": len(result["observations"]) - 1,
                                                   "errors": errors})
                        raise RuntimeError(f"semantic mismatch in {name}, input {(x, y)}, fuel {fuel}: {errors}")
            print(f"verified {name}: {len(cases)} input pairs", flush=True)
        result["passed"] = True
    except Exception as error:
        result["exception"] = {"type": type(error).__name__, "message": str(error)}
        raise
    finally:
        result["finished_utc"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
        result["observations_count"] = len(result["observations"])
        result["native_invocations"] = 2 * len(result["observations"])
        with args.output.open("x") as output:
            json.dump(result, output, indent=2)
            output.write("\n")
    print(f"PASS {result['observations_count']} paired observations; {result['native_invocations']} native calls", flush=True)


if __name__ == "__main__":
    main()
