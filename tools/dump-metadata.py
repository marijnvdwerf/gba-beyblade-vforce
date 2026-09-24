#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = []
# ///
"""Regenerate the per-level line-metadata assembly (data/<level>/metadata.s).

The dumper is driven by the level data array in ROM, not by filenames:

    LevelDescriptions[i].metadata   (record stride/field offset are options)
        -> u32 slot[lineCount]      (one slot per geometry line, NULL or record)
    LevelDesigns[i].geometry        (record stride/field offset are options)
        -> LevelGeometryTable.lineCount at +8

A record is `u16 count; u16 pad;` followed by objects, each
`u16 size (8 + payload); u16 type; u16 name; u16 pad;` + payload.  Records carry
no length field, so a record ends at the next known boundary (the next non-NULL
slot anywhere in the metadata region, the next level's pointer table, or the
next linker-map symbol after the region).

Payload words that point into ROM are emitted as symbol names resolved through
the linker map, so the output links exactly like the checked-in sources.

Examples:
    tools/dump-metadata.py --verify
    tools/dump-metadata.py --out-dir data
    tools/dump-metadata.py --rom baserom/debug.gba --no-map \\
        --descriptions-addr 0x080744E4 --designs-addr 0x08069D04 \\
        --desc-stride 0xCC --metadata-offset 0x28 --out-dir data-debug-dump

The beta drops one word from the level-description record (see --probe-stride),
so its stride is 0xCC and the metadata pointer sits at +0x28.
"""

from __future__ import annotations

import argparse
import re
import shutil
import struct
import subprocess
import sys
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

ROM_BASE = 0x08000000
REPO = Path(__file__).resolve().parent.parent

# type -> (macro name, payload spelling)
#   'u32'  values are printed as signed decimal (or a symbol name)
#   'u16'  values are printed as signed decimal
#   'byte' values are printed as 0xHH
#   'u8'   values are printed as decimal (the checked-in sources spell the first
#          byte of a linedata_13 payload that way, and only that one)
MACROS = {
    1: ("linedata_1", ["u32"]),
    2: ("linedata_2", ["u32"]),
    3: ("linedata_3", ["u32"]),
    4: ("linedata_4", ["u32", "u32", "u32"]),
    5: ("linedata_5", ["u32", "u32", "u32"]),
    6: ("linedata_6", []),
    7: ("linedata_7", ["u16", "u16"]),
    8: ("linedata_8", ["u16", "u16"]),
    10: ("linedata_10", ["u32", "u32"]),
    11: ("linedata_11", ["byte"] * 4),
    12: ("linedata_12", ["u32", "u32", "u32"]),
    13: ("linedata_13", ["u8"] + ["byte"] * 7),
    18: ("linedata_18", []),
}


class DumpError(Exception):
    pass


# --------------------------------------------------------------------------
# inputs


@dataclass
class SymbolMap:
    by_addr: dict[int, list[str]] = field(default_factory=dict)
    by_name: dict[str, int] = field(default_factory=dict)
    sorted_addrs: list[int] = field(default_factory=list)

    @classmethod
    def load(cls, path: Path) -> "SymbolMap":
        pattern = re.compile(r"^\s+(0x[0-9a-fA-F]{8,})\s+([A-Za-z_.$][\w.$]*)\s*$")
        self = cls()
        for line in path.read_text(errors="replace").splitlines():
            m = pattern.match(line)
            if not m:
                continue
            addr, name = int(m.group(1), 16), m.group(2)
            if name.endswith(".NON_MATCHING"):
                continue
            self.by_addr.setdefault(addr, []).append(name)
            self.by_name.setdefault(name, addr)
        if not self.by_addr:
            raise DumpError(f"no symbols parsed from {path}")
        self.sorted_addrs = sorted(self.by_addr)
        return self

    def require(self, name: str) -> int:
        if name not in self.by_name:
            raise DumpError(f"symbol {name} missing from the linker map")
        return self.by_name[name]

    def next_addr_after(self, addr: int, skip: set[int]) -> int | None:
        for a in self.sorted_addrs:
            if a > addr and a not in skip:
                return a
        return None


