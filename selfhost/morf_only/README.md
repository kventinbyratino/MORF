# MORF development engine

This is the primary MORF path for local development and bounded
self-improvement on Linux x86-64. Its persistent host, VM, compiler stages,
linker, artifact writer and improvement coordinator are MORF programs.
The focused source, native-code and live-operation proofs are complete.
SDK integration and broader backend compatibility remain separate work.

## Compile a native executable

```sh
./bin/morf-native compile examples/native-return23.morf.txt build/return23
```

The explicit compilation command writes `build/return23/program.elf` using
MORF compiler modules. The directory must be new. Default mode is `speed`;
append `none` to reproduce the previous standalone compilation path. The
command does not execute the generated ELF. Engine `run` remains VM execution.
See [native modes, ABI and rebuild](native_speed.md) and
[measured results](../../docs/NATIVE_PRIORITY_V1_RESULTS.md).

## Start and use

From the repository root, start the standalone engine:

```sh
./bin/morf-engine
```

This is the verified static MORF ELF itself. It has no Rust, Python or
JavaScript runtime dependency. The process reads commands from its
operator-owned stdin. This descriptor grants local file access to the host;
ordinary guest programs retain the VM's system-operation denial.

Commands use ASCII paths without spaces. Paths are relative to the process's
working directory unless absolute. There is no shell expansion. Every output
path must be new.

| Command | Purpose |
|---|---|
| `run MODULE.ir INPUT.i64 OUTPUT.i64` | Execute a fixed-port MORF module with an i64-word input |
| `runb MODULE.ir INPUT.binary OUTPUT.i64` | Pass each input byte as one i64 value |
| `runp MODULE.ir INPUT.i64 OUTPUT.elf` | Validate and write a packed executable artifact |
| `activate OPTIMIZER.ir` | Install the initial active optimizer once |
| `run @active INPUT.i64 OUTPUT.i64` | Invoke the currently published optimizer |
| `evolve OPTIMIZER.ir RESULT.ir LOG.i64` | Perform the single permitted improvement run and save its result |
| `save RESULT.ir LOG.i64` | Save the retained active optimizer and log without running more cycles |
| `status` | Report process ID, generation, completed cycles and accepted cycles |
| `exit` | End the process |

`.ir` files contain the usual typed MORF IR envelope, stored as signed
little-endian i64 words. `.i64` uses the same word encoding. These files are
distinct from compact `.morf` bytecode. The binary decoder and textual parser
are ordinary MORF modules that can be invoked with `runb`.

Load the saved improved optimizer and inspect the new session:

```text
activate selfhost/morf_only/modules/optimizer-evolved.ir.i64
status
exit
```

Loading this saved version does not run evolution. A new process starts with
generation zero and no active optimizer; activation selects its initial code.
The canonical baseline remains `modules/optimizer.ir.i64`, separately from
`modules/optimizer-evolved.ir.i64`. Verified parser and native-pipeline modules
are also in `modules/`.

After preparing an input IR file, `run @active INPUT.i64 OUTPUT.i64` uses the
selected optimizer. A further improvement run requires an explicit `evolve`
command. It may install its named optimizer when no initial optimizer has
been activated; otherwise the supplied file must match the active code exactly.

## Three cycles, then stop

A successful improvement run completes exactly three bounded attempts.
Candidates may be rejected; three attempts do not guarantee three activations.
The host records that evolution has started before entering the coordinator.
A second `evolve` is rejected, including after a failed first invocation.
Startup, activation, `run`, `status` and `save` never start additional cycles.

Each accepted candidate updates the active publication descriptor. Subsequent
`run @active` calls read that descriptor. After the third attempt, automatic
work ends and the process waits for an explicit command.

An artifact-write failure does not undo an accepted engine change. The active
optimizer and log remain retained. Use `save` with new filenames to retrieve
them without another improvement run. If one file was already written before
the failure, it remains present and cannot be overwritten by this interface.

Useful output lines are:

```text
READY 0 pid
ACTIVE generation active_ir_words
STATUS pid generation completed_cycles accepted_cycles
EVOLVED cycles accepted
OK target_instructions output_words
ERR status detail
```

For `runp`, the final `OK` field is the number of binary bytes written.

## Bounds and files

| Resource | Current limit |
|---|---:|
| Command line | 1,024 ASCII bytes |
| Module IR file | 500,000 words / 4,000,000 bytes |
| Module registers / instructions | 4,096 / 100,000 |
| Word input | 1,048,576 words / 8 MiB |
| Byte input for `runb` | 1 MiB |
| Guest array payload / exported output | 32 MiB / 16 MiB |
| Guest execution fuel | 100 million |
| Packed binary artifact | 16 MiB, also subject to the packed-output limit |

Inputs must be regular files; symlinks are refused. Outputs use exclusive
creation. The host checks partial I/O, fsyncs and closes completed files.
`runp` checks the whole `[1297044101, 1, byteCount, fragmentCount, ...]`
envelope before creating its output, writes through a 4 KiB buffer, and applies
mode `0755` only after decoding and writing. It does not execute the artifact.

The current CLI accepts one input file per module call. Multi-section compiler
envelopes must already be prepared for the relevant MORF pipeline stage.

## Seed provenance and completed proof

The initial seed is a separate trusted executable. The existing MORF engine
runs the MORF bootstrap compiler and stream linker through validated ordinary
IR carriers. Code generation and relocation belong to MORF. Authoring tools
may supply instruction data and copy emitted bytes; they are not an
operational compiler or engine.

Matching `.ir.i64` and `.ir.json` seeds accompany the authoritative MORF source.
The canonical MORF parser reparsed itself and the required sources: 14 sources
were parsed, with 13 exact source/seed matches. The full MORF linker reproduced
the initially stream-linked kernel exactly, providing the fourteenth byte
comparison. The ELF packager was parsed from its canonical source; it has no
committed compact seed to compare. See the [source proof](../../verification/morf-only/source/result.txt).

The MORF bootstrap compiler then reproduced all 10,114 native instruction
blocks and the ELF/data windows: all 163 windows matched, and the complete
5,709,840-byte executable was identical. See the
[native reproduction proof](../../verification/morf-only/native-seed/result.json).

The [live proof](../../verification/morf-only/live-v3/result.json) completed
exactly three attempts and accepted three changes in one process, PID 17.
The optimizer shrank from 1,090 to 1,087 instructions. Its training-case VM
steps fell from 4,910 to 4,904; held-out steps fell from 2,144 to 2,142.
The independent control returned identical output, using 968 instead of 969
steps. These are small reductions in VM work, not measured wall-clock or RSS
improvements.

That same process preserved generation 3 after an intentionally failed artifact
write, recovered its output through `save`, rejected another `evolve`, and
compiled/wrote a native example that exited with result 23. The engine ELF
remained unchanged. Static ELF headers and process maps showed no dynamic
runtime dependency; syscall tracing and child-process snapshots were unavailable
in the test environment. Full SDK parity and general performance superiority
are not established by this proof.

For source verification after promotion, choose a new output directory:

```sh
selfhost/morf_only/verify_sources.sh bin/morf-engine verification/morf-only/source-repeat
```

The verifier now reads the promoted modules and `kernel.ir.i64`; its parsing,
linking and comparison logic is unchanged. The retained original transcript
preserves the bootstrap paths actually used. This verification runs no evolution
cycles. The full result and scope are in [MORF_ONLY_RESULTS.md](../../docs/MORF_ONLY_RESULTS.md).

See [bootstrap compiler details](bootstrap_native.md),
[host limits and ABI](seed_controller.json), and
[VM seed provenance](vm_seed.json).
