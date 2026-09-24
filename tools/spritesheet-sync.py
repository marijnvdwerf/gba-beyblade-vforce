#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Sync asm/dataA.s (and dataC.s) sprite sheets with the beta/debug ROM.

Walks the SpriteSheet_* symbols of an asm file in link order, compares the
bytes the debug build placed at each symbol's address against the beta ROM at
that *same* address, and reports/fixes the first mismatch:

  status   -- compare every sheet, print the first mismatch and a summary
  fix      -- additionally dump that first mismatching sheet out of the beta
              ROM (parsed with tools/spritesheet.py) into data/debug/ and wrap
              its .incbin in asm/dataA.s with .if DEBUG / .else / .endif

Because everything before the first mismatch is byte-aligned, the debug build's
link address for that sheet is authoritative for the beta ROM too.

``fix`` refuses to dump (exit 3) when the mismatch is structural rather than an
edited sheet, i.e. when the beta bytes at the address are byte-identical to a
*different* data/ asset, or when this entry's own US bytes still appear further
along in the beta.  Both mean the beta's entry list is reordered / has an
insertion or deletion, which needs new or omitted asm entries rather than a
re-dump; use tools/spritesheet-map.py to see the whole picture.

Usage:
    tools/spritesheet-sync.py status [asm/dataA.s]
    tools/spritesheet-sync.py fix    [asm/dataA.s]
