#!/usr/bin/env bash
# Resume the retained MORF-only bootstrap. Bash is binary transport only:
# MORF selects every instruction byte and relocation. No language compiler,
# parser, optimizer or VM is implemented here.
set -euo pipefail
export LC_ALL=C

if (($# < 1 || $# > 2)); then
    printf 'Usage: %s TRUSTED_MORF_ENGINE [NEW_PROOF_DIRECTORY]\n' "$0" >&2
    exit 2
fi
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
root=$(cd -- "$script_dir/../.." && pwd)
cd -- "$root"
engine=$(realpath -- "$1")
proof=${2:-target/morf-only/resume-proof}
seed=target/morf-only/morf-seed
seed_ir=target/morf-only/seed.ir.i64
compiler=selfhost/morf_only/bootstrap_native.ir.i64
first_pc=7232
expected_seed_ir=8de3ea3f2c09aa1d73493e2cc35511a3103c9f56e8724ae76b6d9264c17d7bd7
expected_compiler=894569aca7cf2b76021d62fbdd9f8d6614860ce5461919ec02f3d4aee698636c
expected_partial=93d03a74558799eb8bdd7c0bbb9fa502758f913696910446dd417dfa477acd0f
expected_engine=395d6b60cb5acc77bdf8e9755db312146677c1346f4550a47ea13a1597fb6ba2

fail() { printf 'bootstrap: %s\n' "$*" >&2; exit 1; }
digest() { local result; result=$(sha256sum -- "$1"); printf '%s' "${result%% *}"; }
[[ -x $engine && -f $seed && -f $seed_ir && -f $compiler ]] || fail 'missing seed inputs'
[[ $(digest "$seed_ir") == "$expected_seed_ir" ]] || fail 'retained IR identity differs'
[[ $(digest "$compiler") == "$expected_compiler" ]] || fail 'MORF compiler identity differs'
[[ $(digest "$seed") == "$expected_partial" ]] || fail 'partial ELF identity differs'
[[ $(digest "$engine") == "$expected_engine" ]] || fail 'trusted engine identity differs'
[[ ! -e $proof ]] || fail 'proof directory must be new'
mkdir -- "$proof"
proof=$(realpath -- "$proof")
mkdir -- "$proof/frames" "$proof/windows"
cp -- "$seed" "$proof/inherited-partial.elf"
readelf -h -lW -- "$engine" > "$proof/bootstrap-engine-elf.txt"
readelf -h -lW -- "$seed" > "$proof/inherited-elf.txt"
date -u +%FT%TZ > "$proof/started.txt"
sha256sum -- "$engine" "$seed_ir" "$compiler" "$seed" > "$proof/input-sha256.txt"

# All values are signed 64-bit words. Shift/mask handles their two's-complement
# transport exactly; no floating-point decimal or host-endian conversion.
put_words() {
    local value escaped
    for value do
        printf -v escaped '\\%03o\\%03o\\%03o\\%03o\\%03o\\%03o\\%03o\\%03o' \
            "$((value & 255))" "$(((value >> 8) & 255))" \
            "$(((value >> 16) & 255))" "$(((value >> 24) & 255))" \
            "$(((value >> 32) & 255))" "$(((value >> 40) & 255))" \
            "$(((value >> 48) & 255))" "$(((value >> 56) & 255))"
        printf '%b' "$escaped"
    done
}
load_words() {
    local file=$1 name=$2
    local -n destination=$name
    mapfile -t destination < <(od -An -v -td8 -w8 -- "$file")
}
slice_bytes() {
    dd if="$1" of="$4" bs=65536 iflag=skip_bytes,count_bytes \
        skip="$2" count="$3" status=none
    [[ $(stat -c %s -- "$4") -eq $3 ]] || fail 'short byte slice'
}

declare -a ir response_header response_body
load_words "$seed_ir" ir
registers=${ir[2]}
instructions=${ir[3]}
((ir[0] == 1297044038 && ir[1] == 3 && registers == 915 && instructions == 10114)) \
    || fail 'unexpected linked IR header'
((${#ir[@]} == 4 + registers + 4 * instructions)) || fail 'unexpected IR length'

mkfifo -- "$proof/public.fifo" "$proof/owner.fifo"
exec {public_fd}<>"$proof/public.fifo"
exec {owner_fd}<>"$proof/owner.fifo"
: > "$proof/responses.i64"
: > "$proof/requests.i64"
: > "$proof/frames.tsv"
: > "$proof/batches.tsv"
engine_pid=
cleanup() {
    local result=$?
    trap - EXIT
    if [[ -n $engine_pid ]] && kill -0 "$engine_pid" 2>/dev/null; then
        kill "$engine_pid" 2>/dev/null || true
        wait "$engine_pid" 2>/dev/null || true
    fi
    exit "$result"
}
trap cleanup EXIT
(
    exec 0<"$proof/public.fifo" 3<"$proof/owner.fifo"
    exec {public_fd}>&- {owner_fd}>&-
    exec "$engine"
) > "$proof/responses.i64" 2> "$proof/engine.stderr" &
engine_pid=$!
printf '%s\n' "$engine_pid" > "$proof/bootstrap-engine.pid"
request_id=0
generation=0
response_offset=0

await_bytes() {
    local required=$1 deadline=$((SECONDS + 30)) available
    while true; do
        available=$(stat -c %s -- "$proof/responses.i64")
        ((available >= required)) && return 0
        kill -0 "$engine_pid" 2>/dev/null || fail 'MORF bootstrap engine exited'
        ((SECONDS < deadline)) || fail 'MORF response exceeded 30-second transport deadline'
        sleep 0.02
    done
}
exchange() {
    local operation=$1 channel=$2 body_file=$3 bytes count frame header body total frame_name
    bytes=$(stat -c %s -- "$body_file")
    ((bytes % 8 == 0)) || fail 'unaligned request body'
    count=$((bytes / 8))
    ((count <= 16384)) || fail 'request exceeds MORF controller limit'
    request_id=$((request_id + 1))
    printf -v frame_name '%04d' "$request_id"
    frame="$proof/frames/$frame_name.request.i64"
    header="$proof/frames/$frame_name.response-header.i64"
    body="$proof/frames/$frame_name.response-body.i64"
    put_words 1297044103 1 "$operation" "$request_id" "$count" "$generation" > "$frame"
    cat -- "$body_file" >> "$frame"
    cat -- "$frame" >> "$proof/requests.i64"
    if [[ $channel == owner ]]; then
        cat -- "$frame" >&"$owner_fd"
    else
        cat -- "$frame" >&"$public_fd"
    fi
    await_bytes "$((response_offset + 72))"
    slice_bytes "$proof/responses.i64" "$response_offset" 72 "$header"
    load_words "$header" response_header
    ((${#response_header[@]} == 9)) || fail 'response header length'
    ((response_header[0] == 1297044104 && response_header[1] == 1 &&
      response_header[2] == operation && response_header[3] == request_id &&
      response_header[8] >= 0 && response_header[8] <= 16389)) || fail 'response framing mismatch'
    total=$((72 + 8 * response_header[8]))
    await_bytes "$((response_offset + total))"
    slice_bytes "$proof/responses.i64" "$((response_offset + 72))" "$((total - 72))" "$body"
    load_words "$body" response_body
    printf '%d\t%d\t%s\t%d\t%d\t%d\t%d\t%d\n' \
        "$request_id" "$operation" "$channel" "${response_header[4]}" \
        "${response_header[5]}" "${response_header[6]}" "$response_offset" "$total" >> "$proof/frames.tsv"
    response_offset=$((response_offset + total))
    ((response_header[4] == 0)) || fail "MORF operation $operation failed with status ${response_header[4]}"
    generation=${response_header[5]}
}

: > "$proof/empty.i64"
exchange 0 public "$proof/empty.i64"
cat -- "/proc/$engine_pid/maps" > "$proof/bootstrap-maps.txt"
cat -- "/proc/$engine_pid/stat" > "$proof/bootstrap-stat.txt"
readlink -- "/proc/$engine_pid/exe" > "$proof/bootstrap-executable.txt"
exchange 10 owner "$compiler"
candidate_id=${response_body[0]}
put_words "$candidate_id" > "$proof/activate.i64"
exchange 12 owner "$proof/activate.i64"

# Carrier validation/packing is transport. Instruction selection, typing,
# code layout, machine bytes and relative offsets are exclusively MORF work.
carrier_request() {
    local pc=$1 count=$2 i word at
    local -a payload=(1297044110 1 0 "$registers" "$instructions" "$pc" "$count" 0 0 0)
    for ((i = 0; i < registers; i++)); do payload+=("${ir[4 + i]}"); done
    at=$((4 + registers + 4 * pc))
    for ((i = 0; i < 4 * count; i++)); do payload+=("${ir[at + i]}"); done
    put_words 1297044038 2 2 "$((${#payload[@]} + 1))" 0 0
    for word in "${payload[@]}"; do put_words 1 1 "$word" 0; done
    put_words 0 1 0 0
}
unpack_response() {
    local file=$1 expected=$2 i at count width value bytes=0 escaped byte zeros
    local -a payload
    ((${#response_body[@]} >= 13 && response_body[3] == 1297044038 &&
      response_body[4] == 2 && response_body[5] == 2 &&
      response_body[7] == 0 && response_body[8] == 0)) || fail 'bad output carrier'
    count=${response_body[6]}
    ((count > 5 && ${#response_body[@]} == 3 + 6 + 4 * count)) || fail 'bad output carrier length'
    for ((i = 0; i < count - 1; i++)); do
        at=$((9 + 4 * i))
        ((response_body[at] == 1 && response_body[at + 1] == 1 && response_body[at + 3] == 0)) \
            || fail 'bad payload carrier instruction'
        payload+=("${response_body[at + 2]}")
    done
    at=$((9 + 4 * (count - 1)))
    ((response_body[at] == 0 && response_body[at + 1] == 1 &&
      response_body[at + 2] == 0 && response_body[at + 3] == 0)) || fail 'bad carrier halt'
    ((payload[0] == 1297044111 && payload[1] == 1 && payload[2] == 0 &&
      payload[3] == expected && payload[4] >= 0 && ${#payload[@]} == 5 + 2 * payload[4])) \
        || fail 'MORF native compiler rejected envelope or returned inconsistent output'
    : > "$file"
    for ((i = 0; i < payload[4]; i++)); do
        width=${payload[5 + 2 * i]}
        value=${payload[6 + 2 * i]}
        if ((width < 0)); then
            ((value == 0 && -width <= expected - bytes)) || fail 'bad zero run'
            printf -v zeros '%*s' "$((-width))" ''
            zeros=${zeros// /\\000}
            printf '%b' "$zeros" >> "$file"
            bytes=$((bytes - width))
        else
            ((width >= 1 && width <= 7 && value >= 0 &&
              value < (1 << (8 * width)) && width <= expected - bytes)) || fail 'bad packed fragment'
            escaped=
            for ((at = 0; at < width; at++)); do
                printf -v byte '\\%03o' "$(((value >> (8 * at)) & 255))"
                escaped+=$byte
            done
            printf '%b' "$escaped" >> "$file"
            bytes=$((bytes + width))
        fi
    done
    ((bytes == expected)) || fail 'wrong unpacked byte count'
    [[ $(stat -c %s -- "$file") -eq $expected ]] || fail 'short unpacked file'
}
compile_window() {
    local pc=$1 count=$2 name
    printf -v name '%05d' "$pc"
    carrier_request "$pc" "$count" > "$proof/windows/$name.input.i64"
    exchange 1 public "$proof/windows/$name.input.i64"
    window="$proof/windows/$name.bin"
    unpack_response "$window" "$((count * 512))"
}

# Check the immediately preceding retained batch before extending its image.
compile_window "$((first_pc - 64))" 64
slice_bytes "$seed" "$((4352 + 512 * (first_pc - 64)))" 32768 "$proof/predecessor.bin"
cmp -- "$proof/predecessor.bin" "$window" || fail 'retained predecessor differs from current MORF emission'
printf 'Retained predecessor PC %d..%d matches MORF emission.\n' "$((first_pc - 64))" "$((first_pc - 1))"
batches=0
for ((pc = first_pc; pc < instructions; pc += count)); do
    count=$((instructions - pc))
    ((count <= 64)) || count=64
    compile_window "$pc" "$count"
    dd if="$window" of="$seed" bs=65536 oflag=seek_bytes \
        seek="$((4352 + 512 * pc))" conv=notrunc status=none
    printf '%d\t%d\t%d\t%s\n' "$pc" "$count" "${response_body[2]}" "$(digest "$window")" >> "$proof/batches.tsv"
    batches=$((batches + 1))
    printf 'Compiled MORF PC %d..%d / %d (%d new batches).\n' "$pc" "$((pc + count - 1))" "$instructions" "$batches"
done
exchange 15 owner "$proof/empty.i64"
wait "$engine_pid"
engine_pid=

# Read ELF metadata before any execution of the completed image.
readelf -h -lW -- "$seed" > "$proof/completed-elf.txt"
if rg -q 'INTERP|DYNAMIC|RWE' "$proof/completed-elf.txt"; then fail 'unexpected dynamic or RWX ELF segment'; fi
[[ $(stat -c %s -- "$seed") -eq 5709840 ]] || fail 'completed ELF size mismatch'
chmod 0755 -- "$seed"
printf 'status\nexit\n' | timeout 10s "$seed" > "$proof/startup.stdout" 2> "$proof/startup.stderr"
rg -q '^READY 0 [0-9]+$' "$proof/startup.stdout" || fail 'missing startup READY'
rg -q '^STATUS [0-9]+ 0 0 0$' "$proof/startup.stdout" || fail 'unexpected initial state'
rg -q '^BYE 0 0$' "$proof/startup.stdout" || fail 'missing orderly shutdown'
sha256sum -- "$seed" "$seed_ir" "$compiler" > "$proof/output-sha256.txt"
date -u +%FT%TZ > "$proof/finished.txt"
cat > "$proof/manifest.json" <<EOF
{
  "schema": "morf.only-bootstrap-resumption.v1",
  "compiler_language": "MORF",
  "transport": "Bash signed-i64 framing and emitted-byte copying only",
  "rust_python_node_executed": false,
  "retained_seed_ir_sha256": "$expected_seed_ir",
  "compiler_ir_sha256": "$expected_compiler",
  "trusted_engine_sha256": "$expected_engine",
  "inherited_partial_elf_sha256": "$expected_partial",
  "completed_elf_sha256": "$(digest "$seed")",
  "registers": $registers,
  "instructions": $instructions,
  "first_resumed_pc": $first_pc,
  "new_batches": $batches,
  "retained_predecessor_batch_reproduced": true,
  "entire_inherited_prefix_recompiled": false,
  "elf_segments_checked_before_execution": true,
  "startup_status_exit_passed": true,
  "evolution_invoked": false,
  "canonical_source_regeneration_pending": true,
  "raw_requests": "requests.i64",
  "raw_responses": "responses.i64"
}
EOF
printf 'Completed %s; proof: %s\n' "$seed" "$proof"
