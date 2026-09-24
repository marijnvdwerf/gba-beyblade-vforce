#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Self-sizing readers for the ROM's bulk data assets, and a classifier.

Sprite sheets (``.bbsprites``) live in tools/spritesheet.py; this module adds
the other asset kinds found in the dataA/dataB rodata run and a `classify()`
that picks whichever one parses at a given address.

TileMap (``.bbmap``) -- `struct TileMapHeader`, src/common.h:990
-----------------------------------------------------------------
0x20-byte header, all offsets relative to the blob::

    0x00 u32 filler00     see below -- NOT the size
    0x04 u32 tileOffset   offset of the tile (character) data
    0x08 u32 tileBytes
    0x0C u32 mapOffset    offset of the (compressed) screen-map stream
    0x10 u32 mapBytes
    0x14 u8  var14
    0x18 u8  var18        (always 2 in the shipped data)
    0x19 u8  colorMode
    0x1C u16 columnCount
    0x1E u16 rowCount

    size = max(tileOffset + tileBytes, mapOffset + mapBytes)

Consumers: sub_8058AA8 / sub_8058968 in src/layer.c.  ``verify`` checks this
rule against every ``TileMap_*``/``Tilemap_*`` symbol gap: **198 of 198 exact.**

On filler00: it is *not* a size and is not derivable from the other header
fields.  It always comes out a little larger than the computed total (delta > 0
for all 198, so it can never be used as a size cross-check), and the delta is
content-dependent: two 32x32 maps with near-identical mapBytes (0x4c0 / 0x4c8)
have deltas of 0x80 and 0x118.  Hypotheses checked against the full corpus and
rejected: delta == tileBytes/64 (4/198), delta == count of map words >= 0xff00
(0/198), delta == count of map words >= 0x8000 (0/198), filler00 == total
(0/198), == uncompressed 0x20+tileBytes+cols*rows*2 (no).  The map stream is
compressed -- mapBytes/2 is sometimes far below and sometimes above
columnCount*rowCount -- so filler00 is most likely a statistic of that stream
(run count or similar).  Left unmodelled; sizing does not need it.

Palette (``.gbapal``) -- headerless, fixed 0x200 bytes (256 BGR555 entries).
Because it has no header it can only be recognised by hash, or positionally by
checking that the *next* blob classifies once 0x200 bytes are skipped.

