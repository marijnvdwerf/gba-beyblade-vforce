#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Reader/emitter for the per-level ``LineData<LEVEL>`` metadata objects.

Layout (macros in asm/common.inc, shape in data/<level>/metadata.s)::

    u32 slot[lineCount]      one slot per geometry line, NULL or a pointer to
                             a LineMetadata record.  There is no header and no
                             sentinel: the length comes from the *sibling
                             geometry's* lineCount (geometry_header's third
                             argument), which is how the game scans it
                             (src/event.c, src/geometry.c GetLineMetaData).

    LineMetadata record:
        u16 count            NOT the object count -- e.g. LineDataE01S01_7
                             says 11 and holds 9 objects (the two 0x10-byte
                             ones appear to be counted twice).  Its exact
                             meaning is not needed: it is read and re-emitted
                             verbatim.
        u16 pad              (`.align 2, 0` after the `.2byte count`)
        object[]             bounded by the next record's slot pointer, or, for
                             the last record, by the object headers ceasing to
                             be well formed

    object (`_linedata` in asm/common.inc):
        u16 size             total object size, 8 + payload
        u16 type             selects the linedata_<type> macro
        u16 name
        u16 pad
        payload[size - 8]

    size = 4*lineCount + sum(record sizes)

``verify`` checks that against every metadata object in the US build and, more
strongly, round-trips each one: parse the ROM bytes, re-emit macro source,
assemble it and compare.  **55 of 55 exact.**

    tools/linedata.py verify [rom] [map]
