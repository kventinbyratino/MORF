# Architecture

## Standalone native compiler — 2026-12-02

`bin/morf-native compile SOURCE NEW_OUTPUT_DIRECTORY [speed|none]` starts one
MORF engine session and writes `program.elf`. It does not execute the result.
The shell driver transports files and length envelopes. Parsing, CFG analysis,
native planning, lowering, encoding, relocation checks and ELF packaging all
execute existing MORF modules. No Rust/Python/Node compiler fallback is used.

The default `speed` mode adds the compatible `native_optimizer` module before
lowering and admits compiler mode 1 in the standalone extractor/packager.
`none` remains mode 0 and reproduces both frozen comparison ELF files exactly.
The engine ELF, parser, analyzer, lowerer and emitter are unchanged. The new
planner was recovered from a compatible checkpoint and verified by independent
MORF source parsing and compact-bytecode decoding.

Mode 1 charges fuel at affordable basic-block entries, reuses local scalar
results and fuses eligible comparisons/branches. An exact per-instruction
continuation handles insufficient block fuel. Checked arithmetic, fault PCs
and system-operation barriers remain. Extra continuation code increases image
size. The standalone profile accepts only modes 0/1 with zero helper addresses;
other modes and helper-dependent images remain rejected. Raw memory/syscalls
retain the trusted native system boundary.

The ordinary engine `run` remains VM execution. Runtime benchmarks are separate
from native compilation. See [ABI and rebuild](../selfhost/morf_only/native_speed.md)
and [semantic/performance evidence](NATIVE_PRIORITY_V1_RESULTS.md).

## Primary development path: the MORF engine

`./bin/morf` resolves directly to the static Linux x86-64 ELF
`bin/morf-engine`. The persistent file/command host, ordinary VM and bounded
Evolution coordinator are MORF system programs linked into that executable.
The parser, analysis, native lowering, machine-code emitter and ELF packager
are MORF modules executed by the same host. Shell proof drivers transport
files and public envelopes; they make no compiler, relocation or candidate
selection decisions. There is no Rust/Python/Node operational fallback.

The checked development modules are in `selfhost/morf_only/modules`.
`optimizer-evolved.ir.i64` retains the optimizer produced by the completed
three-cycle run; loading it does not start another run. `run @active` reads
the published optimizer descriptor for each request. The `evolve` command
admits one coordinator invocation per process, charges each of three bounded
attempts before its work, validates candidates and publishes accepted versions.
A second invocation is refused. Publication survives artifact-write errors;
`save` persists retained results without running additional attempts.

This coordinator removes naturally occurring jumps to the following PC from
the optimizer's own IR, relocating remaining control-flow targets. It evaluates
eight training cases and four held-out cases. The recorded run accepted three
changes in one process, reduced optimizer instructions from 1090 to 1087, and
preserved control outputs. Instruction counts are the acceptance metric;
wall-clock speedup, RSS improvement and new algebraic rules are not established.

Canonical MORF parsing reproduced the used seed IR, the full MORF linker
reproduced the kernel IR, and the canonical MORF bootstrap compiler reproduced
the complete 5,709,840-byte executable. The native pipeline also produced and
ran an independent sample returning 23. See [evidence and limits](MORF_ONLY_RESULTS.md)
and the [command protocol](../selfhost/morf_only/README.md).

The trusted loader, VM and coordinator remain immutable for the lifetime of
the process. Self-change currently targets the optimizer. The existing Rust CLI
and SDK belong to a separate integration profile.

## Previous standalone live-change path

The separate `morf-engine` executable now runs a MORF supervisor and MORF VM
and can replace its own optimizer in the same process. Owner-only preparation,
activation, pinned old requests and rollback run without a Rust/Python runtime
or an external rebuild. A prebuilt host is used only for initial bootstrap.
The trust root remains immutable; existing Rust SDK entry points are separate.
See [the exact boundary and focused proof](LIVE_ENGINE_SELF_CHANGE.md).

## Existing Rust/SDK system integration profile

The system profile adds fourteen v3 instructions and a distinct unsafe native
execution API. Ordinary programs keep their 25-operation profile and v1/v2
encoding; the VM, safe-Rust AOT, Direct and Live refuse system opcodes even in
unreachable code. Version metadata does not grant a capability.

