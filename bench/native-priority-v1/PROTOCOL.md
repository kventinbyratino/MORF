# Native priority v1: frozen before/after comparison

This protocol is fixed before the main before/after measurements. The original
comparison sources, inputs, independent C/Rust references and old mode-0 ELF
artifacts are immutable. Their source revision is 5cf04a4e; the restored local
Git checkpoint is recorded separately in RESTORE_PROVENANCE.json.

## Workloads and sample plan

- Exactly the existing scalar LCG and array fill/reduction algorithms in
  `bench/morf-only-comparison/workloads`; no workload-specific source rewriting.
- `n = 1,048,576`; seeds `17, 257, 65521`; the array payload is 8 MiB.
- Old MORF ELF, candidate MORF ELF, Rust and C execute on the same host and CPU.
- Two uncounted fresh-process warmups and seven measured fresh processes per
  workload/seed/implementation. Four implementations are interleaved, with
  reproducible randomized order inside each repetition.
- All results must match the independent scalar modular-power or array-sum
  oracle. Failed runs are recorded and terminate the main experiment; they
  are not silently dropped or replaced.
- Internal CLOCK_MONOTONIC time includes the kernel and array allocation/fill/
  reduction/free. Input/output, process startup and observer ACK are excluded.
- VmHWM is read from the actual live child before ACK. VmRSS after free is
  recorded separately and is never substituted for peak RSS. File size and
  virtual address space are not called RAM.

## Acceptance for this change

The focused semantic gate is mandatory, including the relevant fuel and fault
identity behavior of the proposed optimization. Changes to trusted permissions
or removal of required checks do not qualify as speedups.

For the narrow fixed performance corpus, the predeclared candidate threshold is
at least **1.05x geometric mean speedup** over the old MORF ELF across the six
workload/seed cases, using seven-sample medians. No case may have a candidate
median above **1.05 times** its baseline median. Peak RSS changes are reported
explicitly as a possible tradeoff; they are not hidden inside the timing score.

This gate assesses this change only. It does not redefine or close the broader
goal of matching Rust/C or the old 24-algorithm corpus. If a
previously implemented speed mode becomes available through the standalone
pipeline, label the comparison mode 0 -> speed. Do not claim a newly invented
backend optimization or pretend that mode 0 itself became faster.

## Boundaries

Compilation and process-start costs are recorded separately where available.
The steady kernel score does not include compilation. No Evolution is invoked.
The immutable bin/morf-engine is retained. Old inputs and outputs are not
overwritten. Main results go to a fresh directory under verification/
native-priority-v1; exploratory profiling remains separately labeled.

The measurement driver uses Python as external measurement infrastructure.
The operational parser, planner, compiler and ELF writer must execute MORF.
