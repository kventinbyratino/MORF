# Native speed integration: profile and compiler evidence

## Scope and comparison

The delivered change exposes the existing MORF local native optimizer in the
standalone compiler. It compares compiler mode 0 (`none`) with mode 1 (`speed`)
using the same source, analysis, lowerer, emitter, immutable MORF engine and
workload inputs. It is an operational compiler integration, not a new backend
optimization algorithm.

The restored baseline is Git `e4374a56c9772fb510317e2442544cc3d645eaad`.
Its original runtime provenance is revision
`5cf04a4eb8623c578dd244ed2c54ea11a5ef0b1f`; the restored repository has its own
history. `bin/morf-engine` remains byte-identical, SHA-256
`1c3cab98eff475abe5e96ff04859a36f101b5b452fee338e3febed5ae7beff31`.
No Evolution command was run.

The workloads remain the scalar LCG and mmap/fill/sum/free programs from
`bench/morf-only-comparison/workloads/`. The frozen performance study keeps
n=1,048,576, seeds 17/257/65521, two warmups and seven fresh measured processes
per seed. Its protocol and runner belong to `bench/native-priority-v1/`; raw
timings are in `verification/native-priority-v1/performance-v1/`. This directory
records code inspection and compiler-boundary evidence.

## What inspection found

The original standalone lowering envelope selected mode 0 and did not supply a
native optimization plan. Its emitter-input extractor and ELF packager also
accepted only mode 0. Existing MORF lowering already contained the fast block
path and exact low-fuel continuation, but this path was unreachable through
the standalone compiler.

Native body bytes were extracted directly from each ELF at file offset 4096
using the code-byte count in lowering output field 14. They were decoded with
`objdump -D -b binary -m i386:x86-64 --adjust-vma=0x401000`.
The exact extracts and complete disassemblies are in `baseline/` and `speed/`.
This is static code inspection of loops with a fixed iteration count, not a
sampled CPU profile or a hardware performance-counter measurement. `perf` was
not installed. No claim is made about measured cycles per instruction.

The baseline scalar loop at `0x402654` checks and updates fuel separately for
each of its six source instructions. The speed loop at `0x40252e` checks two
basic-block costs instead. The loop retains checked multiplication/addition,
division-by-zero and signed division-overflow checks. It also retains the
comparison's stored Boolean result while the branch consumes the CPU flags.

| Repeated source path | Source PCs | Guest instructions per iteration | Fuel checks in none | Fuel checks in speed | RAX frame reloads removed by the local plan |
|---|---|---:|---:|---:|---:|
| Scalar LCG loop | 149–154 | 6 | 6 | 2 | 1 |
| Array fill loop | 177–187 | 11 | 11 | 4 | 3 |
| Array sum loop | 189–196 | 8 | 8 | 4 | 1 |

These are structural counts for a successful, sufficiently fueled iteration,
not elapsed-time estimates. Fuel accounting instructions fall from 24 to 8 per
scalar iteration, from 44 to 16 per fill iteration, and from 32 to 16 per sum
iteration: each check is accompanied by a conditional transfer, fuel update
and executed-count update. The fast path does not reduce the guest instruction
cost that is charged.

The array memory operations remain distinct effect boundaries. In the fill
loop, PC 185 (`memory.store64`) has its own one-instruction block. In the sum
loop, PC 193 (`memory.load64`) has its own one-instruction block. The recovered
native planner explicitly resets its ordinary RAX cache on every opcode 25–38;
system effects are neither omitted nor fused with ordinary operations.

The completed frozen study passed its predeclared overall improvement gate:
the geometric mean of baseline/candidate time across the six workload/seed
cases was 1.1241. The pooled array median fell from approximately 11.577 ms to
9.099 ms. The scalar median increased from approximately 8.497 ms to 8.666 ms;
this change did not accelerate the scalar workload. Fewer fuel checks alone
therefore do not establish lower execution time. The unchanged dependent
integer remainder is a possible remaining scalar bottleneck, but no hardware
counter measurement in this experiment establishes its precise contribution.