LZ77 -- BIOS type 0x10 stream: u32 (0x10 | decompressed_size << 8) then
flag-byte blocks of 8 units (literal byte, or 2-byte back-reference).  The
compressed length is recovered by walking the stream, then rounded up to 4.
"""

import re
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from spritesheet import (  # noqa: E402
    ROM_BASE, SpriteSheet, SpriteSheetError, parse_map)

PALETTE_SIZE = 0x200


class AssetError(Exception):
    pass


class TileMap:
    HEADER_SIZE = 0x20

    def __init__(self, blob, offset=0):
        self.blob, self.offset = blob, offset
        if offset + self.HEADER_SIZE > len(blob):
            raise AssetError("header runs past end of data")
        (self.filler00, self.tile_offset, self.tile_bytes, self.map_offset,
         self.map_bytes) = struct.unpack_from("<IIIII", blob, offset)
        self.var14 = blob[offset + 0x14]
        self.var18 = blob[offset + 0x18]
        self.color_mode = blob[offset + 0x19]
        self.columns, self.rows = struct.unpack_from("<HH", blob, offset + 0x1C)

        for nm, v in (("tileOffset", self.tile_offset), ("mapOffset", self.map_offset)):
            if not (self.HEADER_SIZE <= v <= 0x200000):
                raise AssetError("%s out of range %#x" % (nm, v))
        for nm, v in (("tileBytes", self.tile_bytes), ("mapBytes", self.map_bytes)):
            if v > 0x200000:
                raise AssetError("%s out of range %#x" % (nm, v))
        if self.var18 != 2:
            raise AssetError("var18 is %d, expected 2" % self.var18)
        if not (0 < self.columns <= 1024 and 0 < self.rows <= 1024):
            raise AssetError("implausible %dx%d grid" % (self.columns, self.rows))
        if self.map_bytes == 0 and self.tile_bytes == 0:
            raise AssetError("empty tilemap")

    def size(self):
        return max(self.tile_offset + self.tile_bytes,
                   self.map_offset + self.map_bytes)

    def bytes(self):
        n = self.size()
        if self.offset + n > len(self.blob):
            raise AssetError("computed size %#x runs past end of data" % n)
        return self.blob[self.offset:self.offset + n]

    def describe(self):
        return ("tilemap %dx%d tiles=%#x@%#x map=%#x@%#x var14=%d cm=%d "
                "filler00=%#x size=%#x" % (
                    self.columns, self.rows, self.tile_bytes, self.tile_offset,
                    self.map_bytes, self.map_offset, self.var14,
                    self.color_mode, self.filler00, self.size()))


def lz77_size(blob, offset=0):
    """Compressed byte length of a BIOS LZ77 stream, including its header."""
    if blob[offset] != 0x10:
        raise AssetError("not an LZ77 stream")
    out_len = int.from_bytes(blob[offset + 1:offset + 4], "little")
    if out_len == 0:
        raise AssetError("LZ77 stream with zero output size")
    # A 0x10 byte followed by a large u24 is usually just ordinary data. The
    # largest real stream in the ROM is well under 0x40000 bytes decompressed.
    if out_len > 0x40000:
        raise AssetError("implausible LZ77 output size %#x" % out_len)
    p, produced = offset + 4, 0
    while produced < out_len:
        if p >= len(blob):
            raise AssetError("LZ77 stream runs past end of data")
        flags = blob[p]
        p += 1
        for bit in range(8):
            if produced >= out_len:
                break
            if flags & (0x80 >> bit):
                if p + 2 > len(blob):
                    raise AssetError("LZ77 stream runs past end of data")
                produced += (blob[p] >> 4) + 3
                p += 2
            else:
                produced += 1
                p += 1
    return (p - offset + 3) & ~3


def classify(blob, offset):
    """(kind, size, object) for whatever parses at offset. Raises AssetError."""
    if blob[offset] == 0x10 and int.from_bytes(blob[offset + 1:offset + 4], "little"):
        return "lz77", lz77_size(blob, offset), None
    try:
        s = SpriteSheet(blob, offset)
        return "bbsprites", s.size(), s
    except SpriteSheetError:
        pass
    t = TileMap(blob, offset)          # raises AssetError if this isn't one either
    return "bbmap", t.size(), t


def cmd_verify(argv):
    rom = argv[0] if argv else "build/us/rom.gba"
    mapfile = argv[1] if len(argv) > 1 else "build/us/rom.map"
    data = Path(rom).read_bytes()
    allsyms = sorted(set(parse_map(mapfile).values()))
    import bisect
    ok = bad = 0
    tiles = sorted(((n, a) for n, a in parse_map(mapfile).items()
                    if n.lower().startswith("tilemap")), key=lambda kv: kv[1])
    for name, addr in tiles:
        i = bisect.bisect_right(allsyms, addr)
        expect = (allsyms[i] - addr) if i < len(allsyms) else None
        try:
            got = TileMap(data, addr - ROM_BASE).size()
        except AssetError as e:
            print("FAIL %s %#x: %s" % (name, addr, e))
            bad += 1
            continue
        if expect is not None and got != expect:
            print("FAIL %s %#x: computed %#x, gap %#x" % (name, addr, got, expect))
            bad += 1
        else:
            ok += 1
    print("%d TileMap_* symbols: %d verified, %d mismatches" % (len(tiles), ok, bad))

    lok = lbad = 0
    lz = sorted(((n, a) for n, a in parse_map(mapfile).items()
                 if n.startswith("SpriteSheet_")
                 and data[a - ROM_BASE] == 0x10
                 and int.from_bytes(data[a - ROM_BASE + 1:a - ROM_BASE + 4], "little")),
                key=lambda kv: kv[1])
    for name, addr in lz:
        i = bisect.bisect_right(allsyms, addr)
        expect = (allsyms[i] - addr) if i < len(allsyms) else None
        try:
            got = lz77_size(data, addr - ROM_BASE)
        except AssetError as e:
            print("FAIL %s %#x: %s" % (name, addr, e))
            lbad += 1
            continue
        if expect is not None and got != expect:
            print("FAIL %s %#x: lz77 length %#x, gap %#x" % (name, addr, got, expect))
            lbad += 1
        else:
            lok += 1
    print("%d LZ77 blobs: %d verified, %d mismatches" % (len(lz), lok, lbad))
    return 1 if (bad or lbad) else 0


def main(argv):
    if not argv:
        print(__doc__)
        return 2
    if argv[0] == "verify":
        return cmd_verify(argv[1:])
    if argv[0] == "info":
        blob = Path(argv[1]).read_bytes()
        off = (int(argv[2], 0) - ROM_BASE) if len(argv) > 2 else 0
        kind, size, obj = classify(blob, off)
        print("%s %#x  %s" % (kind, size, obj.describe() if obj else ""))
        return 0
    print("unknown command %r" % argv[0])
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