The toolchain contains 34 canonical MORF modules. `system_runtime.morf`
implements system synchronization; `system_objects.morf` and shared MORF object
routines own allocation, W^X installation, atomic references and final release.
`system_frames.morf` constructs native frames and binds constants.
`system_policy.morf` consumes typed semantic fields without a host wire array.

`authority.morf` owns Engine issuance, roles, candidate binding, revocation and
generation checks. `authority_call.morf` owns opaque descriptor references,
private argument construction and response validation. `authority_bindings.morf`
chooses stable-ID/constant-slot bindings. `system_cleanup.morf` is an independent
immutable emergency entry with its own source-defined phases and ticket checks.
`authority_test.morf` is a sealed test fixture, never a production choice.

The first trusted service uses the private MORF-generated static AOT profile:
six typed parameters, fixed stack arrays, exact embedded-source identity, no
first-call native compiler or handwritten seed allocator. There is no Rust
ownership counter or emergency atomic/syscall fallback for these services.
The Rust compiler/linker and ordinary OS loader remain external tools. Typed
borrows/errors, host publication containers/locks, SDK/CLI I/O and ordinary
VM/AOT physical buffers remain embedding responsibilities.

See [native runtime](SYSTEM_RUNTIME_NATIVE.md), [authority](SYSTEM_AUTHORITY.md)
and [the host-transfer protocol](SYSTEM_HOST_TRANSFER_PROTOCOL.md). The following
sections retain earlier architecture stages and their narrower module counts.
This section defines the OS/authority boundary for the Rust embedding profile;
the primary standalone development path is described above.

## Historical bytecode-tool migration

That earlier toolchain contained 17 MORF modules. Analysis, optimizer decisions,
allocation, loop recognition and native byte encoding execute authoritative
MORF programs; five fixed tools use reproducible ahead-of-time artifacts.
Native encoding and relocation cover all four modes and incremental regions.
Rust still owns native lowering/layout, runtime/OS operations and capabilities.
See [the exact current boundary](NATIVE_EMITTER_ARCHITECTURE.md) and
[verification and measurements](NATIVE_EMITTER_RESULTS.md).

`src/io.rs` adds bounded typed input/output bindings to the interpreter. It
preflights binding types, duplicate registers, import fuel and payload memory;
the existing shared VM loop executes the program. Imported arrays share the
normal array limit. Successful export checks its total array cap before moving
requested arrays out. The original `execute` entry point retains its zero-input
semantics, faults and accounting. No guest opcode or binary-version change is
needed and the safe-Rust boundary remains.

The initial eleven programs in `selfhost/src` implemented six library routines, a canonical
v2 text parser, full typed IR validator, byte encoder, static Add/Sub folder and
bounded Evolution proposer. The operational path is ASCII guest → parser guest
→ validator guest → optional optimizer/validator guests → encoder guest.
`selfhost/driver.py` provides file/process transport; `seed.py` and builders are
explicit stage-0 developer tools excluded from operational compilation. Native
Direct/AOT and their optimizers were unchanged by that initial migration;
subsequent analyzer/optimizer and native-encoder stages are described above.

`morf-evolution::GuestProposer` accepts an untrusted guest with fixed array ports.
Rust serializes the 25-op IR and derives bound/protected flags from the actual
source interface. Guest output is shape/ordinal/budget/mask checked in full,
then linked to stable node IDs. The guest computes the constant, while the
existing owner oracle verifies candidate behavior. Candidate selection and
activation remain separate, owner-controlled operations. See
[self-hosting](SELF_HOSTING.md) and [acceptance protocol](SELF_HOSTING_PROTOCOL.md).

## Rust/SDK Evolution and performance additions

`morf-evolution` is an owner-controlled search layer above the Rust SDK. It
validates the pinned baseline against independent owner cases before invoking
a proposer. The proposer receives canonical source/interface data, not hidden
tests. Each candidate is prepared privately, checked against every required
case, resource-gated, timed in alternating pairs, and selected only after the
configured improvement threshold. An opaque approved candidate still requires
an owner Control and a fresh activation generation. Laboratory state is explicit
and never commits into live state during search. The built-in proposer supplies
conservative self-copy removal, arithmetic identities and checked block-local
integer constant folding; a custom Rust proposer is trusted host code, while
the new GuestProposer runs bounded MORF bytecode behind the narrower interface
described above. See [Evolution](EVOLUTION.md).

