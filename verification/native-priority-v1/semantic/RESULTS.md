# Native speed: independent semantic review

## Result

PASS for the targeted mode0 (`none`) versus mode1 (`speed`) semantic gate: **449 paired observations, 898 native calls**, across five fixtures and 29 input pairs. Full observations, fixture hashes and executable hashes are in `results-v1.json`. No performance measurements were repeated by this reviewer.

The immutable engine, original benchmark driver, C/Rust comparison sources and binaries, original native benchmark executables, and all four original MORF workload texts retain their frozen hashes. The parser, analysis, native lowerer and native emitter modules also retain their hashes. Only the two expected adapter modules (`native_inputs`, `engine_elf`) changed among the 18 recorded baseline artifacts; see `frozen.json` and `results-v1.json`.

## What was checked

The five small canonical MORF fixtures exercise checked add/subtract/multiply, division, remainder, conditional branches and repeated loop arithmetic, and a real `getpid` syscall with live arithmetic values around it. Inputs include signed i64 boundaries, zero divisors, `INT64_MIN / -1` and `INT64_MIN % -1`, empty loops and overflow paths. Source-observable writes before a later arithmetic fault are checked as well.

Each fixture was compiled twice through the public `bin/morf-native` pipeline. The verifier compares both native modes with an independent mathematical oracle at full fuel and sweeps fuel limits through the exercised paths. It checks successful results, successful executed/remaining-fuel counters, fuel exhaustion, fault kind, source instruction PC, and source-observable writes. Syscall-derived results are normalized by the observed child PID.

`observe_elf.c` is a test loader and observer. It validates the known generated ELF layout, maps its two load segments at their declared addresses, invokes the unchanged native body with its documented Context, and reads the resulting Context and owned test arena. It does not compile MORF or replace any production runtime. Fresh observer processes and external deadlines isolate each observation. The observer's own full-fuel, partial-fuel and zero-fuel smoke checks are retained in `observer-smoke.json`.

## Fault-counter qualification

Mode1 may prepay fuel for a block. **38 observations have different raw internal counters on arithmetic-fault paths.** These counters are captured in the results, but equality is not a gate requirement: the documented public failure contract does not export partial register state or execution statistics. Fault kind, source PC and source-observable writes still agree. Successful calls and fuel-exhaustion paths satisfy the required accounting checks. The result therefore does not claim that every internal field is byte-identical on every failed call.

## Mode0 compatibility

The original frozen scalar workload was recompiled with the new public helper in `none` mode. Its resulting ELF is **byte-for-byte identical** to the old executable (`cmp` exit 0), with length 544,784 bytes and SHA-256:

`d90d012f85da3e01f07704deea23a4d472cc5f781b85bc516345cf05becee8ce`

See `mode0-compat.json` and the retained build directory. The native implementation author separately checked the equivalent array workload; that check is not counted among this reviewer's executions.

## Adapter and guard review

Read-only review confirms that `native_inputs` adds explicit planner framing and speed-lowering operations; the former mode0 path is preserved. `engine_elf` admits only mode0 and mode1. The four helper addresses remain constrained to zero, and typed analysis, lowering, plan validation and full-image validation remain in the path. Modes2/3 are not enabled.

The implementation author's existing 20 negative protocol checks were inspected in `../profile/validation/result.json`, without rerunning them. They cover unsupported operations, extra/missing sections, plan framing, unsupported compiler modes, nonzero helper addresses, invalid plan width/analysis leader, and a version-mismatched system opcode. All recorded rejections produced no output artifact. These are author-run guard checks, separate from the independent semantic observations above.

## Reproduction and limits

Use the retained `build-fixtures.sh`, `observe_elf.c`, and `verify.py` with the paths documented in `PROTOCOL.md`; build outputs and original result files are preserved. A new measurement should use a new result filename and new output directories.

This focused gate covers the code paths affected by enabling the existing helper-free speed plan and its transport. It is not a complete language conformance suite or proof for arbitrary native programs. The unchanged benchmark performance and RAM comparison is recorded separately by the integration owner.
