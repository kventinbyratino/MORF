#!/usr/bin/env bash
# Focused source -> native identity proof. The running MORF seed executes the
# canonical MORF bootstrap compiler. Shell only frames data, unpacks returned
# fragments and compares/copies the bytes that MORF generated.
set -euo pipefail
export LC_ALL=C

if (($# > 1)); then
    printf 'Usage: %s [NEW_PROOF_DIRECTORY]\n' "$0" >&2
    exit 2
fi
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
root=$(cd -- "$script_dir/../.." && pwd)
cd -- "$root"
source_proof=verification/morf-only/source
compiler=$source_proof/parsed/bootstrap_native.ir.i64
linked_ir=$source_proof/linked-kernel.ir.i64
seed=bin/morf-engine
proof=${1:-verification/morf-only/native-seed}

fail() { printf 'native-seed proof: %s\n' "$*" >&2; exit 1; }
digest() { local result; result=$(sha256sum -- "$1"); printf '%s' "${result%% *}"; }
[[ -f $source_proof/result.txt ]] || fail 'canonical source gate has not completed'
IFS= read -r source_result < "$source_proof/result.txt"
[[ $source_result == PASS ]] || fail 'canonical source gate did not pass'
[[ -x $seed && -f $compiler && -f $linked_ir ]] || fail 'missing verified MORF input'
cmp -- "$compiler" selfhost/morf_only/bootstrap_native.ir.i64 || fail 'compiler seed differs from canonical source'
cmp -- "$linked_ir" selfhost/morf_only/kernel.ir.i64 || fail 'linked kernel differs from canonical sources'
[[ ! -e $proof ]] || fail 'proof directory must be new'
mkdir -- "$proof"
mkdir -- "$proof/windows"
date -u +%FT%TZ > "$proof/started.txt"
sha256sum -- "$seed" "$compiler" "$linked_ir" "$source_proof/result.txt" > "$proof/input-sha256.txt"
seed_sha=$(digest "$seed")
compiler_sha=$(digest "$compiler")
linked_sha=$(digest "$linked_ir")
readelf -h -lW -- "$seed" > "$proof/seed-elf.txt"
if rg -q 'INTERP|DYNAMIC|RWE' "$proof/seed-elf.txt"; then fail 'unexpected dynamic or RWX ELF segment'; fi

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
declare -a ir output
load_words "$linked_ir" ir
registers=${ir[2]}
instructions=${ir[3]}
((ir[0] == 1297044038 && ir[1] == 3 && registers >= 3 && registers <= 4096 &&
  instructions >= 1 && instructions <= 16384 && ${#ir[@]} == 4 + registers + 4 * instructions)) \
    || fail 'invalid verified linked-kernel envelope'
data_offset=$(((4352 + 512 * instructions + 4095) / 4096 * 4096))
file_bytes=$((data_offset + 524304))
[[ $(stat -c %s -- "$seed") -eq $file_bytes ]] || fail 'unexpected ELF extent'
# Unwritten bytes must be zero in this documented ELF transport layout.
truncate -s "$file_bytes" -- "$proof/reproduced.elf"
: > "$proof/commands.txt"
: > "$proof/transcript.txt"
: > "$proof/windows.tsv"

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
coproc NATIVE_PROOF { exec "$seed" 2> "$proof/stderr.txt"; }
engine_pid=$NATIVE_PROOF_PID
exec {reader_fd}<&"${NATIVE_PROOF[0]}"
exec {writer_fd}>&"${NATIVE_PROOF[1]}"
read_reply() {
    IFS= read -r -t 30 reply <&"$reader_fd" || fail 'MORF reply missing or over 30 seconds'
    printf '%s\n' "$reply" >> "$proof/transcript.txt"
}
send_command() {
    printf '%s\n' "$1" >> "$proof/commands.txt"
    printf '%s\n' "$1" >&"$writer_fd"
    read_reply
}
read_reply
[[ $reply == "READY 0 $engine_pid" ]] || fail "unexpected startup: $reply"
send_command status
[[ $reply == "STATUS $engine_pid 0 0 0" ]] || fail 'unexpected initial engine state'
cat -- "/proc/$engine_pid/maps" > "$proof/process-maps-before.txt"
cat -- "/proc/$engine_pid/stat" > "$proof/process-stat-before.txt"
if [[ -f /proc/$engine_pid/task/$engine_pid/children ]]; then
    cat -- "/proc/$engine_pid/task/$engine_pid/children" > "$proof/process-children-before.txt"
else
    printf 'unavailable in this process namespace\n' > "$proof/process-children-before.txt"
fi
readlink -- "/proc/$engine_pid/exe" > "$proof/process-executable.txt"

carrier_request() {
    local mode=$1 pc=$2 count=$3 i at word
    local -a payload=(1297044110 1 "$mode" "$registers" "$instructions" "$pc" "$count" 0 0 0)
    for ((i = 0; i < registers; i++)); do payload+=("${ir[4 + i]}"); done
    if ((mode == 0)); then
        at=$((4 + registers + 4 * pc))
        for ((i = 0; i < 4 * count; i++)); do payload+=("${ir[at + i]}"); done
    fi
    put_words 1297044038 2 2 "$((${#payload[@]} + 1))" 0 0
    for word in "${payload[@]}"; do put_words 1 1 "$word" 0; done
    put_words 0 1 0 0
}
unpack_response() {
    local input=$1 file=$2 expected=$3 i at count width value bytes=0 escaped byte zeros
    local -a payload
    load_words "$input" output
    ((${#output[@]} >= 10 && output[0] == 1297044038 && output[1] == 2 &&
      output[2] == 2 && output[4] == 0 && output[5] == 0)) || fail 'bad output carrier'
    count=${output[3]}
    ((count > 5 && ${#output[@]} == 6 + 4 * count)) || fail 'bad output carrier length'
    for ((i = 0; i < count - 1; i++)); do
        at=$((6 + 4 * i))
        ((output[at] == 1 && output[at + 1] == 1 && output[at + 3] == 0)) || fail 'bad payload carrier instruction'
        payload+=("${output[at + 2]}")
    done
    at=$((6 + 4 * (count - 1)))
    ((output[at] == 0 && output[at + 1] == 1 && output[at + 2] == 0 && output[at + 3] == 0)) || fail 'bad carrier halt'
    ((payload[0] == 1297044111 && payload[1] == 1 && payload[2] == 0 && payload[3] == expected &&
      payload[4] >= 0 && ${#payload[@]} == 5 + 2 * payload[4])) || fail 'MORF rejected native emission or output extent'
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
            ((width >= 1 && width <= 7 && value >= 0 && value < (1 << (8 * width)) &&
              width <= expected - bytes)) || fail 'bad packed fragment'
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
windows=0
emitted_bytes=0
compile_compare_window() {
    local name=$1 mode=$2 pc=$3 count=$4 expected=$5 offset=$6 ok steps words trailing
    local input=$proof/windows/$name.input.i64
    local raw=$proof/windows/$name.output.i64
    local binary=$proof/windows/$name.bin
    carrier_request "$mode" "$pc" "$count" > "$input"
    send_command "run $compiler $input $raw"
    read -r ok steps words trailing <<< "$reply"
    [[ $ok == OK && $steps =~ ^[0-9]+$ && $words =~ ^[0-9]+$ && -z $trailing ]] || fail "MORF execution failed: $reply"
    [[ $(stat -c %s -- "$raw") -eq $((words * 8)) ]] || fail 'output file/report extent mismatch'
    unpack_response "$raw" "$binary" "$expected"
    dd if="$seed" of="$proof/windows/$name.reference.bin" bs=65536 \
        iflag=skip_bytes,count_bytes skip="$offset" count="$expected" status=none
    cmp -- "$binary" "$proof/windows/$name.reference.bin" || fail "native mismatch at $name"
    dd if="$binary" of="$proof/reproduced.elf" bs=65536 oflag=seek_bytes \
        seek="$offset" conv=notrunc status=none
    printf '%s\t%d\t%d\t%d\t%d\t%d\t%d\t%s\n' \
        "$name" "$mode" "$pc" "$count" "$steps" "$words" "$expected" "$(digest "$binary")" >> "$proof/windows.tsv"
    windows=$((windows + 1))
    emitted_bytes=$((emitted_bytes + expected))
}

compile_compare_window elf-header 2 0 0 4096 0
compile_compare_window native-prefix 1 0 0 256 4096
compile_compare_window context 3 0 1024 1024 "$data_offset"
compile_compare_window scalar-slots 3 524288 16 16 "$((data_offset + 524288))"
for ((pc = 0; pc < instructions; pc += count)); do
    count=$((instructions - pc))
    ((count <= 64)) || count=64
    printf -v label 'pc-%05d' "$pc"
    compile_compare_window "$label" 0 "$pc" "$count" "$((count * 512))" "$((4352 + 512 * pc))"
    if (((pc / 64) % 16 == 0 || pc + count == instructions)); then
        printf 'Native identity: PC %d..%d / %d matched.\n' "$pc" "$((pc + count - 1))" "$instructions"
    fi
done
cmp -- "$proof/reproduced.elf" "$seed" || fail 'full ELF differs, including padding or initialized data'
send_command status
[[ $reply == "STATUS $engine_pid 0 0 0" ]] || fail 'engine generation or autonomous cycle count changed'
cat -- "/proc/$engine_pid/maps" > "$proof/process-maps-after.txt"
cat -- "/proc/$engine_pid/stat" > "$proof/process-stat-after.txt"
if [[ -f /proc/$engine_pid/task/$engine_pid/children ]]; then
    cat -- "/proc/$engine_pid/task/$engine_pid/children" > "$proof/process-children-after.txt"
else
    printf 'unavailable in this process namespace\n' > "$proof/process-children-after.txt"
fi
send_command exit
[[ $reply == "BYE $windows 0" ]] || fail 'unexpected completion count'
proof_pid=$engine_pid
wait "$engine_pid"
engine_pid=
sha256sum -- "$seed" "$compiler" "$linked_ir" "$source_proof/result.txt" > "$proof/final-input-sha256.txt"
cmp -- "$proof/input-sha256.txt" "$proof/final-input-sha256.txt" || fail 'source or executable changed during proof'
sha256sum -- "$proof/reproduced.elf" > "$proof/reproduced-sha256.txt"
date -u +%FT%TZ > "$proof/finished.txt"
cat > "$proof/result.json" <<EOF
{
  "schema": "morf.native-seed-identity.v1",
  "passed": true,
  "compiler": "canonical MORF bootstrap_native",
  "runtime": "new MORF seed ELF",
  "transport_only": "Bash frames i64 words, decodes emitted fragments, copies bytes and compares files",
  "rust_python_node_executed": false,
  "seed_sha256": "$seed_sha",
  "canonical_compiler_ir_sha256": "$compiler_sha",
  "canonical_linked_kernel_ir_sha256": "$linked_sha",
  "register_count": $registers,
  "instruction_count": $instructions,
  "native_windows": $windows,
  "emitted_bytes": $emitted_bytes,
  "full_elf_bytes": $file_bytes,
  "full_elf_byte_identical": true,
  "all_inherited_code_reproduced": true,
  "headers_prefix_context_scalar_slots_reproduced": true,
  "padding_checked_by_full_file_comparison": true,
  "seed_unmodified": true,
  "process_pid": $proof_pid,
  "autonomous_cycles": 0,
  "evolution_invoked": false,
  "scope": "source-to-native identity only; no general project suite"
}
EOF
printf 'PASS: all %d native instructions and the complete %d-byte ELF reproduced in MORF.\n' "$instructions" "$file_bytes"