The whole-program compiler adds bounded recognition of affine-modulo fills.
Generated endpoint checks prove every original intermediate, index range and
complete original fuel before any write; unsupported inputs enter the exact
old path. Scalar/SSE2 recurrence kernels replace repeated multiplication and
remainder operations. The ordinary final iteration restores every observable
temporary and condition. There are now fourteen fixed loop templates; the new
probe has 224 bytes of bounded native stack scratch. Frame/array accounting
and the 25-op binary format are unchanged. See [the proof and limits](PERFORMANCE_AFFINE.md).

The separate incremental backend may coalesce a conditional block and its two
private adjacent terminal arms into one immutable native region. The planner
rejects external incoming edges/interior entries and ArrayNew in the arms.
Internal branches use checked offsets within that image. All original
instructions, fuel charges and absolute fault PCs remain; the complete region
participates in the existing reuse signature. `IncrementalStats` fields named
`*_blocks` count independently owned native regions after this change. It adds
no guest operation or cross-mapping native address. See [the follow-up protocol](EVOLUTION_FOLLOWUP_PROTOCOL.md).

## Rust/SDK Live extension

Live preparation can reuse an exact native source shape already retained in
the owner's sixteen most recent history entries. This creates a fresh candidate
and rebinds its own ports/constants; the existing incremental compiler verifies
all actual reuse keys and owner limits. It does not add a global cache or reuse
old authority. Publication releases an evicted version after its write lock,
synchronously before returning. See [the new protocol](LIVE_NEXT_PROTOCOL.md).

`morf-live` adds owner-controlled publication above the structural editor and a
separate incremental Direct backend. `Module::prepare` can return a validated
private Module retaining stable node IDs. Incremental code owns each CFG basic
block through an immutable Arc mapping, reusing exactly compatible code. One
fresh invocation context spans the pinned version's complete block table.

Live snapshots retain code while updates prepare outside the publication lock.
Activation checks a monotonic generation; rollback creates another generation
without rewinding host state. Schema-compatible i64 state is serialized and
committed only on success. Counts bound prepared work, snapshots, executions and
history; a prepared operation can temporarily retain its base and candidate.
The reader capability cannot publish. The sections below describe earlier stages
and their narrower scopes.

Control and View inspect the same canonical representation. An owner-authorized control API can enumerate, inspect, pause or replace modules within the policy of the host. A deployment can operate offline. Human-readable exports are always available to authorized operators.

## Stage 1 implementation

The `morf` crate implements a deterministic register interpreter in safe Rust,
without third-party dependencies. `Program::new` validates a typed instruction
sequence; `Program::decode` performs bounded binary decoding and the same
validation. Program fields are private and read-only to callers. The `execute`
entry point accepts a validated program and explicit resource limits.

There are 25 instructions over i64, bool and owned i64 arrays. Registers are
zero-initialized on every execution. Arithmetic is checked; branch targets and
operand types are verified before execution. Array accesses are checked at run
time. Array allocation pays fuel proportional to its length and accounts for the
temporary overlap of old and new buffers during replacement. This is an array
payload limit, with separate bounds on input bytes, registers and instruction
counts, not a process-wide RSS quota.

`src/binary.rs` owns the versioned little-endian encoding, decoding, validation
and optional text view. V2 derives compact operand widths from header counts;
legacy v1 decoding and exact re-encoding remain supported. See the
[encoding experiment](ENCODING_EXPERIMENT.md) for the measured reason for this
revision. `src/vm.rs` owns execution and resource accounting.
`src/samples.rs` contains example programs and independent expected-result
calculations. `src/bin/morf.rs` is trusted host CLI plumbing; its file IO is not
an operation available to bytecode. `morf-baseline` and `bench/` provide measured
references. The [format specification](../spec/README.md) defines exact semantics.

Stage 1 returns a scalar i64 and embeds inputs as constants. There are no external
actions, tensor kernels, floating-point operations, function calls, dynamic
module replacement or persistent runtime state yet. Version 0.4 adds the native
backend described below, preserving the interpreter semantics. Tests and
measurements are acceptance evidence, not a proof of security or speed across
arbitrary workloads. See [the results](STAGE1_RESULTS.md).

## Stage 2 implementation

`src/edit.rs` adds a dependency-free structural editor. `Module` owns validated
instructions with stable u64 IDs, a compiled `Program`, monotonic ID allocation
and an explicit revision. `check` constructs a private candidate without
publication; `apply` checks the expected revision and publishes only after all
validation and summary construction succeed. Registers can be appended but not
renumbered or retyped. Explicit control targets resolve through stable IDs;
implicit fallthrough follows sequence order. This is a mutable module editor,
not persistent version history or in-flight execution replacement.