class Rom:
    def __init__(self, path: Path):
        self.data = path.read_bytes()

    def _off(self, addr: int, size: int) -> int:
        off = addr - ROM_BASE
        if off < 0 or off + size > len(self.data):
            raise DumpError(f"address {addr:#010x} outside the ROM image")
        return off

    def u16(self, addr: int) -> int:
        return struct.unpack_from("<H", self.data, self._off(addr, 2))[0]

    def u32(self, addr: int) -> int:
        return struct.unpack_from("<I", self.data, self._off(addr, 4))[0]

    def bytes(self, addr: int, n: int) -> bytes:
        off = self._off(addr, n)
        return self.data[off : off + n]

    def in_rom(self, addr: int) -> bool:
        return ROM_BASE <= addr < ROM_BASE + len(self.data)


# --------------------------------------------------------------------------
# model


@dataclass
class Obj:
    addr: int
    size: int
    type: int
    name: int
    pad: int
    payload: bytes


@dataclass
class Record:
    addr: int
    slots: list[int]  # slot indexes pointing here
    count: int
    pad: int
    objects: list[Obj]
    trailer: bytes
    bounded: bool  # True when a following slot/table pinned the record's end


@dataclass
class Level:
    index: int
    episode: int
    stage: int
    name: str
    dirname: str
    table: int
    line_count: int
    slots: list[int]
    records: list[Record]
    aliases: list[str]
    unresolved: int = 0  # payload pointers with no symbol, filled in by render()


# --------------------------------------------------------------------------
# parsing


def parse_objects(rom: Rom, start: int, bound: int) -> tuple[list[Obj], bytes]:
    """Parse metadata objects in [start, bound); return them plus any trailer."""
    objs: list[Obj] = []
    addr = start
    while addr + 8 <= bound:
        size = rom.u16(addr)
        typ = rom.u16(addr + 2)
        if size < 8 or size % 2 or addr + size > bound or typ not in MACROS:
            break
        _, spelling = MACROS[typ]
        want = sum(WIDTHS[s] for s in spelling)
        if size - 8 != want:
            raise DumpError(
                f"{addr:#010x}: type {typ} has {size - 8} payload bytes, expected {want}"
            )
        objs.append(
            Obj(addr, size, typ, rom.u16(addr + 4), rom.u16(addr + 6),
                rom.bytes(addr + 8, size - 8))
        )
        addr += size
    return objs, rom.bytes(addr, bound - addr)


def collect_levels(rom: Rom, symbols: SymbolMap, args) -> list[Level]:
    desc_base = args.descriptions_addr or symbols.require(args.descriptions_symbol)
    design_base = args.designs_addr or symbols.require(args.designs_symbol)

    levels: list[Level] = []
    boundaries: set[int] = set()
    for i in range(args.level_count):
        table = rom.u32(desc_base + i * args.desc_stride + args.metadata_offset)
        geometry = rom.u32(design_base + i * args.design_stride + args.geometry_offset)
        if not rom.in_rom(table):
            raise DumpError(f"level {i}: metadata pointer {table:#010x} is not a ROM address")
        if not rom.in_rom(geometry):
            raise DumpError(f"level {i}: geometry pointer {geometry:#010x} is not a ROM address")
        line_count = rom.u32(geometry + 8)
        if not 0 < line_count <= args.max_lines:
            raise DumpError(f"level {i}: implausible lineCount {line_count}")
        slots = [rom.u32(table + 4 * n) for n in range(line_count)]
        for s in slots:
            if s and not rom.in_rom(s):
                raise DumpError(f"level {i}: slot pointer {s:#010x} is not a ROM address")
        episode, stage = i // args.stages_per_episode + 1, i % args.stages_per_episode + 1
        name = f"{args.symbol_prefix}E{episode:02d}S{stage:02d}"
        aliases = [n for n in symbols.by_addr.get(table, []) if n != name]
        levels.append(
            Level(i, episode, stage, name, f"{episode}-{stage}", table, line_count,
                  slots, [], sorted(aliases))
        )
        boundaries.add(table)
        boundaries.update(s for s in slots if s)

    ordered = sorted(boundaries)
    table_addrs = {lvl.table for lvl in levels}
    end = symbols.next_addr_after(ordered[-1], table_addrs)
    if end is None:
        # No map (or nothing labelled after the region): let the final record run
        # until its objects stop parsing.
        end = ROM_BASE + len(rom.data)

    def bound_after(addr: int) -> tuple[int, bool]:
        """End of the record at `addr`, and whether that end is authoritative.

        Records have no length field: all but the very last one in the region are
        pinned by the next pointer target.  The last one simply runs until its
        objects stop being well-formed.
        """
        for a in ordered:
            if a > addr:
                return a, True
        return end, False

    for lvl in levels:
        by_addr: dict[int, Record] = {}
        for idx, ptr in enumerate(lvl.slots):
            if not ptr:
                continue
            if ptr in by_addr:
                by_addr[ptr].slots.append(idx)
                continue
            bound, bounded = bound_after(ptr)
            objs, trailer = parse_objects(rom, ptr + 4, bound)
            by_addr[ptr] = Record(ptr, [idx], rom.u16(ptr), rom.u16(ptr + 2), objs,
                                  trailer if bounded else b"", bounded)
        lvl.records = [by_addr[a] for a in sorted(by_addr)]
    return levels