"""

import hashlib
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from spritesheet import SpriteSheet, SpriteSheetError, parse_map, ROM_BASE  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
BETA = ROOT / "baserom/debug.gba"
BUILD_ROM = ROOT / "build/debug/rom.gba"
BUILD_MAP = ROOT / "build/debug/rom.map"

ENTRY_RE = re.compile(r'^global (SpriteSheet_\w+)\n(\s*)\.incbin "([^"]+)"\n', re.M)


def entries(asm_path):
    """Sheet entries active in a DEBUG build, in link order.

    Walks `.if DEBUG` / `.else` / `.endif` so it works both for the per-entry
    wrapping and for the single generated block of spritesheet-gen-debug.py.
    Returns (text, [(symbol, indent, incbin path, match, inside_conditional)]).
    """
    text = Path(asm_path).read_text()
    # offset -> whether that offset is live when DEBUG=1, and whether it is
    # inside any conditional at all
    import bisect
    stack = []                       # outer `live` for each open .if
    live, pos = True, 0
    offs, flags = [], []
    for line in text.splitlines(keepends=True):
        s = line.strip()
        if s == ".if DEBUG":
            stack.append(live)
            # DEBUG is 1 in a debug build, so the .if arm is taken
        elif s == ".else" and stack:
            live = stack[-1] and not live
        elif s == ".endif" and stack:
            live = stack.pop()
        offs.append(pos)
        flags.append((live, bool(stack)))
        pos += len(line)

    out = []
    for m in ENTRY_RE.finditer(text):
        live_here, inside = flags[bisect.bisect_right(offs, m.start()) - 1]
        if live_here:
            out.append((m.group(1), m.group(2), m.group(3), m, inside))
    return text, out


def compare(asm_path):
    beta = BETA.read_bytes()
    built = BUILD_ROM.read_bytes()
    syms = parse_map(BUILD_MAP, "SpriteSheet_")
    _text, ents = entries(asm_path)
    rows = []
    for name, _indent, incbin, _m, _w in ents:
        if name not in syms:
            raise SystemExit("symbol %s not in %s" % (name, BUILD_MAP))
        addr = syms[name]
        off = addr - ROM_BASE
        size = len(Path(ROOT / incbin).read_bytes())
        same = built[off:off + size] == beta[off:off + size]
        rows.append((name, addr, size, same, incbin))
    return rows


def cmd_status(asm_path):
    rows = compare(asm_path)
    first = next((r for r in rows if not r[3]), None)
    for name, addr, size, same, _ in rows:
        if not same:
            print("MISMATCH %s @ %#x (us size %#x)" % (name, addr, size))
    print("%d sheets, %d match, %d differ" % (
        len(rows), sum(r[3] for r in rows), sum(not r[3] for r in rows)))
    if first:
        name, addr, size, _, _ = first
        beta = BETA.read_bytes()
        try:
            sheet = SpriteSheet(beta, addr - ROM_BASE)
            print("first mismatch %s @ %#x: beta parse -> %s (us size %#x)"
                  % (name, addr, sheet.describe(), size))
        except SpriteSheetError as e:
            print("first mismatch %s @ %#x: BETA PARSE FAILED: %s" % (name, addr, e))
            print("  header: %s" % beta[addr - ROM_BASE:addr - ROM_BASE + 0x20].hex(' '))
            return 2
        return 1
    return 0


def cmd_fix(asm_path):
    rows = compare(asm_path)
    first = next((r for r in rows if not r[3]), None)
    if first is None:
        print("nothing to fix: all %d sheets match the beta ROM" % len(rows))
        return 0
    name, addr, us_size, _, incbin = first
    print("index %d of %d" % (rows.index(first), len(rows)))
    beta = BETA.read_bytes()
    try:
        sheet = SpriteSheet(beta, addr - ROM_BASE)
        size = sheet.size()
    except SpriteSheetError as e:
        print("BETA PARSE FAILED for %s @ %#x: %s" % (name, addr, e))
        print("  header: %s" % beta[addr - ROM_BASE:addr - ROM_BASE + 0x20].hex(' '))
        return 2
    if not (0 < size <= 1 << 20):
        print("insane size %#x for %s @ %#x" % (size, name, addr))
        return 2

    # Guard against mis-attribution: if the beta bytes at this address are
    # byte-for-byte some *other* existing asset, the sheet was not edited --
    # the beta's entry list is reordered / has an insertion or deletion, and
    # dumping here would just clone a neighbour under the wrong name.
    blob = sheet.bytes()
    h = hashlib.sha1(blob).hexdigest()
    for f in sorted((ROOT / "data").glob("*.bbsprites")):
        if f.stat().st_size == len(blob) and hashlib.sha1(f.read_bytes()).hexdigest() == h:
            if f.name != Path(incbin).name:
                print("STOP: beta bytes at %s (%#x) are identical to data/%s -- the "
                      "beta entry list is reordered or has an insertion/deletion here, "
                      "not an edited sheet. Run tools/spritesheet-map.py."
                      % (name, addr, f.name))
                return 3
            break

    # Second guard: if this entry's *own* US bytes still exist in the beta a
    # little further along, the beta has an extra entry inserted in front of
    # it (or the list is reordered) -- again not an edited sheet.
    us_blob = (ROOT / incbin).read_bytes()
    window = beta[addr - ROM_BASE:addr - ROM_BASE + 0x40000]
    at = window.find(us_blob[:0x20], 1)
    if at > 0 and window[at:at + len(us_blob)] == us_blob:
        print("STOP: the US bytes of %s are still present in the beta at %#x "
              "(%#x bytes later) -- the beta has an inserted/reordered entry here, "
              "not an edited sheet. Run tools/spritesheet-map.py."
              % (name, addr + at, at))
        return 3

    out = ROOT / "data/debug" / Path(incbin).name
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(sheet.bytes())
    rel = out.relative_to(ROOT).as_posix()

    text, ents = entries(asm_path)
    entry = next(e for e in ents if e[0] == name)
    if entry[4]:
        print("STOP: %s is inside a conditional block; regenerate with "
              "tools/spritesheet-gen-debug.py instead" % name)
        return 3
    m, indent = entry[3], entry[1]
    new = ('global %s\n.if DEBUG\n%s.incbin "%s"\n.else\n%s.incbin "%s"\n.endif\n'
           % (name, indent, rel, indent, incbin))
    Path(asm_path).write_text(text[:m.start()] + new + text[m.end():])
    print("%s @ %#x: us %#x -> beta %#x bytes (%s)  [%s]"
          % (name, addr, us_size, size, rel, sheet.describe()))
    return 1


def main(argv):
    if not argv:
        print(__doc__)
        return 2
    cmd = argv[0]
    asm = argv[1] if len(argv) > 1 else str(ROOT / "asm/dataA.s")
    if cmd == "status":
        return cmd_status(asm)
    if cmd == "fix":
        return cmd_fix(asm)
    print("unknown command %r" % cmd)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
