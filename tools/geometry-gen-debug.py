#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Emit debug-ROM variants of the per-level geometry objects.

For every data/<level>/geometry.s whose linked bytes differ from
baserom/debug.gba, this parses the beta blob at that object's *linked* address
with tools/geometry.py and writes data/debug/<level>/geometry.s containing the
same macro vocabulary the US files use (`global`, `geometry_header`,
`geometry_point`, `geometry_line` plus the raw directives for spline records).
The original file gets a four-line conditional:

    .if DEBUG
        .include "data/debug/<level>/geometry.s"
    .else
    ... original body, untouched ...
    .endif

so the DEBUG=0 output of every touched file is provably unchanged.

Because the objects are laid out consecutively, a level whose beta size differs
shifts every later one; the driver therefore works front to back, rebuilding
between levels, exactly like the dataA walk.  Each emitted file is byte-verified
against the beta after the rebuild.

    tools/geometry-gen-debug.py status
    tools/geometry-gen-debug.py fix          # one level, the first that differs
    tools/geometry-gen-debug.py fix --all    # loop (caller rebuilds between)
"""

import re
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from geometry import (  # noqa: E402
    Geometry, GeometryError, LINE_SIZE, ROM_BASE, geometry_sections)

ROOT = Path(__file__).resolve().parent.parent
BETA = ROOT / "baserom/debug.gba"
BUILD_ROM = ROOT / "build/debug/rom.gba"
BUILD_MAP = ROOT / "build/debug/rom.map"


def byte_list(data, per=12):
    return "\n".join(
        "    .byte " + ", ".join("0x%02X" % b for b in data[i:i + per])
        for i in range(0, len(data), per))


def render(g, symbol):
    """The beta blob as geometry macro source."""
    out = ["global %s" % symbol,
           "    geometry_header %d, %d, %d" % (g.n_points, g.n_splines, g.n_lines),
           "", "points:"]
    for x, y, z, pad in g.points():
        if pad:
            raise GeometryError("point pad word is %#x, not zero" % pad)
        out.append("    geometry_point %d, %d, %d" % (x, y, z))
    out += ["", "splines:"]
    blob = g.blob
    for off, size in g.splines():
        base = g.offset + off
        n, sz = struct.unpack_from("<II", blob, base)
        out.append("    .4byte %d" % n)
        out.append("    .4byte %d" % sz)
        out.append("    .byte " + ", ".join("0x%02X" % b for b in blob[base + 8:base + 0x0C]))
        out.append("    .2byte 0x%04X" % struct.unpack_from("<H", blob, base + 0x0C)[0])
        out.append(byte_list(blob[base + 0x0E:base + 0x20], 18))
        idx = struct.unpack_from("<%dI" % n, blob, base + 0x20)
        out.append("    .4byte " + ", ".join(str(v) for v in idx))
        seg = base + 0x20 + 4 * n
        for k in range(max(n - 1, 0)):
            p = seg + k * 0x10
            out.append("    .byte %d" % blob[p])
            out.append("    .byte " + ", ".join("0x%02X" % b for b in blob[p + 1:p + 8]))
            out.append("    .2byte 0x%04X" % struct.unpack_from("<H", blob, p + 8)[0])
            out.append("    .2byte 0x%04X" % struct.unpack_from("<H", blob, p + 10)[0])
            out.append("    .4byte 0x%08X" % struct.unpack_from("<I", blob, p + 12)[0])
        out.append("")
    if g.n_splines == 0:
        out.append("")
    out.append("lines:")
    for (a, b), rest in g.lines():
        out.append("    geometry_line %d, %d" % (a, b))
        out.append("    .byte " + ", ".join("0x%02X" % v for v in rest))
    return "\n".join(out).rstrip("\n") + "\n"


IF_RE = re.compile(r'^\.if DEBUG\n\s*\.include "data/debug/[^"]+"\n\.else\n(.*?)^\.endif\n',
                   re.M | re.S)


def unwrap(text):
    prev = None
    while prev != text:
        prev = text
        text = IF_RE.sub(lambda m: m.group(1), text)
    return text


def body_span(text):
    """(start, end) of the object body: from `global ` to end of file."""
    i = text.index("global ")
    return i, len(text)


def status():
    beta = BETA.read_bytes()
    built = BUILD_ROM.read_bytes()
    rows = []
    for level, addr, size in geometry_sections(BUILD_MAP):
        o = addr - ROM_BASE
        same = built[o:o + size] == beta[o:o + size]
        rows.append((level, addr, size, same))
    return rows


def cmd_status():
    rows = status()
    for level, addr, size, same in rows:
        if not same:
            print("DIFF %-6s @ %#x (size %#x)" % (level, addr, size))
    print("%d geometry objects, %d match, %d differ"
          % (len(rows), sum(r[3] for r in rows), sum(not r[3] for r in rows)))
    return 0 if all(r[3] for r in rows) else 1


def fix_one():
    beta = BETA.read_bytes()
    rows = status()
    first = next((r for r in rows if not r[3]), None)
    if first is None:
        print("all %d geometry objects match the beta" % len(rows))
        return 0
    level, addr, size, _ = first

    src = ROOT / "data" / level / "geometry.s"
    text = unwrap(src.read_text())
    m = re.search(r'^global (\S+)', text, re.M)
    symbol = m.group(1)

    try:
        g = Geometry(beta, addr - ROM_BASE)
        g.splines()
        beta_size = g.size()
        out = render(g, symbol)
    except GeometryError as e:
        print("STOP: beta parse failed for %s @ %#x: %s" % (level, addr, e))
        print("  header: %s" % beta[addr - ROM_BASE:addr - ROM_BASE + 0x20].hex(' '))
        return 2

    dest = ROOT / "data/debug" / level / "geometry.s"
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(out)

    start, end = body_span(text)
    new = (text[:start]
           + '.if DEBUG\n    .include "data/debug/%s/geometry.s"\n.else\n' % level
           + text[start:end].rstrip("\n") + "\n.endif\n")
    src.write_text(new)
    print("%-6s %s @ %#x: us %#x -> beta %#x  (points=%d splines=%d lines=%d)"
          % (level, symbol, addr, size, beta_size,
             g.n_points, g.n_splines, g.n_lines))
    return 1


def main(argv):
    if not argv:
        print(__doc__)
        return 2
    if argv[0] == "status":
        return cmd_status()
    if argv[0] == "fix":
        return fix_one()
    print("unknown command %r" % argv[0])
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
