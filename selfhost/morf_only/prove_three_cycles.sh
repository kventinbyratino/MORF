#!/usr/bin/env bash
# Focused proof transport only. All proposals, validation, execution,
# publication, compilation and artifact writing execute inside MORF.
set -euo pipefail
if (( $# != 3 )); then
  printf 'Usage: %s ENGINE VERIFIED_MODULES NEW_PROOF_DIRECTORY\n' "$0" >&2
  exit 2
fi
engine=$(realpath "$1")
modules=$(realpath "$2")
out=$(realpath -m "$3")
repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
[[ ! -e $out && $engine != *' '* && $modules != *' '* && $out != *' '* ]]
mkdir -p "$out"
for module in optimizer parser analysis native_lowering native_emitter engine_elf native_inputs; do
  [[ -s $modules/$module.ir.i64 ]] || { printf 'Missing verified module: %s\n' "$module" >&2; exit 2; }
done
cp "$modules/optimizer.ir.i64" "$out/optimizer-before.ir.i64"
printf 'existing-output-must-remain-unchanged\n' > "$out/existing.ir"
sha256sum "$out/existing.ir" > "$out/existing.sha256"
sha256sum "$engine" > "$out/engine-before.sha256"
: > "$out/transcript.txt"
: > "$out/commands.txt"

# Independent caller fixture: optimization must preserve the same result before
# and after the engine changes. The coordinator has its own 12 owner cases.
cat > "$out/control.morf.txt" <<'MORF'
morf 2
reg r0 i64
reg r1 i64
reg r2 i64
reg r3 i64
0: const.i64 r0 123
1: const.i64 r1 -19
2: add r2 r0 r1
3: const.i64 r3 0
4: add r2 r2 r3
5: halt r2
MORF

readelf -h -lW "$engine" > "$out/engine-elf.txt"
! rg 'INTERP|DYNAMIC|RWE' "$out/engine-elf.txt"
# ptrace is unavailable in this workspace. Record direct /proc observations
# and source/native identities rather than claiming a syscall trace.
coproc MORF_PROOF { exec "$engine" 2> "$out/stderr.txt"; }
trace_pid=$MORF_PROOF_PID
exec {engine_read}<&"${MORF_PROOF[0]}"
exec {engine_write}>&"${MORF_PROOF[1]}"
proof_pid=''
cleanup() {
  if [[ -n ${proof_pid:-} ]] && kill -0 "$proof_pid" 2>/dev/null; then
    kill -TERM "$proof_pid" 2>/dev/null || true
  fi
  wait "$trace_pid" 2>/dev/null || true
}
trap cleanup EXIT

morf_read() {
  local retries=0 read_status=0
  while true; do
    if IFS= read -r -t 10 MORF_REPLY <&"$engine_read"; then break; else read_status=$?; fi
    if (( read_status <= 128 )); then
      printf 'MORF output closed unexpectedly (read status %s)\n' "$read_status" >&2
      cat "$out/stderr.txt" >&2
      return 1
    fi
    retries=$((retries + 1))
    if (( retries >= 60 )) || ! kill -0 "$trace_pid" 2>/dev/null; then
      printf 'MORF response failed or exceeded 600 seconds\n' >&2
      return 1
    fi
    printf 'Waiting for current MORF command (%s seconds)\n' "$((retries * 10))" >&2
  done
  printf '< %s\n' "$MORF_REPLY" | tee -a "$out/transcript.txt"
}
morf_command() {
  local command=$1
  printf '%s\n' "$command" >> "$out/commands.txt"
  printf '> %s\n' "$command" >> "$out/transcript.txt"
  printf '%s\n' "$command" >&"$engine_write"
  morf_read
}
morf_command_ok() {
  morf_command "$1"
  [[ $MORF_REPLY == 'OK '* ]] || { printf 'Expected OK, got %s\n' "$MORF_REPLY" >&2; return 1; }
}

morf_read
[[ $MORF_REPLY =~ ^READY\ 0\ ([0-9]+)$ ]]
proof_pid=${BASH_REMATCH[1]}
start_before=$(awk '{print $22}' "/proc/$proof_pid/stat")
cp "/proc/$proof_pid/maps" "$out/maps-before.txt"
readlink "/proc/$proof_pid/exe" > "$out/executable-path.txt"
children_available=false
if [[ -r /proc/$proof_pid/task/$proof_pid/children ]]; then
  children_available=true
  cat "/proc/$proof_pid/task/$proof_pid/children" > "$out/children-before.txt"
fi
morf_command status
[[ $MORF_REPLY == "STATUS $proof_pid 0 0 0" ]]
morf_command "activate $modules/optimizer.ir.i64"
[[ $MORF_REPLY == 'ACTIVE 0 '* ]]
morf_command_ok "runb $modules/parser.ir.i64 $out/control.morf.txt $out/control.ir.i64"
morf_command_ok "run @active $out/control.ir.i64 $out/before.ir.i64"
read -r _ before_steps before_words <<< "$MORF_REPLY"

# The ONLY actual evolution invocation. Its deliberately occupied output path
# proves that a persistence error cannot revert an already published version.
morf_command "evolve $modules/optimizer.ir.i64 $out/existing.ir $out/unused-log.i64"
[[ $MORF_REPLY == 'ERR -101 -17' ]]
sha256sum -c "$out/existing.sha256"
[[ ! -e $out/unused-log.i64 ]]
morf_command status
read -r tag observed_pid generation cycles accepted <<< "$MORF_REPLY"
[[ $tag == STATUS && $observed_pid == "$proof_pid" && $cycles == 3 ]]
(( accepted >= 1 && accepted <= 3 && generation == accepted ))
printf '%s\n' "$MORF_REPLY" > "$out/status-after-evolution.txt"
morf_command "save $out/optimizer-after.ir.i64 $out/evolution.i64"
[[ $MORF_REPLY == "SAVED 3 $accepted" ]]
morf_command_ok "run @active $out/control.ir.i64 $out/after.ir.i64"
read -r _ after_steps after_words <<< "$MORF_REPLY"
cmp "$out/before.ir.i64" "$out/after.ir.i64"
(( after_steps <= before_steps && after_words == before_words ))

# A second request is refused before entering the coordinator.
morf_command "evolve $modules/optimizer.ir.i64 $out/forbidden.ir $out/forbidden-log.i64"
[[ $MORF_REPLY == 'ERR -105 3' ]]
[[ ! -e $out/forbidden.ir && ! -e $out/forbidden-log.i64 ]]
morf_command status
[[ $MORF_REPLY == "STATUS $proof_pid $generation 3 $accepted" ]]

# Compile, emit and write an ELF with the same live MORF process.
source "$repo/selfhost/morf_only/native_compile_commands.sh"
morf_prove_native "$out/native" "$modules"
morf_command status
[[ $MORF_REPLY == "STATUS $proof_pid $generation 3 $accepted" ]]
start_after=$(awk '{print $22}' "/proc/$proof_pid/stat")
[[ $start_before == "$start_after" ]]
cp "/proc/$proof_pid/maps" "$out/maps-after.txt"
if [[ $children_available == true ]]; then
  cat "/proc/$proof_pid/task/$proof_pid/children" > "$out/children-after.txt"
fi
sha256sum "$engine" > "$out/engine-after.sha256"
cmp "$out/engine-before.sha256" "$out/engine-after.sha256"
morf_command exit
[[ $MORF_REPLY == 'BYE '* ]]
exec {engine_write}>&-
exec {engine_read}<&-
wait "$trace_pid"
proof_pid=''
trap - EXIT

# No dynamic runtime is mapped; no subprocess is present at either snapshot.
# This is deliberately not represented as a complete syscall trace.
if [[ $children_available == true ]]; then
  [[ ! -s $out/children-before.txt && ! -s $out/children-after.txt ]]
fi
awk '$2 ~ /w/ && $2 ~ /x/ {found=1} END {exit found}' "$out/maps-before.txt" "$out/maps-after.txt"
awk '$6 ~ /^\// {print $6}' "$out/maps-before.txt" "$out/maps-after.txt" | sort -u > "$out/mapped-files.txt"
[[ $(cat "$out/mapped-files.txt") == "$engine" ]]
[[ ! -s $out/stderr.txt ]]

# Decode proof data; jq is reporting only, never on the engine path.
od -An -v -td8 -w8 "$out/evolution.i64" | jq -s '.' > "$out/evolution-words.json"
jq --arg pid "$observed_pid" --arg start "$start_before" \
   --arg engine_sha "$(cut -d' ' -f1 "$out/engine-before.sha256")" \
   --argjson before_steps "$before_steps" --argjson after_steps "$after_steps" \
   --argjson children_available "$children_available" '
  . as $w | {
    schema:"morf.only.three-cycles.v1", passed:true,
    pid:($pid|tonumber), process_start_ticks:$start, engine_sha256:$engine_sha,
    attempts:$w[2], accepted:$w[3], initial_generation:$w[4], final_generation:$w[5],
    initial_ir_words:$w[6], final_ir_words:$w[7], stop_code:$w[8],
    training_cases:$w[9], holdout_cases:$w[10],
    cycles:[range(0;$w[2]) as $i | ($w[14]+$i*$w[11]) as $at | {
      cycle:$w[$at], generation_before:$w[$at+1], generation_after:$w[$at+2],
      baseline_instructions:$w[$at+3], candidate_sites:$w[$at+4],
      candidates_tested:$w[$at+5], accepted:$w[$at+10], selected_pc:$w[$at+11],
      training_steps_before:$w[$at+12], training_steps_after:$w[$at+13],
      holdout_steps_before:$w[$at+17], holdout_steps_after:$w[$at+18],
      improvement_basis_points:$w[$at+19], status:$w[$at+16]
    }],
    independent_control:{before_steps:$before_steps,after_steps:$after_steps,output_identical:true},
    artifact_failure_preserved_publication:true, save_recovered:true,
    repeated_evolve_rejected:true, elf_unchanged:true, same_process:true,
    runtime_dependency_check:{direct_static_elf:true,only_engine_file_mapped:true,
      children_snapshot_available:$children_available,
      children_at_snapshots:(if $children_available then 0 else null end),
      syscall_trace_available:false}, native_example_exit:23,
    metric:"optimizer VM target instruction steps; no wall-clock or RSS claim"
  }' "$out/evolution-words.json" > "$out/result.json"
jq -e '.attempts==3 and .stop_code==3 and (.cycles|length)==3 and .accepted>=1' "$out/result.json" >/dev/null
sha256sum "$out/optimizer-before.ir.i64" "$out/optimizer-after.ir.i64" "$out/evolution.i64" > "$out/artifact-sha256.txt"
printf 'PASS: exactly three MORF cycles; result: %s/result.json\n' "$out"
