#!/usr/bin/env bash
# Fast regression gate for the supported Linux x86-64 Native profile.
set -euo pipefail
export LC_ALL=C

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
[[ $# == 0 ]] || fail 'usage: scripts/check-native.sh'
[[ $(uname -s) == Linux && $(uname -m) == x86_64 ]] || fail 'Linux x86-64 required'
for tool in git python3 cc sha256sum timeout; do
    command -v "$tool" >/dev/null || fail "missing tool: $tool"
done
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
tmp_parent=$(realpath -e -- "${TMPDIR:-/tmp}")
case "$root:$tmp_parent" in
    *[!a-zA-Z0-9_./:-]*) fail 'checkout and TMPDIR must use ASCII letters, digits, _, ., / and -' ;;
esac
# The colon above is a separator, not a permitted engine path character.
[[ $root != *:* && $tmp_parent != *:* ]] || fail 'colon is not allowed in MORF paths'
[[ $tmp_parent != "$root" && $tmp_parent != "$root/"* ]] || fail 'TMPDIR must be outside the checkout'
cd -- "$root"
printf 'Native check: %s\n' "$(git rev-parse --verify HEAD)"
sha256sum --strict --check scripts/native-inputs.sha256 || fail 'Native input checksum verification failed'

work=$(mktemp -d -- "$tmp_parent/morf-native.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
python3 -m venv --without-pip "$work/venv"
python=$work/venv/bin/python
vm_source=examples/vm-distance.morf.txt
vm_cases=examples/vm-distance.tsv
vm_test() { "$python" -B bin/morf-vm-test "$@"; }
vm_test "$vm_source" "$vm_cases" > "$work/vm-pass.log"
grep -Fxq 'PASS VM: 4 cases (no ELF)' "$work/vm-pass.log" || fail 'VM reference cases'
"$python" -I -c 'from pathlib import Path; import sys; s = Path(sys.argv[1]).read_text(); assert s.count("7: sub r5 r6 r5") == 1; Path(sys.argv[2]).write_text(s.replace("7: sub r5 r6 r5", "7: sub r5 r5 r6"))' \
    "$vm_source" "$work/vm-wrong.morf.txt"
if vm_test "$work/vm-wrong.morf.txt" "$vm_cases" > "$work/vm-red.log" 2>&1 ||
    ! grep -Fxq 'FAIL VM: case 2 (x=2, y=7): expected 5, got -5' "$work/vm-red.log"; then
    fail 'VM should detect wrong result with case diagnostics'
fi
printf '9223372036854775808\t0\t0\n' > "$work/vm-bad.tsv"
if vm_test "$vm_source" "$work/vm-bad.tsv" > "$work/vm-bad.log" 2>&1 ||
    ! grep -Fxq 'FAIL VM: case 1: signed i64 out of range' "$work/vm-bad.log"; then
    fail 'VM should reject out-of-range input'
fi
printf '%s\n' NOT_A_MORF_PROGRAM > "$work/vm-invalid.morf.txt"
if vm_test "$work/vm-invalid.morf.txt" "$vm_cases" > "$work/vm-invalid.log" 2>&1 ||
    ! grep -Fxq 'FAIL VM: parse: ERR -8 0' "$work/vm-invalid.log"; then
    fail 'VM should reject invalid source'
fi
printf 'PASS VM feedback: 4 cases, wrong result, invalid source, invalid input\n'

semantic=verification/native-priority-v1/semantic
profile=verification/native-priority-v1/profile
compile() {
    timeout -k 5s 90s ./bin/morf-native compile "$@"
}

for mode in default speed none; do
    args=(examples/native-return23.morf.txt "$work/return23-$mode")
    [[ $mode == default ]] || args+=("$mode")
    compile "${args[@]}"
    rc=0
    timeout -k 1s 5s "$work/return23-$mode/program.elf" </dev/null \
        >"$work/$mode.stdout" 2>"$work/$mode.stderr" || rc=$?
    [[ $rc == 23 && ! -s $work/$mode.stdout && ! -s $work/$mode.stderr ]] \
        || fail "return23 ($mode): expected exit 23 and empty output; got exit $rc"
done
cmp "$work/return23-default/program.elf" "$work/return23-speed/program.elf"
diff -q "$work/return23-default/compiler-modules.sha256" "$work/return23-speed/compiler-modules.sha256"
printf 'PASS return23: default/speed/none exited 23\n'

printf '%s\n' NOT_A_MORF_PROGRAM > "$work/invalid.morf.txt"
for mode in none speed; do
    rc=0
    compile "$work/invalid.morf.txt" "$work/invalid-$mode" "$mode" \
        >"$work/invalid-$mode.stdout" 2>"$work/invalid-$mode.stderr" || rc=$?
    if [[ $rc != 1 || -e $work/invalid-$mode/program.elf || -L $work/invalid-$mode/program.elf ]] \
        || ! grep -Fq 'MORF compiler rejected stage: runb ' "$work/invalid-$mode.stderr" \
        || ! grep -Fq '/parser.ir.i64 ' "$work/invalid-$mode.stderr" \
        || ! grep -Fxq 'ERR -8 0' "$work/invalid-$mode.stderr"; then
        cat "$work/invalid-$mode.stderr" >&2
        fail "invalid source ($mode): expected parser rejection without an ELF; got exit $rc"
    fi
done
printf 'PASS invalid MORF source: 2 parser rejections\n'

cc -std=c11 -O2 -Wall -Wextra -o "$work/observe_elf" "$semantic/observe_elf.c"
for mode in none speed; do
    for fixture in arithmetic divide remainder loop syscall; do
        compile "$semantic/fixtures/$fixture.morf.txt" "$work/$mode/$fixture" "$mode"
    done
done
timeout -k 5s 90s "$python" -B "$semantic/verify.py" \
    --observer "$work/observe_elf" --none-dir "$work/none" --speed-dir "$work/speed" \
    --output "$work/semantic.json"

compile bench/morf-only-comparison/workloads/scalar_native.morf.txt "$work/scalar" speed
timeout -k 5s 90s "$python" -B "$profile/verify_guards.py" \
    --build-dir "$work/scalar" "$work/guards"
"$python" -I - "$work/semantic.json" "$work/guards/result.json" <<'PY'
import json
from pathlib import Path
import sys

semantic, guards = (json.loads(Path(p).read_text()) for p in sys.argv[1:])
rows = semantic['observations']
cases = guards['tests']
if (semantic['passed'] is not True or semantic['failures'] or len(rows) != 449
        or len({(r['fixture'], *r['input'], r['fuel']) for r in rows}) != 449
        or semantic['native_invocations'] != 898):
    sys.exit('FAIL: incomplete semantic coverage')
if (guards['all_rejected'] is not True or len(cases) != 20
        or len({r['case'] for r in cases}) != 20
        or any(r['rejected'] is not True or r['output_created'] is not False for r in cases)):
    sys.exit('FAIL: incomplete protocol rejection coverage')
print('PASS Native: 3 CLI runs, 449 semantic pairs, 22 rejections')
PY
