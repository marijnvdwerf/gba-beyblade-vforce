#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Reader for the ``.bbsprites`` sprite-sheet blobs of Beyblade V-Force (GBA).

Format
======

A sheet is a single contiguous blob.  ``struct SpriteSheet`` (src/common.h) is
its 0x20-byte header; everything else is addressed by offsets relative to the
start of the blob.

    off  size  field   meaning
    0x00  4    unk0    frame count (number of ActorFrameSequence entries and,
                       for compressed sheets, of frame-offset-table entries)
    0x04  1    unk4    sprite width in pixels
    0x05  1    unk5    sprite height in pixels
    0x06  1    unk6    OAM shape/size index (SpriteEntry.var16)
    0x07  1    unk7    flags; bit 4 (0x10) => an ActorFrame table is present
    0x08  4    unk8    number of ActorSequenceEntry records in the tail
    0x0C  1    unkC    bit0 = 4bpp when set, 8bpp (256 colour) when clear;
                       bits 1..4 = palette index
    0x10  4    unk10   offset of the *pixel* data
    0x14  4    unk14   (always 1 in the shipped data)
    0x18  4    unk18   offset of the ActorSequenceEntry table
    0x1C  4    unk1C   0 for uncompressed sheets; otherwise the offset of the
                       frame-offset table (unk0 x u32), which makes the sheet
                       "compressed" (see below)
    0x20  ...          ActorFrameSequence[] (8 bytes each), then optionally an
                       ActorFrame table, then the ActorSequenceEntry list at
                       unk18, then the pixel payload.

``LoadSpriteSheet`` (src/sprite.c) computes the pixel base as
``blob + (unk1C ? unk1C : unk10)``; for compressed sheets unk1C points at the
frame-offset table which immediately precedes the pixel data at unk10.

Pixel payload
-------------

Pixels are GBA OBJ tiles, 8x8, 32 bytes/tile at 4bpp or 64 bytes/tile at 8bpp.
A frame is ``(width/8) * (height/8)`` tiles in 1D-mapping order.

*Uncompressed* (unk1C == 0)::

    payload = unk10 + unk0 * tiles_per_frame * bytes_per_tile

*Compressed* (unk1C != 0)::

    frame_offsets = u32[unk0] at unk1C     (relative to unk10)
    each frame at unk10 + frame_offsets[i] is:
        u32 skip_mask[ceil(tiles_per_frame / 32)]   (little-endian bitfield)
            bit t set => tile t is fully transparent and is *not* stored
        tile data for every tile whose mask bit is clear, in order
    frame_size = 4*ceil(tiles/32)
               + popcount(~skip_mask & ((1<<tiles)-1)) * bytes_per_tile

So the mask is word-granular: 4 bytes for sheets up to 32 tiles/frame, 8 bytes
for the 64-tile (64x64 4bpp, 64x64 8bpp) sheets.

Cross-check: unk6 == log2(width * height * bpp / 8), i.e. 1 << unk6 is the
uncompressed byte size of one frame.  This holds for all 104 raw sheets.

Not covered here: the 170 ``SpriteSheet_*`` symbols in asm/data7.s, which are
BIOS LZ77 streams stored as ``*.bbsprites.lz77``.  ``is_lz77()`` recognises them
by the 0x10 type byte *plus* a nonzero u24 decompressed size -- a raw sheet with
16 frames also starts with 0x10, so the size field is what disambiguates.

Total size
----------

    uncompressed: unk10 + unk0 * tiles_per_frame * bytes_per_tile
    compressed:   unk10 + frame_offsets[-1] + size_of_last_frame

This is validated against every ``SpriteSheet_*`` symbol in build/us/rom.map:
the computed size equals the gap to the next symbol for all of them.

Usage
=====

    tools/spritesheet.py info   <file|rom> [addr]
    tools/spritesheet.py size   <file|rom> [addr]
    tools/spritesheet.py dump   <rom> <addr> <out>
    tools/spritesheet.py diff   <a> <b>
    tools/spritesheet.py verify [rom] [map]        # self-check against US build