# --------------------------------------------------------------------------
# emission


WIDTHS = {"u32": 4, "u16": 2, "byte": 1, "u8": 1}

# A payload word below this offset into the ROM is treated as a plain number
# rather than a pointer; real asset pointers live far above it.
POINTER_FLOOR = 0x100000


def fmt_value(raw: bytes, kind: str, symbols: SymbolMap, rom: Rom) -> tuple[str, bool]:
    """Render one payload value; the flag marks an unresolved ROM pointer."""
    if kind == "byte":
        return f"0x{raw[0]:02X}", False
    if kind == "u8":
        return str(raw[0]), False
    if kind == "u16":
        return str(struct.unpack("<h", raw)[0]), False
    value = struct.unpack("<I", raw)[0]
    names = symbols.by_addr.get(value)
    if names and rom.in_rom(value):
        return sorted(names, key=lambda n: (n.startswith("_"), len(n)))[0], False
    if rom.in_rom(value) and value >= ROM_BASE + POINTER_FLOOR:
        # Looks like a ROM pointer but no symbol knows it (dumping a ROM whose
        # assets are not in the linker map, e.g. the beta).
        return f"0x{value:08X}", True
    return str(struct.unpack("<i", raw)[0]), False


def render(level: Level, symbols: SymbolMap, rom: Rom) -> str:
    out: list[str] = []
    level.unresolved = 0
    # Legacy aliases for the table address (only 7-7's `off_8000281` in the US
    # build) are emitted ahead of the include, matching the checked-in spelling.
    if level.aliases:
        out.append("")
    for alias in level.aliases:
        out += [f"\t.global {alias}", f"{alias}:", ""]
    out += ['    .include "asm/common.inc"', "", f"global {level.name}"]

    labels: dict[int, list[str]] = {}
    for rec in level.records:
        labels[rec.addr] = [f"{level.name}_{i}" for i in rec.slots]
    for idx, ptr in enumerate(level.slots):
        out.append(f"    .4byte {f'{level.name}_{idx}' if ptr else 'NULL'}")

    for rec in level.records:
        out.append("")
        for label in labels[rec.addr]:
            out.append(f"{label}:")
        out.append(f"    .2byte {rec.count}")
        if rec.pad:
            raise DumpError(f"{rec.addr:#010x}: non-zero record padding {rec.pad:#x}")
        out.append("    .align 2, 0")
        for obj in rec.objects:
            macro, spelling = MACROS[obj.type]
            if obj.pad:
                raise DumpError(f"{obj.addr:#010x}: non-zero object padding {obj.pad:#x}")
            cursor, parts, unresolved = 0, [f"0x{obj.name:04X}"], 0
            for kind in spelling:
                width = WIDTHS[kind]
                text, missing = fmt_value(obj.payload[cursor : cursor + width], kind, symbols, rom)
                parts.append(text)
                unresolved += missing
                cursor += width
            line = f"    {macro} " + ", ".join(parts)
            if unresolved:
                line += " @ unresolved ROM pointer"
                level.unresolved += unresolved
            out.append(line)
        if rec.trailer:
            # Bytes between the last object and the next record would be dropped
            # silently; the US data has none, so treat them as a parse failure.
            raise DumpError(f"{rec.addr:#010x}: unparsed trailer {rec.trailer.hex()}")
    return "\n".join(out) + "\n\n"