## Version 0.4 execution improvements

The interpreter selects the smaller register representation once at execution
entry. The packed representation uses one i64 slot per register and a compact
vector of array headers. A validated array register's scalar slot is its private
header index; scalar operations cannot overwrite it. Boolean values are canonical
0/1. If a program has enough array registers that this packing would use more
backing storage, it uses the original tagged `Value` representation instead.
There is still one owner per array, fresh initialization per call, and no unsafe
code. A shared generic interpreter loop is monomorphized for each representation;
there is no per-operation virtual call to choose a layout.

Requested register storage is the minimum of
`R * size_of::<i64>() + A * size_of::<Vec<i64>>()` and
`R * size_of::<Value>()`, where R is the register count and A the array-register
count. `register_storage_bytes` reports the selected quantity, excluding array
elements, allocator rounding, stack, decoded instructions and process RSS.
On the measured Rust 1.88/x86-64 build, Value is **24 bytes**, not an assumed
32 bytes: Rust can use a Vec representation niche for the enum. The scalar case
is therefore 24 to 8 bytes per register, or 66.7% less requested backing storage.
The fallback prevents the 32-versus-24-byte cost of packed array-only slots.
This does not guarantee lower whole-process RSS or smaller executable code.

`src/native.rs` emits a bounded standalone safe-Rust module from a validated
Program. Each register becomes a typed local, and each basic block becomes one
control-flow arm. The compiler can optimize these values without interpreter
dispatch or inspecting a value tag at every operation. It is a general backend for
the 25 existing instructions; it does not recognize benchmark answers or replace
sample algorithms with formulas. Literal i64 instructions become runtime
parameters in instruction order, including unreachable instructions. Constants
can be changed without rebuilding; instruction/type/CFG changes require a new
module and a new build. The format and interpreter API remain compatible.

Arithmetic, array accesses, failure PCs and array replacement accounting are
preserved. Fuel is charged once per basic block when sufficient fuel exists for
the whole block; otherwise a per-instruction path preserves the first failing
instruction. Array allocation is isolated because it consumes additional dynamic
fuel. Errors expose no partially updated register state or execution statistics.
The generated module has no I/O or external dependencies. Its types and execution
function can be embedded directly into a Rust host.

The `morf aot` CLI is trusted host plumbing. It writes to a new directory and
invokes a selected installed `rustc`, using explicit arguments without a shell.
Source-generation size/count limits and a compiler deadline bound particular
resources; they are not a process-wide memory quota or an OS sandbox. Compilation
cost is recorded separately from guest execution.

Native compilation is checked by differential tests at optimization levels 0 and
3, including exact stats, fuel boundaries and trapping order. Hardware and
compiler versions affect measured speed. See [native use](NATIVE.md),
[measurement protocol](PERFORMANCE_PROTOCOL.md), and
[results](PERFORMANCE_RESULTS.md).

## Versions 0.5–0.6 Direct compiler

The separate `morf-direct` crate compiles validated instructions directly to
Linux x86-64 System V code. The compiler first determines the exact image layout,
including guards and fault exits, then copies immutable machine-code stencils
and applies checked typed relocations. Scalar operations and CFG edges are
native instructions. Version 0.6 defaults to `speed`: it batches affordable
block fuel, reuses local scalar results, fuses eligible compare/branch pairs,
omits self copies and redundant jumps, and inlines checked array length/load/store.
Array allocation remains a Rust helper. The explicit `none` mode retains
per-instruction checks and four array helpers. No compiler, assembler or linker
is invoked per guest compilation.

The register mapping is computed once: scalar registers have dense i64 slots,
and array registers have a separate dense table of owning pointer/length headers.
Requested frame backing is `8*S + 16*A` on the tested target, with no scalar slot needed for an
array. Generated code caches the context, frame and constants pointers plus fuel
and instruction counters in callee-saved registers. It synchronizes dynamic fuel
around array calls and commits successful-run statistics on exit. Every execute
uses a fresh frame and enforces the same operation-level fuel and fault ordering.
When block fuel is insufficient, `speed` uses a retained per-instruction native
continuation. ArrayNew has its own block to preserve dynamic-fuel precedence.
This trades extra code bytes for fewer checks on funded paths. Rust owns each
array payload through an exact allocation layout and alone changes its header.
The execution Context is 104 stack bytes; neither frame-backing figure nor code
size measures total process memory.