## Change and provenance

The later system-runtime checkpoint was used because an earlier archive's
planner accepted only IR v2 and the original 25 opcodes. That earlier candidate
was not imported or activated for v3 workloads.

The selected planner comes from the existing
`MORF-system-runtime-checkpoint.bundle`, revision
`db7ec5fd05e115ab9040f7d1b73d4752f8932b8f`. The bundle's parser, analysis,
native lowering and native emitter sources match the restored current sources
byte for byte. It supports v2/v3 IR and all 39 current opcodes.

`IMPORT_PROVENANCE.json` records the bundle identifier and hash, source
comparisons, source/module hashes and compact-seed provenance. The operational
module was built by the current MORF parser. Independently decoding the
bundle's canonical compact planner with the current MORF binary decoder
produced identical IR: 4,422 words. The source-parse and seed-decode replies are
retained in `rebuild/`.

Only the following compiler source behavior changes:

- `native_inputs` operation 5 constructs the existing native-planner input.
- Operation 6 constructs a mode-1 lowering input with the resulting plan.
- The emitter extractor accepts full-image mode 0 or 1 and still requires all
  four helper addresses to be zero.
- The ELF packager accepts mode 0 or 1. Its existing full-image, fragment,
  relocation, register/type, code/data-size and helper checks remain in place.

The imported planner and rebuilt framing/packager modules are ordinary MORF
programs. `native_inputs.seed.json` is a direct decimal-word representation of
the new parser output, with 56 registers and 437 instructions. No Rust, Python
or Node compiler/runtime fallback was added. The shell interface and complete
ABI/rebuild instructions are documented in
`selfhost/morf_only/native_speed.md`.

## Code-size cost

Mode 1 retains a per-instruction slow continuation for low-fuel execution.
This increases generated code even when ordinary execution stays in the fast
path. It is a deliberate cost, not a memory reduction.

| Artifact | None | Speed | Increase |
|---|---:|---:|---:|
| Scalar native body | 12,282 B | 17,919 B | 5,637 B |
| Scalar ELF file | 544,784 B | 548,880 B | 4,096 B |
| Array native body | 16,887 B | 24,703 B | 7,816 B |
| Array ELF file | 548,880 B | 557,072 B | 8,192 B |

ELF size increments include page alignment. These sizes are distinct from
process RSS, which is measured by the separate frozen performance runner.
The main engine is 5,709,840 bytes in both configurations. Compilation build
times in each `result.json` are descriptive single-build observations; they
are not a repeated compile-time benchmark.

## Compatibility and boundary evidence

Rebuilding the unchanged array workload with the delivered `none` path
produced an ELF byte-identical to the frozen original:

```text
2d88e25abd6c26f197c63dc906c599d2c160e27cd96dfa4eb90d986b7c6cdde3
```

The rebuild is `verification/native-priority-v1/build/array-none/`.
The separate semantic review checks successful results/accounting, low-fuel
continuations, arithmetic fault kinds/source PCs and values live across a
syscall. Its independent C observer is a test harness, not part of the MORF
compiler/runtime.

Twenty malformed-input boundary checks all returned `ERR` and created no
output file. Retained inputs and replies are in `validation/`; the same
mutations and transport are implemented in `verify_guards.py` for
reproduction with a new output directory. Python in that file only constructs
negative test inputs and records MORF module replies.

| Boundary tested | Cases |
|---|---:|
| Unsupported framing operation, extra sections, missing/bad plan | 5 |
| Emitter-input rejection of compiler modes -1/2/3/4 | 4 |
| Emitter-input rejection of each nonzero helper address | 4 |
| ELF packager rejection of compiler modes -1/2/3/4 | 4 |
| Invalid plan width, invalid analysis leader, v2 IR carrying a system opcode | 3 |

Passing these checks does not establish support for modes 2–4, arbitrary host
callbacks, SDK parity or ordinary-VM system authority. The supported change is
explicit full-image mode 1 with the same trusted native system profile.