# --------------------------------------------------------------------------
# verification


def assemble(source: str, workdir: Path, name: str, asm: str) -> bytes:
    src = workdir / f"{name}.s"
    src.write_text(source)
    obj = workdir / f"{name}.o"
    subprocess.run(
        [asm, "-mcpu=arm7tdmi", f"-I{REPO}", f"-I{REPO}/lib/agb/include",
         "--defsym=REGION_US=0", "--defsym=REGION_EU=1", "--defsym=REGION=0",
         "--defsym=DEBUG=0", "-o", str(obj), str(src)],
        check=True, capture_output=True, cwd=REPO,
    )
    result = b""
    for section in (".text", ".rodata"):
        binary = workdir / f"{name}{section}.bin"
        proc = subprocess.run(
            [asm.replace("-as", "-objcopy"), "-O", "binary", f"--only-section={section}",
             str(obj), str(binary)],
            capture_output=True,
        )
        if proc.returncode == 0 and binary.exists():
            result += binary.read_bytes()
    return result


def verify(levels: list[Level], symbols: SymbolMap, rom: Rom, data_dir: Path, asm: str) -> int:
    results: list[tuple[str, str, str]] = []
    failures = 0
    with tempfile.TemporaryDirectory() as tmp:
        workdir = Path(tmp)
        for lvl in levels:
            dumped = render(lvl, symbols, rom)
            path = data_dir / lvl.dirname / "metadata.s"
            if not path.exists():
                results.append((lvl.dirname, "FAIL", "no checked-in file"))
                failures += 1
                continue
            existing = path.read_text()
            if dumped == existing:
                results.append((lvl.dirname, "a", "textually identical"))
                continue
            try:
                same = assemble(dumped, workdir, "dumped", asm) == assemble(
                    existing, workdir, "existing", asm
                )
            except subprocess.CalledProcessError as exc:
                results.append((lvl.dirname, "FAIL", f"assembler error: {exc.stderr.decode()[:120]}"))
                failures += 1
                continue
            if same:
                results.append((lvl.dirname, "b", "byte-identical object content"))
            else:
                results.append((lvl.dirname, "FAIL", "content differs"))
                failures += 1

    width = max(len(r[0]) for r in results)
    for name, verdict, note in results:
        print(f"{name:<{width}}  {verdict:<4}  {note}")
    counts = {k: sum(1 for r in results if r[1] == k) for k in ("a", "b", "FAIL")}
    print(f"\n{len(results)} levels: {counts['a']} identical (a), "
          f"{counts['b']} byte-identical (b), {counts['FAIL']} failed")
    return 1 if failures else 0


# --------------------------------------------------------------------------


