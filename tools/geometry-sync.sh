#!/bin/sh
# Iteratively emit debug variants of the differing geometry objects.
#
#   tools/geometry-sync.sh
#
# Each round: convert the first level whose linked bytes differ from
# baserom/debug.gba, rebuild the debug ROM, and verify the object now matches.
# Stops when everything matches, when a beta parse fails, or when a conversion
# does not actually make the object match (which would mean the emitted source
# is not byte-faithful).
set -e
cd "$(dirname "$0")/.."
while :; do
    out=$(python3 tools/geometry-gen-debug.py fix) && rc=0 || rc=$?
    echo "$out"
    [ "$rc" = 0 ] && { echo "DONE: all geometry objects match"; exit 0; }
    [ "$rc" != 1 ] && { echo "STOP: see message above"; exit 2; }
    level=$(echo "$out" | awk '{print $1}')
    cmake --build --preset debug >/dev/null 2>&1 || {
        echo "STOP: debug build failed for $level"; exit 3; }
    if python3 tools/geometry-gen-debug.py status | grep -q "^DIFF $level "; then
        echo "STOP: $level still differs after conversion -- emitted source is not byte-faithful"
        exit 4
    fi
done
