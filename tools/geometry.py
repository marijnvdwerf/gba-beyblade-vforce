#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Reader/writer for the per-level ``Geometry_E<ep>S<st>`` blobs.

Layout (mirrors the macros in asm/common.inc and the shape of
data/<level>/geometry.s)::

    geometry_header points, splines, lines      0x20 bytes
        0x00 u32 pointCount
        0x04 u32 splineCount
        0x08 u32 lineCount
        0x0C u32 0                  (pad)
        0x10 u32 pointsOffset       relative to the blob start
        0x14 u32 splinesOffset
        0x18 u32 linesOffset
        0x1C u32 0                  (pad)

    geometry_point x, y, z                      0x10 bytes (three s32 + pad)

    spline record                               self-sizing, variable
        0x00 u32 n           number of point indices
        0x04 u32 size        total byte length of this record
        0x08 .byte x4, .2byte, .byte x18        fixed 0x18-byte tail of a 0x20 prefix
        0x20 u32 index[n]
             then (n - 1) 0x10-byte segment records
        (so size == 0x20 + 4*n + 0x10*(n-1))

    geometry_line from, to + 24 raw bytes       0x20 bytes

    size = linesOffset + lineCount * 0x20

``verify`` checks that rule against every ``Geometry_*`` object in the US
build: **56 of 56 exact.**

    tools/geometry.py verify [rom] [map]
    tools/geometry.py info <rom> <addr>
"""

import re
import struct
import sys
from pathlib import Path

ROM_BASE = 0x08000000
POINT_SIZE = 0x10
LINE_SIZE = 0x20
HEADER_SIZE = 0x20


class GeometryError(Exception):
    pass


class Geometry:
    def __init__(self, blob, offset=0):
        self.blob, self.offset = blob, offset
        if offset + HEADER_SIZE > len(blob):
            raise GeometryError("header runs past end of data")
        (self.n_points, self.n_splines, self.n_lines, pad0,
         self.points_off, self.splines_off, self.lines_off,
         pad1) = struct.unpack_from("<8I", blob, offset)
        if pad0 or pad1:
            raise GeometryError("header pad words are not zero")
        if self.points_off != HEADER_SIZE:
            raise GeometryError("pointsOffset is %#x, expected %#x"
                                % (self.points_off, HEADER_SIZE))
        if not (self.points_off <= self.splines_off <= self.lines_off):
            raise GeometryError("section offsets are not ascending")
        if self.splines_off != self.points_off + self.n_points * POINT_SIZE:
            raise GeometryError("splinesOffset does not follow the point array")
        for nm, v in (("points", self.n_points), ("splines", self.n_splines),
                      ("lines", self.n_lines)):
            if v > 0x4000:
                raise GeometryError("implausible %s count %#x" % (nm, v))

    def size(self):
        return self.lines_off + self.n_lines * LINE_SIZE

    def points(self):
        base = self.offset + self.points_off
        return [struct.unpack_from("<4i", self.blob, base + i * POINT_SIZE)
                for i in range(self.n_points)]

    def splines(self):
        """[(offset, size)] of each spline record, offsets blob-relative."""
        out, pos = [], self.splines_off
        for _ in range(self.n_splines):
            n, size = struct.unpack_from("<II", self.blob, self.offset + pos)
            expect = 0x20 + 4 * n + 0x10 * max(n - 1, 0)
            if size != expect:
                raise GeometryError(
                    "spline at %#x: size %#x, expected %#x for n=%d"
                    % (pos, size, expect, n))
            out.append((pos, size))
            pos += size
        if pos != self.lines_off:
            raise GeometryError("spline section ends at %#x, linesOffset is %#x"
                                % (pos, self.lines_off))
        return out

    def lines(self):
        base = self.offset + self.lines_off
        return [(struct.unpack_from("<II", self.blob, base + i * LINE_SIZE),
                 self.blob[base + i * LINE_SIZE + 8:base + (i + 1) * LINE_SIZE])
                for i in range(self.n_lines)]

    def bytes(self):
        n = self.size()
        if self.offset + n > len(self.blob):
            raise GeometryError("computed size %#x runs past end of data" % n)
        return self.blob[self.offset:self.offset + n]

    def describe(self):
        return ("geometry points=%d splines=%d lines=%d size=%#x"
                % (self.n_points, self.n_splines, self.n_lines, self.size()))


SEC_RE = re.compile(
    r'^\s+\.rodata\s+0x0*([0-9a-fA-F]+)\s+0x([0-9a-fA-F]+)\s+(\S*geometry\.s\.o)')


def geometry_sections(map_path):
    """[(level, address, linked size)] in link order."""
    out = []
    for line in Path(map_path).read_text().splitlines():
        m = SEC_RE.match(line)
        if m:
            level = Path(m.group(3)).parent.name
            out.append((level, int(m.group(1), 16), int(m.group(2), 16)))
    return out


def cmd_verify(argv):
    rom = argv[0] if argv else "build/us/rom.gba"
    mapfile = argv[1] if len(argv) > 1 else "build/us/rom.map"
    data = Path(rom).read_bytes()
    secs = geometry_sections(mapfile)
    ok = bad = 0
    for level, addr, size in secs:
        try:
            g = Geometry(data, addr - ROM_BASE)
            got = g.size()
            g.splines()
            g.points()
        except GeometryError as e:
            print("FAIL %-6s %#x: %s" % (level, addr, e))
            bad += 1
            continue
        if got != size:
            print("FAIL %-6s %#x: computed %#x, section %#x" % (level, addr, got, size))
            bad += 1
        else:
            ok += 1
    print("%d Geometry_* objects: %d verified, %d mismatches" % (len(secs), ok, bad))
    return 1 if bad else 0


def main(argv):
    if not argv:
        print(__doc__)
        return 2
    if argv[0] == "verify":
        return cmd_verify(argv[1:])
    if argv[0] == "info":
        blob = Path(argv[1]).read_bytes()
        g = Geometry(blob, int(argv[2], 0) - ROM_BASE)
        print(g.describe())
        return 0
    print("unknown command %r" % argv[0])
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
