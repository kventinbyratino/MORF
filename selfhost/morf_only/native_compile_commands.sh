#!/usr/bin/env bash
# Focused native-compiler proof, called from the existing MORF engine session.
#
# Source this file, provide morf_command_ok COMMAND (which waits for one OK
# response and leaves it in MORF_REPLY), then call:
#   morf_prove_native NEW_OUTPUT_DIRECTORY VERIFIED_MODULE_DIRECTORY
#
# Shell only supplies fixture text, file sizes and the public section envelope.
# MORF performs parsing, analysis, native lowering, byte emission, ELF packaging
# and binary-file writing. This file never starts an engine or runs evolution.

# General native compilation through the same existing engine session.
#
# morf_compile_native SOURCE NEW_OUTPUT_DIRECTORY MODULE_DIRECTORY [speed|none]
# This is transport only: the optional speed plan is calculated and validated
# by MORF, including all instruction/fault/fuel decisions.
morf_compile_native() {
    local morf_source=$1 morf_output=$2 morf_modules=$3 morf_mode=${4:-speed}
    local morf_name morf_path morf_log morf_started morf_finished morf_lower_operation
    local morf_actual_bytes morf_report_tag morf_report_steps morf_report_bytes
    local -a morf_required=(parser optimizer analysis native_lowering native_emitter engine_elf native_inputs)
    declare -F morf_command_ok >/dev/null || {
        printf '%s\n' 'morf_compile_native requires an existing engine session' >&2
        return 1
    }
    case "$morf_mode" in
        speed) morf_required+=(native_optimizer) ;;
        none) ;;
        *) printf 'unsupported native mode: %s\n' "$morf_mode" >&2; return 1 ;;
    esac
    for morf_path in "$morf_source" "$morf_output" "$morf_modules"; do
        case "$morf_path" in
            ''|*[!a-zA-Z0-9_./-]*)
                printf '%s\n' 'native paths must use ASCII letters, digits, _, ., / and -' >&2
                return 1 ;;
        esac
    done
    [[ -f $morf_source && ! -L $morf_source ]] || {
        printf 'source must be a regular non-symlink file: %s\n' "$morf_source" >&2
        return 1
    }
    [[ ! -e $morf_output && ! -L $morf_output ]] || {
        printf 'output directory must be new: %s\n' "$morf_output" >&2
        return 1
    }
    for morf_name in "${morf_required[@]}"; do
        morf_path=$morf_modules/$morf_name.ir.i64
        [[ -f $morf_path && ! -L $morf_path ]] || {
            printf 'missing native compiler module: %s\n' "$morf_path" >&2
            return 1
        }
    done
    mkdir -p -- "$morf_output" || return 1
    cp -- "$morf_source" "$morf_output/source.morf.txt" || return 1
    morf_started=$(date +%s%N) || return 1
    morf_log=$morf_output/stages.tsv
    printf 'stage\tengine_reply\n' > "$morf_log" || return 1

    _morf_native_command parser \
        "runb $morf_modules/parser.ir.i64 $morf_output/source.morf.txt $morf_output/program.ir.i64" "$morf_log" || return 1
    _morf_native_command analysis \
        "run $morf_modules/analysis.ir.i64 $morf_output/program.ir.i64 $morf_output/analysis.i64" "$morf_log" || return 1

    if [[ $morf_mode == speed ]]; then
        _morf_native_envelope "$morf_output/plan.sections.i64" 5 \
            "$morf_output/program.ir.i64" "$morf_output/analysis.i64" || return 1
        _morf_native_command plan_envelope \
            "run $morf_modules/native_inputs.ir.i64 $morf_output/plan.sections.i64 $morf_output/plan.input.i64" "$morf_log" || return 1
        _morf_native_command native_optimizer \
            "run $morf_modules/native_optimizer.ir.i64 $morf_output/plan.input.i64 $morf_output/native-plan.i64" "$morf_log" || return 1
        _morf_native_envelope "$morf_output/lowering.sections.i64" 6 \
            "$morf_output/program.ir.i64" "$morf_output/analysis.i64" "$morf_output/native-plan.i64" || return 1
    else
        _morf_native_envelope "$morf_output/lowering.sections.i64" 0 \
            "$morf_output/program.ir.i64" "$morf_output/analysis.i64" || return 1
    fi
    _morf_native_command lowering_envelope \
        "run $morf_modules/native_inputs.ir.i64 $morf_output/lowering.sections.i64 $morf_output/lowering.input.i64" "$morf_log" || return 1
    _morf_native_command native_lowering \
        "run $morf_modules/native_lowering.ir.i64 $morf_output/lowering.input.i64 $morf_output/lowering.i64" "$morf_log" || return 1
    _morf_native_envelope "$morf_output/emitter.sections.i64" 1 "$morf_output/lowering.i64" || return 1
    _morf_native_command emitter_envelope \
        "run $morf_modules/native_inputs.ir.i64 $morf_output/emitter.sections.i64 $morf_output/emitter.input.i64" "$morf_log" || return 1
    _morf_native_command native_emitter \
        "run $morf_modules/native_emitter.ir.i64 $morf_output/emitter.input.i64 $morf_output/emitted.i64" "$morf_log" || return 1
    _morf_native_envelope "$morf_output/elf.sections.i64" 2 \
        "$morf_output/program.ir.i64" "$morf_modules/optimizer.ir.i64" \
        "$morf_output/lowering.i64" "$morf_output/emitted.i64" || return 1
    _morf_native_command elf_envelope \
        "run $morf_modules/native_inputs.ir.i64 $morf_output/elf.sections.i64 $morf_output/elf.input.i64" "$morf_log" || return 1
    _morf_native_command elf_packager_and_writer \
        "runp $morf_modules/engine_elf.ir.i64 $morf_output/elf.input.i64 $morf_output/program.elf" "$morf_log" || return 1

    MORF_NATIVE_EXECUTABLE=$morf_output/program.elf
    [[ -f $MORF_NATIVE_EXECUTABLE && ! -L $MORF_NATIVE_EXECUTABLE && -x $MORF_NATIVE_EXECUTABLE ]] || return 1
    read -r morf_report_tag morf_report_steps morf_report_bytes <<< "$MORF_REPLY"
    morf_actual_bytes=$(wc -c < "$MORF_NATIVE_EXECUTABLE") || return 1
    [[ $morf_report_tag == OK && $morf_report_bytes == "$morf_actual_bytes" ]] || return 1
    morf_finished=$(date +%s%N) || return 1
    printf '{"schema":"morf.native_compile.v1","mode":"%s","executable_bytes":%s,"pipeline_wall_ns":%s}\n' \
        "$morf_mode" "$morf_actual_bytes" "$((morf_finished - morf_started))" > "$morf_output/result.json" || return 1
    sha256sum "$morf_output/source.morf.txt" "$morf_output/program.ir.i64" "$MORF_NATIVE_EXECUTABLE" \
        > "$morf_output/artifacts.sha256" || return 1
    for morf_name in "${morf_required[@]}"; do
        sha256sum "$morf_modules/$morf_name.ir.i64" || return 1
    done > "$morf_output/compiler-modules.sha256" || return 1
    printf 'COMPILED %s %s %s\n' "$morf_mode" "$morf_actual_bytes" "$MORF_NATIVE_EXECUTABLE"
}

