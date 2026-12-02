#!/usr/bin/env bash
set -euo pipefail
morf_semantic_root=$(realpath "$(dirname "$0")/../../..")
cd -- "$morf_semantic_root"
morf_semantic_dir=verification/native-priority-v1/semantic
for morf_semantic_mode in none speed; do
    for morf_semantic_name in arithmetic divide remainder loop syscall; do
        bin/morf-native compile \
            "$morf_semantic_dir/fixtures/$morf_semantic_name.morf.txt" \
            "$morf_semantic_dir/build/$morf_semantic_mode/$morf_semantic_name" \
            "$morf_semantic_mode"
    done
done