"""

import re
import struct
import sys
from pathlib import Path

ROM_BASE = 0x08000000


class SpriteSheetError(Exception):
    pass


class SpriteSheet:
    HEADER_SIZE = 0x20

    def __init__(self, blob: bytes, offset: int = 0):
        self.blob = blob
        self.offset = offset
        if offset + self.HEADER_SIZE > len(blob):
            raise SpriteSheetError("header runs past end of data")
        (self.frame_count, self.width, self.height, self.shape, self.flags,
         self.seq_count, self.mode, _p0, _p1, _p2, self.pixel_offset,
         self.unk14, self.seq_table_offset,
         self.frame_table_offset) = struct.unpack_from(
            "<IBBBBIBBBBIIII", blob, offset)

        if self.width == 0 or self.height == 0:
            raise SpriteSheetError(
                "zero width/height (%d x %d)%s" % (
                    self.width, self.height, self._lz77_note()))
        if self.width % 8 or self.height % 8:
            raise SpriteSheetError("non-tile-aligned size (%d x %d)" % (self.width, self.height))
        if self.frame_count == 0 or self.frame_count > 0x1000:
            raise SpriteSheetError("insane frame count %#x" % self.frame_count)
        if not (self.HEADER_SIZE <= self.pixel_offset <= 0x100000):
            raise SpriteSheetError("pixel offset out of range %#x" % self.pixel_offset)
        if self.frame_table_offset and not (
                self.HEADER_SIZE <= self.frame_table_offset < self.pixel_offset):
            raise SpriteSheetError("frame table offset out of range %#x" % self.frame_table_offset)

    def _lz77_note(self):
        """LZ77 streams start with 0x10 followed by a nonzero u24 size.

        A real sheet can also start with 0x10 (frame_count == 16), so this is
        only ever used to explain a *failed* structural parse.
        """
        b = self.blob[self.offset:self.offset + 4]
        n = int.from_bytes(b[1:4], "little")
        if b[0] == 0x10 and n:
            return (" -- looks like a BIOS LZ77 stream (%#x bytes decompressed); "
                    "those live in data7.s as *.bbsprites.lz77" % n)
        return ""

    @property
    def bpp(self):
        return 4 if (self.mode & 1) else 8

    @property
    def bytes_per_tile(self):
        return 32 if (self.mode & 1) else 64

    @property
    def tiles_per_frame(self):
        return (self.width // 8) * (self.height // 8)

    @property
    def compressed(self):
        return self.frame_table_offset != 0

    def frame_offsets(self):
        """Offsets (relative to pixel_offset) of each compressed frame."""
        if not self.compressed:
            raise SpriteSheetError("sheet is not compressed")
        base = self.offset + self.frame_table_offset
        end = base + 4 * self.frame_count
        if end > len(self.blob):
            raise SpriteSheetError("frame offset table runs past end of data")
        return list(struct.unpack_from("<%dI" % self.frame_count, self.blob, base))

    def _compressed_frame_size(self, rel):
        pos = self.offset + self.pixel_offset + rel
        n = self.tiles_per_frame
        words = (n + 31) // 32
        if pos + 4 * words > len(self.blob):
            raise SpriteSheetError("frame header runs past end of data")
        mask = int.from_bytes(self.blob[pos:pos + 4 * words], "little")
        present = bin((~mask) & ((1 << n) - 1)).count("1")
        return 4 * words + present * self.bytes_per_tile

    def size(self):
        if not self.compressed:
            return self.pixel_offset + (
                self.frame_count * self.tiles_per_frame * self.bytes_per_tile)
        offs = self.frame_offsets()
        last = offs[-1]
        return self.pixel_offset + last + self._compressed_frame_size(last)

    def bytes(self):
        size = self.size()
        if self.offset + size > len(self.blob):
            raise SpriteSheetError(
                "computed size %#x runs past end of data" % size)
        return self.blob[self.offset:self.offset + size]

    def describe(self):
        return ("frames=%d %dx%d %dbpp tiles/frame=%d shape=%d flags=%#x "
                "seqs=%d pixels=%#x seqtab=%#x frametab=%#x %s size=%#x" % (
                    self.frame_count, self.width, self.height, self.bpp,
                    self.tiles_per_frame, self.shape, self.flags,
                    self.seq_count, self.pixel_offset, self.seq_table_offset,
                    self.frame_table_offset,
                    "compressed" if self.compressed else "raw", self.size()))


def read_at(path, addr=None):
    blob = Path(path).read_bytes()
    off = 0
    if addr is not None:
        off = addr - ROM_BASE if addr >= ROM_BASE else addr
    return SpriteSheet(blob, off)


def is_lz77(blob, offset=0):
    """True for a BIOS LZ77 stream: type byte 0x10 + nonzero u24 size.

    Sheets whose frame_count is exactly 16 also start with 0x10, but then the
    following three bytes are zero, so the test stays unambiguous in practice.
    """
    return (blob[offset] == 0x10
            and int.from_bytes(blob[offset + 1:offset + 4], "little") != 0)


MAP_RE = re.compile(r"^\s+0x0*([0-9a-fA-F]+)\s+([A-Za-z_][\w.]*)\s*$")


def parse_map(map_path, prefix=None):
    """symbol -> address, first definition wins (link order)."""
    out = {}
    for line in Path(map_path).read_text().splitlines():
        m = MAP_RE.match(line)
        if not m:
            continue
        name = m.group(2)
        if name.endswith(".NON_MATCHING"):
            name = name[:-len(".NON_MATCHING")]
        if prefix and not name.startswith(prefix):
            continue
        out.setdefault(name, int(m.group(1), 16))
    return out


def cmd_verify(argv):
    rom = argv[0] if argv else "build/us/rom.gba"
    mapfile = argv[1] if len(argv) > 1 else "build/us/rom.map"
    data = Path(rom).read_bytes()
    allsyms = sorted(set(parse_map(mapfile).values()))
    sheets = sorted(parse_map(mapfile, "SpriteSheet_").items(), key=lambda kv: kv[1])
    import bisect
    bad = skipped = ok = 0
    for name, addr in sheets:
        off = addr - ROM_BASE
        i = bisect.bisect_right(allsyms, addr)
        expect = (allsyms[i] - addr) if i < len(allsyms) else None
        if is_lz77(data, off):
            skipped += 1
            continue
        try:
            got = SpriteSheet(data, off).size()
        except SpriteSheetError as e:
            print("FAIL %s %#x (gap %s): %s" % (
                name, addr, "%#x" % expect if expect else "?", e))
            bad += 1
            continue
        if expect is not None and got != expect:
            print("FAIL %s %#x: computed %#x, gap %#x" % (name, addr, got, expect))
            bad += 1
        else:
            ok += 1
    print("%d SpriteSheet_* symbols: %d verified, %d LZ77 (skipped), %d mismatches"
          % (len(sheets), ok, skipped, bad))
    return 1 if bad else 0


def cmd_diff(argv):
    a = Path(argv[0]).read_bytes()
    b = Path(argv[1]).read_bytes()
    if a == b:
        print("equal (%d bytes)" % len(a))
        return 0
    n = min(len(a), len(b))
    first = next((i for i in range(n) if a[i] != b[i]), n)
    print("differ: sizes %d vs %d, first difference at %#x" % (len(a), len(b), first))
    return 1


def main(argv):
    if not argv:
        print(__doc__)
        return 2
    cmd, rest = argv[0], argv[1:]
    if cmd == "verify":
        return cmd_verify(rest)
    if cmd == "diff":
        return cmd_diff(rest)
    if cmd in ("info", "size", "dump"):
        addr = int(rest[1], 0) if len(rest) > 1 else None
        sheet = read_at(rest[0], addr)
        if cmd == "info":
            print(sheet.describe())
        elif cmd == "size":
            print("%#x" % sheet.size())
        else:
            Path(rest[2]).write_bytes(sheet.bytes())
            print("wrote %s (%#x bytes)" % (rest[2], sheet.size()))
        return 0
    print("unknown command %r" % cmd)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