"""

import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from geometry import Geometry, ROM_BASE  # noqa: E402

# type -> (macro name, payload spelling)
#   "u32"   one .4byte, symbol-resolved if it is a ROM pointer
#   "u32x3" three .4byte
#   "u32x2" two .4byte
#   "u16x2" two .2byte
#   "b4"/"b8"  raw bytes
#   None    no payload
TYPES = {
    1: ("linedata_1", "u32"),
    2: ("linedata_2", "u32"),
    3: ("linedata_3", "u32"),
    4: ("linedata_4", "u32x3"),
    5: ("linedata_5", "u32x3"),
    6: ("linedata_6", None),
    7: ("linedata_7", "u16x2"),
    8: ("linedata_8", "u16x2"),
    10: ("linedata_10", "u32x2"),
    11: ("linedata_11", "b4"),
    12: ("linedata_12", "u32x3"),
    13: ("linedata_13", "b8"),
    18: ("linedata_18", None),
}
PAYLOAD_SIZE = {"u32": 4, "u32x2": 8, "u32x3": 12, "u16x2": 4,
                "b4": 4, "b8": 8, None: 0}


class LineDataError(Exception):
    pass


class LineData:
    def __init__(self, blob, offset, line_count):
        self.blob, self.offset, self.line_count = blob, offset, line_count
        if line_count <= 0 or line_count > 0x1000:
            raise LineDataError("implausible line count %d" % line_count)
        self.slots = list(struct.unpack_from("<%dI" % line_count, blob, offset))
        base = ROM_BASE + offset
        ptrs = [(i, s) for i, s in enumerate(self.slots) if s]
        for i, s in ptrs:
            rel = s - base
            if not (4 * line_count <= rel < 0x20000):
                raise LineDataError("slot %d points to %#x, outside the object" % (i, s))
        if ptrs and ptrs[0][1] - base != 4 * line_count:
            raise LineDataError("first record does not follow the slot table")
        if any(b[1] <= a[1] for a, b in zip(ptrs, ptrs[1:])):
            raise LineDataError("record pointers are not ascending")

        self.records = []          # [slot index, blob-relative offset, size]
        for k, (i, s) in enumerate(ptrs):
            rel = s - base
            limit = (ptrs[k + 1][1] - base) if k + 1 < len(ptrs) else None
            self.records.append([i, rel, self._record_size(offset + rel, limit)])
        self.end = (self.records[-1][1] + self.records[-1][2]
                    if self.records else 4 * line_count)

    def _record_size(self, pos, limit_rel):
        """Byte length of the record at `pos`; `limit_rel` bounds it if known."""
        count, pad = struct.unpack_from("<HH", self.blob, pos)
        if pad:
            raise LineDataError("record pad at %#x is %#x, not zero" % (pos, pad))
        limit = None if limit_rel is None else self.offset + limit_rel
        p = pos + 4
        while limit is None or p < limit:
            size, type_ = struct.unpack_from("<HH", self.blob, p)
            if type_ not in TYPES or size != 8 + PAYLOAD_SIZE[TYPES[type_][1]]:
                if limit is None:
                    break          # last record: stream ended
                raise LineDataError("bad object (size %#x type %d) at %#x"
                                    % (size, type_, p))
            p += size
        if limit is not None and p != limit:
            raise LineDataError("record at %#x overruns the next pointer" % pos)
        if p == pos + 4:
            raise LineDataError("empty record at %#x" % pos)
        return p - pos

    def size(self):
        return self.end

    def describe(self):
        return ("linedata slots=%d non-null=%d size=%#x"
                % (self.line_count, len(self.records), self.size()))

    def render(self, symbol, symbol_at, numeric=False):
        """Macro source. `symbol_at(addr)` resolves a pointer or returns None.

        With numeric=True pointers are spelled as hex constants instead, which
        makes the emitted source self-contained for round-trip checking.
        """
        self._numeric = numeric
        out = ["global %s" % symbol]
        label = {}
        for i, _o, _s in self.records:
            label[i] = "%s_%d" % (symbol, i)
        for i, s in enumerate(self.slots):
            out.append("    .4byte " + ("NULL" if s == 0 else label[i]))
        for i, off, size in self.records:
            out.append("")
            out.append("%s:" % label[i])
            out += self._render_record(self.offset + off, size, symbol_at)
        return "\n".join(out) + "\n"

    def _render_record(self, pos, total, symbol_at):
        count = struct.unpack_from("<H", self.blob, pos)[0]
        out = ["    .2byte %d" % count, "    .align 2, 0"]
        p = pos + 4
        while p < pos + total:
            size, type_, name, _pad = struct.unpack_from("<4H", self.blob, p)
            macro, shape = TYPES[type_]
            args = ["0x%04X" % name]
            body = self.blob[p + 8:p + size]
            if shape == "u32":
                args.append(self._word(body, 0, symbol_at))
            elif shape == "u32x2":
                args += [self._word(body, k, symbol_at) for k in range(2)]
            elif shape == "u32x3":
                args += [self._word(body, k, symbol_at) for k in range(3)]
            elif shape == "u16x2":
                args += [str(v) for v in struct.unpack_from("<2H", body)]
            elif shape in ("b4", "b8"):
                args += ["0x%02X" % b for b in body]
            out.append("    %s %s" % (macro, ", ".join(args)))
            p += size
        return out

    def _word(self, body, k, symbol_at):
        v = struct.unpack_from("<I", body, 4 * k)[0]
        if 0x08000000 <= v < 0x09000000:
            s = symbol_at(v)
            if s is None:
                raise LineDataError("pointer %#x resolves to no symbol" % v)
            return "0x%08X" % v if getattr(self, "_numeric", False) else s
        return str(v)


SEC_RE = re.compile(
    r'^\s+\.(?:text|rodata)\s+0x0*([0-9a-fA-F]+)\s+0x([0-9a-fA-F]+)\s+(\S*metadata\.s\.o)')


def metadata_sections(map_path):
    out = []
    for line in Path(map_path).read_text().splitlines():
        m = SEC_RE.match(line)
        if m and int(m.group(2), 16):
            out.append((Path(m.group(3)).parent.name,
                        int(m.group(1), 16), int(m.group(2), 16)))
    return out


def symbol_table(map_path):
    """address -> symbol, first definition wins."""
    out = {}
    for line in Path(map_path).read_text().splitlines():
        m = re.match(r'\s+0x0*([0-9a-fA-F]+)\s+([A-Za-z_][\w.]*)\s*$', line)
        if m:
            name = m.group(2).replace(".NON_MATCHING", "")
            out.setdefault(int(m.group(1), 16), name)
    return out


def line_counts(rom, map_path):
    """level -> geometry lineCount."""
    from geometry import geometry_sections
    out = {}
    for level, addr, _size in geometry_sections(map_path):
        out[level] = Geometry(rom, addr - ROM_BASE).n_lines
    return out


def assemble(src_text, root, base):
    """Assemble macro source at DEBUG=0, link it at `base`, return its bytes."""
    with tempfile.TemporaryDirectory() as td:
        s = Path(td) / "t.s"
        s.write_text('    .include "asm/common.inc"\n\n    .section ".rodata"\n\n'
                     + src_text)
        o = Path(td) / "t.o"
        b = Path(td) / "t.bin"
        subprocess.run(["arm-none-eabi-as", "-mcpu=arm7tdmi", "-I", str(root),
                        "--defsym=REGION_US=0", "--defsym=REGION_EU=1",
                        "--defsym=REGION=0", "--defsym=DEBUG=0",
                        "-o", str(o), str(s)], check=True, capture_output=True)
        e = Path(td) / "t.elf"
        subprocess.run(["arm-none-eabi-ld", "--section-start=.rodata=%#x" % base,
                        "-o", str(e), str(o)], check=True, capture_output=True)
        subprocess.run(["arm-none-eabi-objcopy", "-O", "binary", "-j", ".rodata",
                        str(e), str(b)], check=True, capture_output=True)
        return b.read_bytes()


def cmd_verify(argv):
    root = Path(__file__).resolve().parent.parent
    rom_path = argv[0] if argv else "build/us/rom.gba"
    map_path = argv[1] if len(argv) > 1 else "build/us/rom.map"
    rom = Path(rom_path).read_bytes()
    counts = line_counts(rom, map_path)
    syms = symbol_table(map_path)
    ok = bad = 0
    for level, addr, size in metadata_sections(map_path):
        n = counts.get(level)
        if n is None:
            print("FAIL %-6s: no sibling geometry" % level)
            bad += 1
            continue
        try:
            ld = LineData(rom, addr - ROM_BASE, n)
            got = ld.size()
        except LineDataError as e:
            print("FAIL %-6s %#x: %s" % (level, addr, e))
            bad += 1
            continue
        if got != size:
            print("FAIL %-6s %#x: computed %#x, section %#x" % (level, addr, got, size))
            bad += 1
            continue
        sym = syms.get(addr, "LineData_%07X" % addr)
        try:
            ld.render(sym, lambda a: syms.get(a))          # all pointers resolve
            src = ld.render(sym, lambda a: syms.get(a), numeric=True)
            out = assemble(src, root, addr)
        except Exception as e:
            print("FAIL %-6s %#x: re-emit: %s" % (level, addr, e))
            bad += 1
            continue
        if out != rom[addr - ROM_BASE:addr - ROM_BASE + size]:
            print("FAIL %-6s %#x: round-trip bytes differ" % (level, addr))
            bad += 1
        else:
            ok += 1
    print("%d metadata objects: %d verified (size + round-trip), %d mismatches"
          % (len(metadata_sections(map_path)), ok, bad))
    return 1 if bad else 0


def main(argv):
    if not argv:
        print(__doc__)
        return 2
    if argv[0] == "verify":
        return cmd_verify(argv[1:])
    print("unknown command %r" % argv[0])
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
