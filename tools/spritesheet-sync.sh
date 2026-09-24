#!/bin/sh
# Iteratively re-dump beta-differing sprite sheets of an asm file.
#
#   tools/spritesheet-sync.sh [asm/dataA.s]
#
# Each round: fix the first sheet that differs from baserom/debug.gba, rebuild
# the debug ROM, and repeat.  Stops when everything matches, when a beta parse
# looks insane, or when a fix makes an *earlier* sheet regress.
set -e
cd "$(dirname "$0")/.."
ASM=${1:-asm/dataA.s}
prev=-1
round=0
while :; do
    round=$((round + 1))
    out=$(python3 tools/spritesheet-sync.py fix "$ASM") && rc=0 || rc=$?
    echo "$out"
    [ "$rc" = 0 ] && { echo "DONE after $((round - 1)) fixes"; exit 0; }
    [ "$rc" != 1 ] && { echo "STOP: see message above"; exit 2; }
    idx=$(echo "$out" | sed -n 's/^index \([0-9]*\) of.*/\1/p')
    if [ "$idx" -le "$prev" ]; then
        echo "STOP: regression -- sheet index $idx differs again (previous fix was $prev)"
        exit 3
    fi
    prev=$idx
    cmake --build --preset debug >/dev/null 2>&1 || {
        echo "STOP: debug build failed"; exit 4; }
done
