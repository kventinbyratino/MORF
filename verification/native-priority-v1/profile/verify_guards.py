#!/usr/bin/env python3
"""Negative native compiler boundary checks; Python is only a test transport.

Run from any directory with a fresh output directory argument. The successful
scalar-speed build must already exist. All validation executes in MORF modules.
No source compilation, code generation, instruction selection or ELF patching
is implemented by this test harness. Malformed protocol inputs are intentional.
"""
from __future__ import annotations

import argparse
import importlib.util
import json
from pathlib import Path
import struct

ROOT = Path(__file__).resolve().parents[3]


def read_words(path):
    raw = Path(path).read_bytes()
    if len(raw) % 8:
        raise ValueError(f"not an i64-word file: {path}")
    return list(struct.unpack("<" + "q" * (len(raw) // 8), raw))


def frame(operation, *sections):
    return [1297044115, 1, operation,
            *[len(section) for section in sections],
            *([0] * (4 - len(sections))),
            *[word for section in sections for word in section]]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="new output directory")
    parser.add_argument("--build-dir", type=Path,
                        default=ROOT / "verification/native-priority-v1/build/scalar-speed",
                        help="directory of a completed scalar speed build")
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=False)

    spec = importlib.util.spec_from_file_location(
        "measurement_transport", ROOT / "bench/morf-only-comparison/run.py")
    transport = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(transport)
    build = args.build_dir.resolve()
    ir = read_words(build / "program.ir.i64")
    analysis = read_words(build / "analysis.i64")
    plan = read_words(build / "native-plan.i64")
    lowering = read_words(build / "lowering.i64")
    elf_input = read_words(build / "elf.input.i64")
    lowering_input = read_words(build / "lowering.input.i64")
    optimizer_input = read_words(build / "plan.input.i64")
    tests = []

    def add(name, module, words):
        tests.append((name, module, words))

    add("unsupported_operation", "native_inputs", frame(7))
    add("planner_extra_section", "native_inputs", frame(5, ir, analysis, [0]))
    add("speed_missing_plan", "native_inputs", frame(6, ir, analysis))
    bad = plan.copy()
    bad[0] = 0
    add("speed_bad_plan_magic", "native_inputs", frame(6, ir, analysis, bad))
    add("speed_fourth_section", "native_inputs", frame(6, ir, analysis, plan, [0]))
    for mode in (-1, 2, 3, 4):
        bad = lowering.copy()
        bad[2] = mode
        add(f"emitter_compiler_mode_{mode}", "native_inputs", frame(1, bad))
    for helper in range(4):
        bad = lowering.copy()
        bad[lowering[12] + 5 + helper] = 1
        add(f"emitter_nonzero_helper_{helper}", "native_inputs", frame(1, bad))
    lowering_at = 6 + elf_input[2] + elf_input[3]
    if elf_input[lowering_at] != 1297044061:
        raise ValueError("unexpected ELF input framing")
    for mode in (-1, 2, 3, 4):
        bad = elf_input.copy()
        bad[lowering_at + 2] = mode
        add(f"packager_compiler_mode_{mode}", "engine_elf", bad)
    bad = lowering_input.copy()
    bad[11 + lowering_input[4] + lowering_input[5] + 4] = 9
    add("lowering_invalid_plan_width", "native_lowering", bad)
    bad = optimizer_input.copy()
    bad[4 + optimizer_input[2] + 5 + 1] = 2
    add("planner_invalid_analysis_leader", "native_optimizer", bad)
    bad = optimizer_input.copy()
    bad[5] = 2
    add("planner_v2_system_opcode", "native_optimizer", bad)

    engine = transport.Morf()
    results = []
    try:
        for name, module, words in tests:
            input_path = output / f"{name}.input.i64"
            input_path.write_bytes(struct.pack("<" + "q" * len(words), *words))
            destination = output / f"{name}.output.i64"
            command = (f"run {transport.MODULES}/{module}.ir.i64 "
                       f"{input_path} {destination}")
            try:
                reply, elapsed = engine.command(command)
                rejected = False
            except RuntimeError:
                reply = engine.log[-1]["reply"]
                elapsed = engine.log[-1]["wall_ns"]
                rejected = reply.startswith("ERR ")
            results.append({"case": name, "module": module, "reply": reply,
                            "wall_ns": elapsed, "rejected": rejected,
                            "output_created": destination.exists()})
            print(name, reply, flush=True)
        engine.close()
    finally:
        engine.abort()
    passed = all(row["rejected"] and not row["output_created"] for row in results)
    (output / "result.json").write_text(json.dumps({
        "schema": "morf.native_speed_negative.v1", "tests": results,
        "all_rejected": passed, "commands": engine.log,
    }, indent=2) + "\n")
    if not passed:
        raise SystemExit("negative boundary check failed")


if __name__ == "__main__":
    main()
