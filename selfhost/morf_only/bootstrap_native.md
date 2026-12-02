# MORF native bootstrap compiler

`bootstrap_native.morf.txt` contains the complete executable code-generation
algorithm. `bootstrap_native.ir.i64` and `bootstrap_native.ir.json` are two
transport representations of that same authored instruction stream, permitting
the existing MORF engine to validate and run the compiler without invoking a
legacy parser or host. The newly bootstrapped MORF parser must subsequently
reparse the source and reproduce its IR exactly.

The bootstrap compiler is an ordinary MORF module. It produces data; it cannot
execute a privileged instruction or replace the running engine's immutable
root. Its output builds a separate, owner-selected trusted ELF executable.

## Carrier format

Requests and responses use valid ordinary IR, so the existing bounded optimizer
interface can transport them without weakening its validation:

```text
[1297044038, 2, 2, payload_word_count + 1, 0, 0]
+ [1, 1, payload_word, 0] for every payload word
+ [0, 1, 0, 0]
```

These are two i64 registers, a sequence of `const.i64 r1` instructions and
`halt r1`. An ordinary input without the reserved first literal is copied
unchanged. This preserves the existing acceptance probe. A request using the
reserved literal must have the complete, exact carrier shape.

Request payload:

```text
[1297044110, 1, mode, R, total_PC_count, first_PC, count, 0, 0, 0]
+ R type tags
+ instruction records, only for mode 0
```

Type tags are the existing 0=i64, 1=bool, 2=i64[]. Register r0 must be the sole
array; r1 and r2 must be i64. All tags, referenced registers, operand types,
unused fields, branch targets and fallthroughs are checked. Register counts
are 3..4096 and total instruction counts 1..16384.

| Mode | `first_PC`, `count` | Output bytes |
|---|---|---|
| 0 | First source PC, 1..64 instructions | Consecutive 512-byte native blocks |
| 1 | 0, 0 | 256-byte native entry/exit/fault prefix |
| 2 | 0, 0 | First 4096 bytes of the ELF file |
| 3 | 0, 1024 | Initial Context and array-header window |
| 3 | 524288, 16 | Initial scalar-slot window |

Mode 0 appends exactly `count` records `[opcode, a, b, c]` after the type tags.
Other modes have no appended instruction records. The windows in mode 3 are
relative to the RW segment, not to the start of the ELF file.

Response payload:

```text
[1297044111, 1, status, byte_count, fragment_count]
+ repeated [width, packed_little_endian_bytes]
```

Status 0 succeeds. Status 1 rejects the request and carries zero bytes and
fragments. Positive widths are 1..7 and packed values fit that width. A
negative width describes `-width` zero bytes and requires a packed value of
zero. Width zero is invalid. Positive fragments may contain embedded zero
bytes; an entirely zero fragment absorbs the complete following zero run.
This compacts the unused padding of native instruction blocks without
changing any machine-code byte.

Two passes count fragments and then allocate and fill the exact output
carrier. The 16,384-word carrier cap remains enforced: an excessively dense
batch is rejected, and its caller can request smaller batches. The
module-level HALT status and diagnostic remain zero; protocol rejection is
reported inside the response carrier.

## Native profile

Supported instructions are ordinary scalar/Boolean operations 0..20 and
privileged syscall/raw-memory operations 25..30. Array operations 21..24 and
atomics 31..38 are explicitly rejected. This deliberately small bootstrap
profile is sufficient for the MORF VM and file-loading host. The existing
full MORF native compiler remains responsible for the complete language once
the generic MORF host is running.

The compiler emits checked arithmetic, exact source-PC fault reporting and
one fuel charge per source instruction. All jumps target checked block
boundaries. Each nonterminal block ends with an explicit jump to its
successor, making zero padding unreachable. `memory.copy` uses overlapping
copy semantics and restores the direction flag. `syscall6` checks that the
sole array header has six elements before loading Linux's syscall registers.
Raw addresses retain the trusted system-program contract.

Native ABI:

- r12 = Context; r13 = compact scalar slots; r15 = remaining fuel;
  rbx = executed instruction count.
- Logical scalar register rN is at `slots + 8*(N-1)`.
- `const.i64` embeds its signed immediate, so there is no external constant
  table or runtime helper address.
- The native entry preserves the System V callee-saved registers.

## ELF and fault layout

The ELF is Linux x86-64 ET_EXEC. Its RX base is `0x400000`, native entry is
`0x401000`, and PC 0 begins at `0x401100`. Source PC n begins 512*n bytes
after PC 0. The RX file size is `4096 + 256 + 512*total_PC_count`.

The RW file offset is the next 4096-byte boundary after the RX extent. Its
virtual base is `0x20000000`, file size `0x80010`, and memory size 16 MiB.
Unwritten file intervals and BSS must be zero. The initial data windows set
the Context, its six-word scratch-array header, initial r1=`0x20000200`, and
initial r2=`0x20080000`. Native fuel starts at `2^62`. The stack is explicitly
non-executable, and neither load segment is writable/executable.

| Native-prefix offset | Purpose |
|---:|---|
| 0 | Prologue and jump to PC 0 |
| 64 | Save fuel/count and return |
| 96 | Fuel exhaustion, fault kind 1 |
| 112 | Arithmetic overflow, fault kind 6 |
| 128 | Division by zero, fault kind 7 |
| 144 | Invalid system argument, fault kind 10 |
| 160 | Reserved alignment fault, kind 11 |
| 176 | Reserved internal fault, kind 9 |

The ELF entry trampoline calls the native entry with the Context pointer.
On return it exits with the nonzero fault kind, or otherwise the program's
HALT result. Reserved fault entries do not imply support for atomics in this
bootstrap profile.
