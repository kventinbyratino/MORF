# Current MORF comparison fixtures

These are source fixtures for comparing the current standalone MORF path with
independent C/Rust implementations. They do not change the engine, optimizer,
Evolution or IFC-RC. Parse them with the canonical MORF parser. Native fixtures
use the current helper-free `analysis -> native_lowering -> native_emitter ->
engine_elf` mode-0 pipeline, not the historical Rust-hosted Direct SIMD path.

## Shared algorithm and input

Input is exactly two signed little-endian i64 words, `[n, seed]`. Supported
values are `0 <= n <= 1,048,576` and `1 <= seed <= 65,535`. No benchmark size,
seed or result is embedded in the executable as a compile-time workload input.

| Fixture | Algorithm | Checksum |
|---|---|---|
| `scalar_*` | Start `state=seed`; repeat `state=(state*48271)%2147483647` exactly `n` times | Final `state`; `seed` when `n=0` |
| `array_*` | Allocate `n` i64 elements; fill `a[i]=((17*i+seed)%1009)-504`; then sum them in a separate loop | Sum; `0` when `n=0` |

All admitted arithmetic fits signed i64. The scalar state stays below
2,147,483,647, so its intermediate multiplication is below 104 trillion.
An array element is in `[-504,504]`; even the absolute worst-case sum for the
maximum admitted length is at most 528,482,304. Native byte-size and element
address calculations are bounded by the same `n` limit.

At `n=262,144` the array payload is 2 MiB. At the maximum it is 8 MiB. These
are payload sizes, not process RSS or executable-file sizes.

## Native interface and timing

`scalar_native.morf.txt` and `array_native.morf.txt` require the standalone ELF
layout documented in `selfhost/live_engine/ELF.md`. `r0` is the sole six-word
syscall scratch array. Initial `r1` points to its data. Private input, output
and clock buffers occupy 96 bytes from `0x20100000`, inside the ELF's RW arena.
No external native helpers or libraries are called.

The process reads 16 bytes from stdin, validates the input, calls Linux
`clock_gettime(CLOCK_MONOTONIC)`, performs the complete workload, and reads the
clock again. The array workload uses anonymous private read/write `mmap`, then
fills, reduces and `munmap`s the allocation before the ending clock call. A
zero-length array skips `mmap` and `munmap`.

The process writes exactly 16 bytes to stdout:

```text
[checksum: i64 little-endian, elapsed_ns: i64 little-endian]
```

It then waits for **one acknowledgment byte on stdin**, of any value, before
exiting successfully. The observer can read that live PID's `VmHWM`, `VmRSS`
and other `/proc` fields after receiving the result and before sending the ACK.
The ACK wait is outside `elapsed_ns`; a full process-wall measurement must
either end at result receipt or explicitly report its inclusion of observer
work. Capture peak RSS separately; do not identify it with current post-free
RSS or with ELF size.

Partial input/output and EINTR are handled, with at most 4,096 attempts in each
transfer. Early EOF, invalid input, syscall failure or a malformed clock result
exits with status 2. A missing ACK blocks by design, so the external observer
must enforce its own process deadline. A native arithmetic/fuel fault retains
the ELF wrapper's normal nonzero exit semantics. There is no fallback value
for a failed clock or memory allocation.

Input parsing, process startup, final output and ACK are outside the internal
clock interval. Allocation, page faults incurred during fill, fill, reduction,
free and MORF's native checks are inside it. Internal elapsed time and external
process wall time are separate metrics.

## Ordinary VM interface

`scalar_vm.morf.txt` and `array_vm.morf.txt` use the ordinary fixed ports:
`r0:i64[]` input, `r1:i64[]` output, `r2:i64` diagnostic, `r3:i64` status.
Success has status/diagnostic zero and exports one checksum word. Invalid
input returns status 1. They contain only ordinary operations and no clock,
physical-memory or system-call instructions.

Use the already running current engine's `run` command. Its observable request
duration includes input/IR loading, validation, execution, output writing and
fsync. This is a **warm request** measurement, not an internal kernel timer.
Do not silently compare it with native `elapsed_ns` under one identical timing
label. A fresh-process measurement additionally includes engine startup.

The array VM target uses approximately `15*n` ordinary instructions plus
fixed setup/export work and the `n`-word array-allocation fuel charge. The
scalar target uses approximately `6*n` ordinary instructions. Both fit the
current 100-million fuel and 32 MiB array-payload limits throughout the declared
domain. Their ordinary array checks remain enabled; the trusted native system
fixtures instead access their explicitly admitted mappings through raw memory.
This memory-safety boundary differs and must accompany the comparison.
