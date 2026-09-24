#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Append absolutes for the debug link's *actual* undefined symbols.

Builds the debug ROM, collects every `undefined reference to` the linker
reports, and adds one line per symbol to undefined.txt.  The address is the
beta one if the asset's US bytes occur anywhere in baserom/debug.gba, otherwise
the US address with a marker comment.  Data symbols only -- no Thumb bit.

Nothing is invented: symbols the linker does not complain about are never
added, and symbols already present are skipped.

    tools/undefined-sync.py [asm/file.s ...]   # files whose entries to resolve
"""

import re
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from importlib.machinery import SourceFileLoader  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
gen = SourceFileLoader("gen", str(ROOT / "tools/bbasset-gen-debug.py")).load_module()

DEFAULT_SOURCES = ["asm/dataA.s", "asm/data6.s", "asm/dataB.s", "asm/dataC.s",
                   "asm/data7.s", "asm/data1.s"]


def undefined_symbols():
    r = subprocess.run(["cmake", "--build", "--preset", "debug"],
                       cwd=ROOT, capture_output=True, text=True)
    return sorted(set(re.findall(r"undefined reference to `([^']+)'",
                                 r.stdout + r.stderr)))


def main(sources):
    syms = undefined_symbols()
    if not syms:
        print("debug links: no undefined symbols")
        return 0
    beta = (ROOT / "baserom/debug.gba").read_bytes()
    entries = {}
    for f in sources:
        p = ROOT / f
        if p.exists():
            for e in gen.us_entries(gen.unwrap(p.read_text())):
                entries.setdefault(e["sym"], e)
    text = (ROOT / "undefined.txt").read_text()
    have = set(re.findall(r"^(\S+)\s+= 0x", text, re.M))

    added, unknown = [], []
    for s in syms:
        if s in have:
            continue
        e = entries.get(s)
        if e is None:
            unknown.append(s)
            continue
        i = beta.find(e["blob"])
        added.append((s, 0x8000000 + i, "beta address") if i >= 0
                     else (s, int(s.split("_")[-1], 16),
                           "US address, absent from beta"))
    if unknown:
        print("STOP: not a data entry in %s: %s" % (sources, unknown))
        return 2
    out = text.rstrip("\n") + "\n"
    for s, a, why in sorted(added, key=lambda x: x[1]):
        out += "%-22s = 0x0%07X; /* %s */\n" % (s, a, why)
    (ROOT / "undefined.txt").write_text(out)
    print("added %d absolutes (%d beta, %d US-address)"
          % (len(added), sum(1 for x in added if x[2] == "beta address"),
             sum(1 for x in added if x[2] != "beta address")))
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:] or DEFAULT_SOURCES))