The private native-memory owner allocates RW, copies, switches to RX and frees
on drop. Public code can inspect an immutable byte slice but cannot construct an
image from arbitrary bytes or patch an active mapping. A compiled object retains
its instruction/type snapshot; i64 literal values are separate runtime inputs.
Structural changes require another compilation. This is not Stage 3 live
replacement or a per-block incremental compiler.

The core library's unsafe prohibition is unchanged. Necessary unsafe operations
live only in Direct's private loader and runtime context boundary. ABI/layout,
mapping permissions and the shared native conformance corpus test this boundary,
but do not establish an independent security proof. See [DIRECT.md](DIRECT.md),
[optimizer](OPTIMIZER.md), [measurement protocol](OPTIMIZER_PROTOCOL.md) and
[SECURITY.md](../SECURITY.md). Original 0.5 evidence is retained unchanged.

## Version 0.7 register allocation, counted loops and SIMD

The continuation tested a capped back-edge-depth ranking heuristic in source
`aac530bd`: weights 1, 16, 256, then 4096. Its full-suite speedup was only
1.000856x against the same-run baseline, below the fixed 1.05x target; required
follow-up measurements retained search regressions. It is not enabled in the
delivered compiler. The previous allocator weights are restored: 1 outside a
backward-edge interval and 16 inside any such interval. See the retained
[allocation results](PERFORMANCE_REGALLOC_RESULTS.md) and
[protocol](PERFORMANCE_REGALLOC_PROTOCOL.md).

A separate local scratch-forwarding experiment in source `b473a616` did not
reach its predeclared 5% full-suite speed target. It was removed from the
default compiler; its complete source, measurements and regressions remain
available in [the retained report](PERFORMANCE_NEXT_RESULTS.md).
All production Direct files again match `f21c11e`; eight additional VM
differential tests remain, including nested loops and helper boundaries.

The default `simd` mode and explicit `scalar` mode use a bounded two-pass typed
encoder plus the fixed copy-and-patch loop catalogue. Allocation selects up to
four frequently used scalar registers, weighted toward backward-edge intervals,
and keeps a single physical assignment across blocks. This avoids iterative
dataflow or graph coloring during short compilations. Unassigned values remain
in their existing slots. Helper calls, loop probes and original-continuation
transfers synchronize assigned values; the slot allocation itself is not smaller.

A linear structural recognizer finds unit-step induction sums, affine array
fills, array sums, dot products and one/two-array residue fills. It rejects
interior entries and writes to invariants. Generated runtime guards prove
complete-loop fuel, ranges, bounds and all original arithmetic prefixes before
committing success. Read-only reductions can reject out-of-range data without
changing guest state. The original loop's own back edge skips a rejected probe,
so fallback performs at most one speculative scan per external entry. Runtime
constants remain independent of compiled code, including unreachable slots.

Scalar kernels hoist invariant checks and replace repeated multiply/remainder
operations with recurrences where valid. SIMD kernels use baseline SSE2 on two
i64 lanes, unaligned accesses and an exact scalar tail. Their guards are
deliberately conservative; mixed-sign or larger data may use the checked
register backend. The catalogue has twelve generated templates, reproduced by
`tools/generate_loop_stencils.py`; assembling is a developer-only operation.
No external compiler runs during guest compilation. All four modes remain
available and share the private runtime. `execute_profiled` reports backend
activity separately from unchanged original guest fuel/instruction statistics.
Context gains four u64 counters (104 to 136 stack bytes); `8*S + 16*A` frame
backing remains unchanged. Full continuations and kernel copies increase code
size. See [guide](ADVANCED.md) and [predeclared protocol](ADVANCED_PROTOCOL.md).

## Planned extensions

Explicit capabilities for external tools; typed tasks and evidence; persisted
budgets and checkpoints; compatible live updates; embeddable Python/JS SDKs;
optional WebAssembly backend, optimized tensor kernels and native-code caching.
Arbitrary user-supplied native extensions are outside the sandbox unless
independently isolated.

## Non-goals

No hidden access to third-party installations, remote kill switch without authorization, silent telemetry, mandatory central service, arbitrary native code execution in untrusted modules, or claim to outperform optimal assembly.
