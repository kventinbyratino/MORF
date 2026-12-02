# Explicit native speed compilation

The standalone compiler can select the existing MORF local native optimizer.
The two supported full-image modes are `none` (compiler mode 0) and `speed`
(compiler mode 1). The ordinary `run` command remains a VM invocation.

```sh
./bin/morf-native compile examples/native-return23.morf.txt build/return23
```

The output directory must be new. The default is `speed`; pass `none` as the
last argument for mode 0. `program.elf`, the source snapshot, compiler replies,
module/artifact hashes and pipeline wall time are retained in that directory.
The command only compiles. The example's executable returns process status 23.
Compiler wall time is separate from the benchmark's emitted-code execution time.

Mode 1 batches execution fuel at basic-block entries, reuses the accumulator
where the MORF plan proves it valid, fuses eligible compare/branch pairs and
omits redundant jumps. It retains the existing checked arithmetic and exact
per-instruction continuation when a whole block cannot be afforded. System
operations are never elided or served from the ordinary accumulator cache.
The imported planner explicitly invalidates that cache at system operations.

This is integration of an existing backend into the standalone MORF path.
It does not introduce a new native optimization algorithm. The lowerer,
emitter, analysis and parser sources are unchanged from the restored baseline.
The immutable `bin/morf-engine` executable is also unchanged.

## Compiler stages

`speed` adds a native planning stage between analysis and lowering:

1. `parser` converts source bytes to typed IR.
2. `analysis` creates the existing CFG/data-use analysis envelope.
3. `native_inputs` operation 5 constructs the native planner input.
4. `native_optimizer` validates the IR and analysis shape and produces a plan.
5. `native_inputs` operation 6 constructs a mode-1 lowering input.
6. `native_lowering` validates and lowers the plan and the source program.
7. `native_inputs` operation 1 extracts the emitter tape; `native_emitter`
   encodes the instructions and applies checked relocations.
8. `native_inputs` operation 2 constructs the ELF input; `engine_elf` validates
   the full image and packages it. The engine's `runp` command validates the
   packed artifact and writes an executable file using exclusive creation.

All stage implementations execute as MORF. A shell driver transports commands,
obtains section lengths, and concatenates section bytes. It neither makes
optimization decisions nor lowers, encodes or patches machine instructions.

## Section and module contracts

The `native_inputs` outer envelope is unchanged:

```text
[1297044115, 1, operation, n0, n1, n2, n3] + section0 + ... + section3
```

Every field and section element is a signed little-endian i64 word. Lengths
must be nonnegative and must account for the entire input exactly.

| Operation | Sections | Output |
|---|---|---|
| 0 | IR, analysis | Existing mode-0 lowering input; sections 2 and 3 must be empty |
| 1 | Lowering output | Emitter tape; compiler mode must be 0 or 1 and all four helper addresses must be zero |
| 2 | IR, boot optimizer IR, lowering output, emitted image | Existing standalone ELF packaging envelope |
| 3 | Two or three IR modules | Existing linker input |
| 4 | Two equal word sequences | Existing byte-comparison result |
| 5 | IR, analysis | Native optimizer input; sections 2 and 3 must be empty |
| 6 | IR, analysis, native optimizer plan | Mode-1 lowering input; section 3 must be empty |

Operation 5 produces:

```text
[1297044054, 1, nIR, nAnalysis] + IR + analysis
```

The planner produces the existing native plan ABI:

```text
[1297044053, 1, registerCount, instructionCount, 10] + 10 words per source PC
```

Operation 6 produces:

```text
[1297044060, 1, 1, 4194304, nIR, nAnalysis, nPlan, 0, 0, 0, 0]
  + IR + analysis + nativePlan
```

The remaining sections and callback addresses are empty or zero. The same
lowerer performs the final IR, analysis, plan, dimension and code-size checks.
Malformed or unsupported inputs fail; the driver does not silently downgrade
a requested speed compilation to mode 0.

The standalone ELF packager accepts only full images in compiler mode 0 or 1.
It retains its single-image, register/type, fragment, relocation, helper,
code-size and data-window checks. Modes 2 and 3 need different allocation and
loop plans and are not enabled here; incremental mode 4 is also unsupported.
Raw memory and syscall instructions retain the existing trusted native system
profile. Adding mode 1 does not extend the ordinary VM's authority.

## Planner provenance

The native planner source was recovered from the pre-existing
`MORF-system-runtime-checkpoint.bundle`, revision
`db7ec5fd05e115ab9040f7d1b73d4752f8932b8f`. Its analysis, lowerer, emitter and
parser sources match the restored current sources byte for byte. The planner
supports IR versions 2 and 3 and all 39 current opcodes. An earlier v2-only
archive was inspected and rejected for this integration.

The current MORF parser compiled `selfhost/src/native_optimizer.morf.txt`.
The current MORF binary decoder independently decoded the bundle's canonical
compact planner module. Those two IR outputs matched exactly. No Python or
Rust program generated the operational compiler module.

The recovered source SHA-256 is
`4a53c6a218172fb7aac2de3c64e8150bef13749668292df7279bfbbceb240b6e`;
its compiled module SHA-256 is
`fe95f82f3a9cefc1f7c9d5de243ac83de938269445986a3add3778324defa405`.
Detailed source comparisons, build replies and profiling evidence are retained
under `verification/native-priority-v1/profile/`.

## Rebuild the modules with MORF

Choose a new directory; the engine refuses to replace existing output files.
Run the following from the repository root:

```sh
mkdir -p verification/native-speed-rebuild
./bin/morf <<'MORF'
runb selfhost/morf_only/modules/parser.ir.i64 selfhost/src/native_optimizer.morf.txt verification/native-speed-rebuild/native_optimizer.ir.i64
runb selfhost/morf_only/modules/parser.ir.i64 selfhost/morf_only/native_inputs.morf.txt verification/native-speed-rebuild/native_inputs.ir.i64
runb selfhost/morf_only/modules/parser.ir.i64 selfhost/src/engine_elf.morf.txt verification/native-speed-rebuild/engine_elf.ir.i64
runb selfhost/morf_only/modules/binary_decoder.ir.i64 selfhost/modules/native_optimizer.morf verification/native-speed-rebuild/native_optimizer.compact.ir.i64
exit
MORF
cmp verification/native-speed-rebuild/native_optimizer.ir.i64 verification/native-speed-rebuild/native_optimizer.compact.ir.i64
cmp verification/native-speed-rebuild/native_optimizer.ir.i64 selfhost/morf_only/modules/native_optimizer.ir.i64
cmp verification/native-speed-rebuild/native_inputs.ir.i64 selfhost/morf_only/modules/native_inputs.ir.i64
cmp verification/native-speed-rebuild/engine_elf.ir.i64 selfhost/morf_only/modules/engine_elf.ir.i64
```

Each of the four compiler commands must return `OK`; each `cmp` must return
zero. The compact planner seed is the unmodified canonical module recovered
from the same system-runtime bundle. It provides an independent representation
for source verification, and is not required for normal compilation.

`native_inputs.seed.json` stores the current parsed IR as decimal i64 strings.
Its 56 register declarations and 437 instructions agree with the canonical
MORF parser output. Updating that JSON representation does not compile source
or change instructions.
