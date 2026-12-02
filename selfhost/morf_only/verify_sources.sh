#!/usr/bin/env bash
# Focused MORF source/seed provenance check. Bash only transports commands,
# concatenates documented input envelopes and compares output bytes.
# Every decoder, parser and linker operation executes in the MORF ELF.
# This script never activates an optimizer or starts evolution.
set -euo pipefail
export LC_ALL=C

script_path=$(realpath "$0")
repo=$(cd "$(dirname "$script_path")/../.." && pwd)
cd "$repo"
engine=bin/morf-engine
proof=verification/morf-only/source
if (( $# > 0 )); then engine=$1; fi
if (( $# > 1 )); then proof=$2; fi
if (( $# > 2 )); then
  printf 'Usage: %s [MORF_ELF [NEW_PROOF_DIRECTORY]]\n' "$0" >&2
  exit 2
fi

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
for value in "$engine" "$proof"; do
  [[ -n "$value" && "$value" != *[[:space:]]* ]] ||
    fail 'Engine and proof paths must be nonempty and contain no whitespace'
done
[[ -x "$engine" && -f "$engine" ]] || fail "Verified ELF not executable: $engine"
for dependency in realpath cmp od stat sha256sum mkfifo; do
  command -v "$dependency" >/dev/null || fail "Missing tool: $dependency"
done
mkdir -p "$(dirname "$proof")"
mkdir "$proof" || fail 'Proof directory must be new'
mkdir "$proof/parsed" "$proof/decoded"
: >"$proof/commands.txt"
: >"$proof/transcript.txt"
: >"$proof/comparisons.tsv"

engine_pid=
cleanup() {
  local result=$?
  trap - EXIT
  exec 3>&- 4<&- || true
  if [[ -n "$engine_pid" ]]; then
    if kill -0 "$engine_pid" 2>/dev/null; then
      kill "$engine_pid" 2>/dev/null || true
    fi
    wait "$engine_pid" 2>/dev/null || true
  fi
  rm -f "$proof/input.pipe" "$proof/output.pipe"
  exit "$result"
}
trap cleanup EXIT

# These are positive sizes and fixed protocol words only, not MORF IR parsing.
pack_words() {
  local word byte escape index
  for word; do
    [[ "$word" =~ ^[0-9]+$ ]] || fail 'Invalid envelope word'
    for (( index=0; index<8; index++ )); do
      byte=$(( (word >> (index * 8)) & 255 ))
      printf -v escape '\\%03o' "$byte"
      printf '%b' "$escape"
    done
  done
}
word_count() {
  local bytes
  bytes=$(stat -c %s "$1")
  (( bytes % 8 == 0 )) || fail "Misaligned word file: $1"
  printf '%s' "$(( bytes / 8 ))"
}
receive() {
  IFS= read -r -t 60 reply <&4 || fail 'MORF response missing or timed out'
  printf '%s\n' "$reply" >>"$proof/transcript.txt"
}
request() {
  local command=$1 expected=$2
  printf '%s\n' "$command" >>"$proof/commands.txt"
  printf '%s\n' "$command" >&3
  receive
  [[ "$reply" =~ $expected ]] || fail "Unexpected MORF response: $reply"
}
matches=0
sources=0
compare() {
  local name=$1 actual=$2 expected=$3
  cmp "$actual" "$expected" ||
    fail "Source and seed differ: $name"
  printf '%s\tMATCH\t%s\t%s\n' "$name" "$actual" "$expected" >>"$proof/comparisons.tsv"
  matches=$(( matches + 1 ))
}
parse_source() {
  local name=$1 source=$2 expected=$3
  request "runb $proof/parsed/parser.ir.i64 $source $proof/parsed/$name.ir.i64" '^OK [0-9]+ [0-9]+$'
  sources=$(( sources + 1 ))
  if [[ -n "$expected" ]]; then
    compare "$name" "$proof/parsed/$name.ir.i64" "$expected"
  else
    printf '%s\tPARSED_CANONICAL_SOURCE\t%s\n' "$name" "$source" >>"$proof/comparisons.tsv"
  fi
}

mkfifo "$proof/input.pipe" "$proof/output.pipe"
"$engine" <"$proof/input.pipe" >"$proof/output.pipe" 2>"$proof/stderr.txt" &
engine_pid=$!
exec 3>"$proof/input.pipe"
exec 4<"$proof/output.pipe"
receive
[[ "$reply" =~ ^READY[[:space:]]0[[:space:]][0-9]+$ ]] ||
  fail "Invalid startup: $reply"
printf 'pid=%s\n' "$engine_pid" >"$proof/process.txt"
request status '^STATUS [0-9]+ 0 0 0$'

# The only initial ordinary-IR seed is the bounded MORF binary decoder.
# Decode the canonical compact parser, then make that parser parse itself.
request "runb selfhost/morf_only/modules/binary_decoder.ir.i64 selfhost/modules/parser.morf $proof/decoded/parser.ir.i64" '^OK [0-9]+ [0-9]+$'
request "runb $proof/decoded/parser.ir.i64 selfhost/src/parser.morf.txt $proof/parsed/parser.ir.i64" '^OK [0-9]+ [0-9]+$'
sources=$(( sources + 1 ))
compare parser "$proof/parsed/parser.ir.i64" "$proof/decoded/parser.ir.i64"

# After its exact self-reproduction, use only the reparsed parser.
parse_source binary_decoder selfhost/morf_only/binary_decoder.morf.txt selfhost/morf_only/modules/binary_decoder.ir.i64
parse_source ir_linker selfhost/morf_only/ir_linker.morf.txt selfhost/morf_only/modules/ir_linker.ir.i64
parse_source native_inputs selfhost/morf_only/native_inputs.morf.txt selfhost/morf_only/modules/native_inputs.ir.i64
parse_source bootstrap_native selfhost/morf_only/bootstrap_native.morf.txt selfhost/morf_only/bootstrap_native.ir.i64
parse_source stream_linker selfhost/morf_only/stream_linker.morf.txt selfhost/morf_only/stream_linker.ir.i64
parse_source seed_controller selfhost/morf_only/seed_controller.morf.txt selfhost/morf_only/seed_controller.ir.i64
parse_source vm selfhost/live_engine/vm.morf.txt selfhost/morf_only/vm.ir.i64
parse_source evolution selfhost/live_engine/evolution.morf.txt selfhost/live_engine/evolution.ir.i64

# The active optimizer and the native pipeline are prepared for the focused
# operational proof. Decoding and source parsing must yield exactly equal IR.
for module in optimizer analysis native_optimizer native_lowering native_emitter; do
  request "runb $proof/parsed/binary_decoder.ir.i64 selfhost/modules/$module.morf $proof/decoded/$module.ir.i64" '^OK [0-9]+ [0-9]+$'
  parse_source "$module" "selfhost/src/$module.morf.txt" "$proof/decoded/$module.ir.i64"
done
# The ELF packager has a canonical source and a checked ordinary-IR module.
# It has no committed compact seed; compare the deployed IR directly.
parse_source engine_elf selfhost/src/engine_elf.morf.txt selfhost/morf_only/modules/engine_elf.ir.i64

# Full-linker protocol: magic, version, part count, shared register count,
# one word count per part, then the three exact IR arrays.
# Bash does no label, register, instruction or jump transformation.
host_words=$(word_count "$proof/parsed/seed_controller.ir.i64")
vm_words=$(word_count "$proof/parsed/vm.ir.i64")
evolution_words=$(word_count "$proof/parsed/evolution.ir.i64")
{
  pack_words 1297044112 1 3 32 "$host_words" "$vm_words" "$evolution_words"
  cat "$proof/parsed/seed_controller.ir.i64" "$proof/parsed/vm.ir.i64" "$proof/parsed/evolution.ir.i64"
} >"$proof/link-input.i64"
request "run $proof/parsed/ir_linker.ir.i64 $proof/link-input.i64 $proof/linked-kernel.ir.i64" '^OK [0-9]+ [0-9]+$'
compare linked_kernel "$proof/linked-kernel.ir.i64" selfhost/morf_only/kernel.ir.i64
request status '^STATUS [0-9]+ 0 0 0$'
request exit '^BYE [0-9]+ 0$'
exec 3>&- 4<&-
wait "$engine_pid"
engine_pid=

[[ ! -s "$proof/stderr.txt" ]] || fail 'MORF wrote unexpected stderr'
sha256sum \
  "$engine" "$script_path" \
  selfhost/modules/parser.morf selfhost/src/parser.morf.txt \
  selfhost/morf_only/*.morf.txt \
  selfhost/live_engine/vm.morf.txt selfhost/live_engine/evolution.morf.txt \
  selfhost/src/optimizer.morf.txt selfhost/src/analysis.morf.txt \
  selfhost/src/native_optimizer.morf.txt selfhost/modules/native_optimizer.morf \
  selfhost/src/native_lowering.morf.txt selfhost/src/native_emitter.morf.txt \
  selfhost/src/engine_elf.morf.txt \
  "$proof"/parsed/*.i64 "$proof/linked-kernel.ir.i64" \
  >"$proof/SHA256SUMS"
{
  printf 'PASS\n'
  printf 'canonical_sources_parsed=%s\n' "$sources"
  printf 'exact_byte_comparisons=%s\n' "$matches"
  printf 'autonomous_cycles=0\n'
  printf 'parser=canonical MORF; decoder=MORF; linker=MORF\n'
  printf 'shell_role=command transport, size envelope, file concatenation, cmp and hashes\n'
  printf 'scope=bootstrap source identity and required native pipeline; no general suite\n'
} >"$proof/result.txt"
cat "$proof/result.txt"