def probe_stride(rom: Rom, symbols: SymbolMap, args) -> int:
    """Fit the level-record stride and metadata field offset empirically.

    The beta/debug build reshapes the level record, so neither 0xD0 nor +0x2C can
    be assumed.  A candidate (stride, offset) is accepted when the same column in
    every record holds a distinct pointer into a narrow early-.text window, which
    is what the metadata pointer column looks like.
    """
    base = symbols.require(args.descriptions_symbol)
    hits = []
    for stride in range(args.probe_min_stride, args.probe_max_stride + 1, 4):
        for offset in range(0, stride, 4):
            values = []
            for i in range(args.level_count):
                try:
                    values.append(rom.u32(base + i * stride + offset))
                except DumpError:
                    values = []
                    break
            if len(values) != args.level_count or len(set(values)) != len(values):
                continue
            if not all(rom.in_rom(v) for v in values):
                continue
            span = max(values) - min(values)
            if min(values) - ROM_BASE > args.probe_window or span > args.probe_window:
                continue
            hits.append((stride, offset, min(values), max(values)))
    for stride, offset, lo, hi in hits:
        print(f"stride {stride:#x} offset {offset:#x}: {args.level_count} distinct "
              f"pointers in {lo:#010x}..{hi:#010x}")
    if not hits:
        print("no (stride, offset) candidate matched; widen --probe-window "
              "or check --descriptions-symbol / --level-count", file=sys.stderr)
        return 1
    return 0


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--rom", type=Path, default=REPO / "baserom/us.gba")
    p.add_argument("--map", type=Path, default=REPO / "build/us/rom.map",
                   help="linker map used to resolve payload pointers and table symbols")
    p.add_argument("--no-map", dest="map", action="store_const", const=None,
                   help="dump without a map: ROM pointers stay hex and are counted")
    p.add_argument("--data-dir", type=Path, default=REPO / "data",
                   help="tree holding data/<episode>-<stage>/metadata.s")
    p.add_argument("--out-dir", type=Path, help="write the dumped sources here")
    p.add_argument("--verify", action="store_true",
                   help="compare against --data-dir instead of writing")
    p.add_argument("--level", help="restrict to one level, e.g. 7-6")
    p.add_argument("--print", action="store_true", help="print sources to stdout")
    # ROM layout knobs (the beta/debug build reshapes these records)
    p.add_argument("--descriptions-symbol", default="LevelDescriptions")
    p.add_argument("--designs-symbol", default="LevelDesigns")
    p.add_argument("--descriptions-addr", type=lambda s: int(s, 0),
                   help="address of the level-description array (skips the map lookup)")
    p.add_argument("--designs-addr", type=lambda s: int(s, 0),
                   help="address of the level-design array (skips the map lookup)")
    p.add_argument("--desc-stride", type=lambda s: int(s, 0), default=0xD0)
    p.add_argument("--metadata-offset", type=lambda s: int(s, 0), default=0x2C)
    p.add_argument("--design-stride", type=lambda s: int(s, 0), default=0x84)
    p.add_argument("--geometry-offset", type=lambda s: int(s, 0), default=0x80)
    p.add_argument("--level-count", type=int, default=56)
    p.add_argument("--stages-per-episode", type=int, default=8)
    p.add_argument("--symbol-prefix", default="LineData")
    p.add_argument("--max-lines", type=int, default=4096)
    p.add_argument("--assembler", default=shutil.which("arm-none-eabi-as") or "arm-none-eabi-as")
    p.add_argument("--probe-stride", action="store_true",
                   help="fit --desc-stride/--metadata-offset empirically instead of dumping")
    p.add_argument("--probe-min-stride", type=lambda s: int(s, 0), default=0xA0)
    p.add_argument("--probe-max-stride", type=lambda s: int(s, 0), default=0x100)
    p.add_argument("--probe-window", type=lambda s: int(s, 0), default=0x40000,
                   help="how far into .text the metadata pointer column may reach")
    args = p.parse_args(argv)

    try:
        rom = Rom(args.rom)
        symbols = SymbolMap.load(args.map) if args.map else SymbolMap()
        if args.probe_stride:
            return probe_stride(rom, symbols, args)
        levels = collect_levels(rom, symbols, args)
    except DumpError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2

    if args.level:
        levels = [lvl for lvl in levels if lvl.dirname == args.level]
        if not levels:
            print(f"error: no such level {args.level}", file=sys.stderr)
            return 2

    try:
        if args.verify:
            return verify(levels, symbols, rom, args.data_dir, args.assembler)
        for lvl in levels:
            source = render(lvl, symbols, rom)
            if args.print:
                print(f"@ ==== {lvl.dirname} ({lvl.name}) ====")
                print(source)
            if args.out_dir:
                path = args.out_dir / lvl.dirname / "metadata.s"
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(source)
                print(f"wrote {path}: {lvl.table:#010x}, {lvl.line_count} slots, "
                      f"{len(lvl.records)} records, {lvl.unresolved} unresolved pointers")
        if not args.print and not args.out_dir:
            for lvl in levels:
                print(f"{lvl.dirname}: {lvl.name} at {lvl.table:#010x}, "
                      f"{lvl.line_count} slots, {len(lvl.records)} records")
    except DumpError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