_morf_native_write_word() {
    local morf_word=$1 morf_octet morf_octal morf_byte_index
    [[ $morf_word =~ ^[0-9]+$ ]] || return 1
    for ((morf_byte_index = 0; morf_byte_index < 8; morf_byte_index++)); do
        morf_octet=$((morf_word & 255))
        printf -v morf_octal '%03o' "$morf_octet"
        printf '%b' "\\0$morf_octal" || return 1
        morf_word=$((morf_word >> 8))
    done
}

_morf_native_envelope() (
    # native_inputs ABI: [magic, 1, mode, n0, n1, n2, n3] + four sections.
    # Only lengths are interpreted here; every payload byte is copied verbatim.
    local morf_destination=$1 morf_mode=$2
    shift 2
    local -a morf_sections=("$@") morf_lengths=(0 0 0 0)
    local morf_section_index morf_size morf_file morf_value
    (( ${#morf_sections[@]} <= 4 )) || return 1
    for morf_section_index in "${!morf_sections[@]}"; do
        morf_file=${morf_sections[$morf_section_index]}
        [[ -f $morf_file && ! -L $morf_file ]] || return 1
        morf_size=$(wc -c < "$morf_file") || return 1
        (( morf_size % 8 == 0 )) || return 1
        morf_lengths[$morf_section_index]=$((morf_size / 8))
    done
    set -o noclobber
    {
        for morf_value in 1297044115 1 "$morf_mode" "${morf_lengths[@]}"; do
            _morf_native_write_word "$morf_value" || exit 1
        done
        for morf_file in "${morf_sections[@]}"; do
            cat -- "$morf_file" || exit 1
        done
    } > "$morf_destination"
)

_morf_native_command() {
    local morf_stage=$1 morf_command=$2 morf_stage_log=$3
    morf_command_ok "$morf_command" || return 1
    printf '%s\t%s\n' "$morf_stage" "$MORF_REPLY" >> "$morf_stage_log"
}

morf_prove_native() {
    local morf_output=$1 morf_modules=$2 morf_name morf_path
    local morf_log morf_native_status=0 morf_report_tag morf_report_steps
    local morf_report_bytes morf_actual_bytes
    declare -F morf_command_ok >/dev/null || {
        printf '%s\n' 'morf_prove_native requires the existing-session morf_command_ok callback' >&2
        return 1
    }
    # Engine paths are ASCII tokens. Reject ambiguous paths before file writes.
    for morf_path in "$morf_output" "$morf_modules"; do
        case "$morf_path" in
            ''|*[!a-zA-Z0-9_./-]*)
                printf '%s\n' 'native proof paths must contain only ASCII letters, digits, _, ., / and -' >&2
                return 1 ;;
        esac
    done
    [[ ! -e $morf_output && ! -L $morf_output ]] || {
        printf 'native proof output already exists: %s\n' "$morf_output" >&2
        return 1
    }
    for morf_name in parser optimizer analysis native_lowering native_emitter engine_elf native_inputs; do
        morf_path=$morf_modules/$morf_name.ir.i64
        [[ -f $morf_path && ! -L $morf_path ]] || {
            printf 'missing verified MORF module: %s\n' "$morf_path" >&2
            return 1
        }
    done
    mkdir -p -- "$morf_output" || return 1
    morf_log=$morf_output/stages.tsv
    printf 'stage\tengine_reply\n' > "$morf_log" || return 1
    cat > "$morf_output/return23.morf.txt" <<'MORF'
morf 3
reg r0 i64[]
reg r1 i64
reg r2 i64
0: const.i64 r1 23
1: halt r1
MORF

    _morf_native_command parser \
        "runb $morf_modules/parser.ir.i64 $morf_output/return23.morf.txt $morf_output/return23.ir.i64" "$morf_log" || return 1
    _morf_native_command analysis \
        "run $morf_modules/analysis.ir.i64 $morf_output/return23.ir.i64 $morf_output/analysis.i64" "$morf_log" || return 1

    _morf_native_envelope "$morf_output/lowering.sections.i64" 0 \
        "$morf_output/return23.ir.i64" "$morf_output/analysis.i64" || return 1
    _morf_native_command lowering_envelope \
        "run $morf_modules/native_inputs.ir.i64 $morf_output/lowering.sections.i64 $morf_output/lowering.input.i64" "$morf_log" || return 1
    _morf_native_command native_lowering \
        "run $morf_modules/native_lowering.ir.i64 $morf_output/lowering.input.i64 $morf_output/lowering.i64" "$morf_log" || return 1

    _morf_native_envelope "$morf_output/emitter.sections.i64" 1 \
        "$morf_output/lowering.i64" || return 1
    _morf_native_command emitter_envelope \
        "run $morf_modules/native_inputs.ir.i64 $morf_output/emitter.sections.i64 $morf_output/emitter.input.i64" "$morf_log" || return 1
    _morf_native_command native_emitter \
        "run $morf_modules/native_emitter.ir.i64 $morf_output/emitter.input.i64 $morf_output/emitted.i64" "$morf_log" || return 1

    # The canonical ordinary optimizer supplies valid boot data. The sample's
    # native body returns directly and does not execute or mutate that data.
    _morf_native_envelope "$morf_output/elf.sections.i64" 2 \
        "$morf_output/return23.ir.i64" "$morf_modules/optimizer.ir.i64" \
        "$morf_output/lowering.i64" "$morf_output/emitted.i64" || return 1
    _morf_native_command elf_envelope \
        "run $morf_modules/native_inputs.ir.i64 $morf_output/elf.sections.i64 $morf_output/elf.input.i64" "$morf_log" || return 1
    _morf_native_command elf_packager_and_writer \
        "runp $morf_modules/engine_elf.ir.i64 $morf_output/elf.input.i64 $morf_output/return23.elf" "$morf_log" || return 1

    MORF_NATIVE_EXECUTABLE=$morf_output/return23.elf
    [[ -f $MORF_NATIVE_EXECUTABLE && -x $MORF_NATIVE_EXECUTABLE && ! -L $MORF_NATIVE_EXECUTABLE ]] || return 1
    read -r morf_report_tag morf_report_steps morf_report_bytes <<< "$MORF_REPLY"
    morf_actual_bytes=$(wc -c < "$MORF_NATIVE_EXECUTABLE") || return 1
    [[ $morf_report_tag == OK && $morf_report_bytes == "$morf_actual_bytes" ]] || return 1

    # This is the newly compiled two-instruction sample, never a second engine.
    # The timeout bounds the proof if a broken compiler emits a nonterminating
    # executable. Exit 23 is an expected result, not a harness failure.
    timeout --signal=KILL 5s "$MORF_NATIVE_EXECUTABLE" </dev/null \
        > "$morf_output/return23.stdout" 2> "$morf_output/return23.stderr" || morf_native_status=$?
    MORF_NATIVE_EXIT_STATUS=$morf_native_status
    printf '%s\n' "$morf_native_status" > "$morf_output/exit-status.txt" || return 1
    [[ $morf_native_status == 23 ]] || {
        printf 'compiled MORF sample exited %s, expected 23\n' "$morf_native_status" >&2
        return 1
    }
    sha256sum "$MORF_NATIVE_EXECUTABLE" > "$morf_output/executable.sha256" || return 1
    printf 'PASS native_pipeline exit=23 bytes=%s\n' "$morf_actual_bytes"
}
