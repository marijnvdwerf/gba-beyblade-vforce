#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Generate the `.if DEBUG` arm of asm/dataA.s from the beta ROM's own layout.

The beta's dataA is not the US list with edited contents: it is a *reordered*
list with insertions, deletions and in-place edits.  So rather than patching
entries one by one, this walks the beta from dataA's start and emits the beta's
entry list verbatim, classifying each blob with tools/bbasset.py (sprite
sheets, tilemaps, LZ77 streams) plus positional handling for the two kinds that
have no header: palettes (fixed 0x200) and the 0x2C-byte inline `Unk_*` blocks.

At each address, in order:

  1. **identical-reuse** -- the bytes hash-match an existing dataA entry (an
     incbin file *or* an inline `.byte` block).  That entry is re-emitted
     verbatim under its US symbol so C references keep resolving.  Running this
     first is also the mis-attribution guard: a blob that is really an
     unchanged asset can never be dumped as if it were novel.  A repeat of an
     already-emitted symbol gets an `Asset_debug_<addr>` alias.
  2. **changed-in-place** -- the blob parses and *structurally fingerprints*
     the same as the US entry the cursor points at (frame count / dimensions /
     flags for sheets, grid + layout for tilemaps, output size for LZ77).  The
     fingerprint matters: without it the cursor happily labels a 32x32 map-only
     tilemap as an edited TileMap_DRights, which is 30x20 with 0x1d40 tile
     bytes.  Dumped to data/debug/<same file name>, keeps the US symbol.
  3. **novel** -- parses but does not correspond to the cursor's US entry.
     Dumped to data/debug/<kind>-<beta addr> with an `Asset_debug_<addr>` symbol.
  4. otherwise **stop** and report, rather than dumping garbage.

The generator is idempotent: it strips any block it previously wrote and
regenerates from the pristine US entry list.

US entries inside the replaced range that the beta never uses are simply not
defined; build the debug ROM and feed the linker's undefined errors into
undefined.txt.

    tools/bbasset-gen-debug.py [--dry-run]
"""

import hashlib
import re
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from bbasset import AssetError, PALETTE_SIZE, TileMap, classify  # noqa: E402
from spritesheet import ROM_BASE, SpriteSheet  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
# Upper bound for the "size an unmodelled blob by the distance to the next
# recognisable asset" rule. Beyond this the walk stops instead of guessing.
GAP_SCAN_MAX = 0x8000

# Files whose beta section is SHORTER than the US one: every US entry must go
# inside the .else arm, otherwise the unused tail is appended after .endif and
# lands in the debug ROM too.  (asm/data6.s: the beta's copy ends where
# asm/dataB.s begins, one entry early.)
COVER_ALL = {"asm/data6.s"}
INDENT = "    "


def section_of(obj):
    """(address, size) of an object's .rodata in the debug build's map."""
    pat = re.compile(r'^\s+\.rodata\s+0x0*([0-9a-fA-F]+)\s+0x([0-9a-fA-F]+)\s+'
                     + re.escape(obj) + r'\s*$')
    for line in (ROOT / "build/debug/rom.map").read_text().splitlines():
        m = pat.match(line)
        if m and int(m.group(2), 16):
            return int(m.group(1), 16), int(m.group(2), 16)
    raise SystemExit("no .rodata section for %s in build/debug/rom.map" % obj)

EXT = {"bbsprites": ".bbsprites", "bbmap": ".bbmap",
       "gbapal": ".gbapal", "lz77": ".bbsprites.lz77"}
STEM = {"bbsprites": "spritesheet", "bbmap": "tilemap",
        "gbapal": "palette", "lz77": "spritesheet"}

# Hand-bridged regions: beta content that none of the classifiers can size, so
# the address/size/symbol/file are stated explicitly.  Keeping them here (rather
# than in a hand-edited `.if DEBUG` block) is what makes regeneration
# idempotent -- `unwrap()` drops every previously written block, including any
# hand-written one, and the walk re-emits these from the table.
BRIDGES = [
    # 0x2C4120-0x2C57C4: legacy-layout pair. The "palette" is 0x74 of sparse
    # 4-colour-row records, and the sheet uses an older header with the fields
    # shifted +0x10, so neither TileMap/SpriteSheet nor the 0x200 palette rule
    # applies.  Sizes measured by hand.
    (0x82C4120, 0x74, "Pal_82CB828", "data/debug/palette-82cb828.bin"),
    (0x82C4194, 0x1630, "SpriteSheet_82CBA28", "data/debug/spritesheet-82cba28.bbsprites"),
]

BLOCK_RE = re.compile(r'^\.if DEBUG\n.*?^\.else\n(.*?)^\.endif\n', re.M | re.S)
ENTRY_RE = re.compile(r'^global (\S+)\n', re.M)


def unwrap(text):
    """Drop any previously generated `.if DEBUG` block, keeping the US arm."""
    prev = None
    while prev != text:
        prev = text
        text = BLOCK_RE.sub(lambda m: m.group(1), text)
    return text


def us_entries(text):
    """Every dataA entry in link order.

    Each is a dict with sym, path (None for inline `.byte` blocks), blob (the
    bytes it contributes) and the source span so inline blocks can be re-emitted
    verbatim.
    """
    marks = [m for m in ENTRY_RE.finditer(text)]
    out = []
    for i, m in enumerate(marks):
        end = marks[i + 1].start() if i + 1 < len(marks) else len(text)
        body = text[m.end():end]
        inc = re.search(r'\.incbin "data/([^"]+)"', body)
        if inc:
            path = inc.group(1)
            blob = (ROOT / "data" / path).read_bytes()
        else:
            path = None
            blob = bytes(int(v, 0) for line in body.splitlines()
                         if line.strip().startswith(".byte")
                         for v in line.split(".byte", 1)[1].split(","))
        out.append(dict(sym=m.group(1), path=path, blob=blob,
                        text=text[m.start():end].rstrip("\n") + "\n"))
    return out


def fingerprint(kind, blob, off=0):
    """Structural identity of an asset, ignoring its pixel/map payload."""
    if kind == "bbsprites":
        s = SpriteSheet(blob, off)
        return (s.frame_count, s.width, s.height, s.mode & 1, s.seq_count,
                s.flags, s.compressed)
    if kind == "bbmap":
        t = TileMap(blob, off)
        return (t.columns, t.rows, t.var14, t.color_mode, t.tile_bytes > 0)
    if kind == "lz77":
        return int.from_bytes(blob[off + 1:off + 4], "little")
    return None


def kind_of(path):
    if path is None:
        return "inline"
    if path.endswith(".bbsprites.lz77"):
        return "lz77"
    return {".bbsprites": "bbsprites", ".bbmap": "bbmap",
            ".gbapal": "gbapal"}.get(Path(path).suffix)


def main(dry_run, asm_rel="asm/dataA.s", cover_all=False):
    ASM = ROOT / asm_rel
    START, SIZE = section_of(asm_rel + ".o")
    beta = (ROOT / "baserom/debug.gba").read_bytes()
    text = unwrap(ASM.read_text())
    us = us_entries(text)

    pool = defaultdict(list)                 # hash -> [entry index]
    by_size = defaultdict(set)
    for i, e in enumerate(us):
        h = hashlib.sha1(e["blob"]).hexdigest()
        e["hash"] = h
        pool[h].append(i)
        by_size[len(e["blob"])].add(h)
    sizes = sorted(by_size, reverse=True)
    inline_size = next((len(e["blob"]) for e in us if e["path"] is None), None)

    def hash_hit(off):
        for sz in sizes:
            h = hashlib.sha1(beta[off:off + sz]).hexdigest()
            if h in by_size[sz]:
                return sz, h
        return None

    def parses(off):
        if hash_hit(off):
            return True
        try:
            classify(beta, off)
            return True
        except (AssetError, IndexError):
            return False

    def dump(name, blob):
        dest = ROOT / "data/debug" / name
        if not dry_run:
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(blob)
        return "data/debug/" + name

    out, dumped, emitted = [], [], set()
    addr, cursor, stop = START, 0, None

    def emit(sym, body, kind, idx=None):
        out.append(dict(sym=sym, text=body, kind=kind, us=idx))
        emitted.add(sym)

    def incbin(sym, path):
        return 'global %s\n%s.incbin "%s"\n' % (sym, INDENT, path)

    bridges = {a: (n, s, p) for a, n, s, p in BRIDGES}
    by_sym = {e["sym"]: i for i, e in enumerate(us)}

    while addr < START + SIZE:
        off = addr - ROM_BASE
        if addr in bridges:
            n, sym, path = bridges[addr]
            if (ROOT / path).stat().st_size != n:
                stop = "%#x: bridge file %s is not %#x bytes" % (addr, path, n)
                break
            emit(sym, incbin(sym, path), "bridge", by_sym.get(sym))
            cursor = max(cursor, by_sym.get(sym, cursor - 1) + 1)
            addr += n
            continue
        hit = hash_hit(off)
        if hit:
            sz, h = hit
            idx = next((i for i in pool[h] if us[i]["sym"] not in emitted), None)
            src = us[pool[h][0]]
            if idx is None:
                sym = "Asset_debug_%07X" % addr
                body = (incbin(sym, "data/" + src["path"]) if src["path"]
                        else re.sub(r'^global \S+', "global " + sym, src["text"], count=1, flags=re.M))
            else:
                sym = us[idx]["sym"]
                body = us[idx]["text"]
                cursor = max(cursor, idx + 1)
            emit(sym, body, "reuse", idx)
            addr += sz
            continue

        expect = us[cursor] if cursor < len(us) else None
        ekind = kind_of(expect["path"]) if expect else None

        # Headerless kinds: trust the cursor, but only if what follows parses.
        if ekind == "gbapal" and expect["sym"] not in emitted:
            n = PALETTE_SIZE
            # Several headerless blobs can sit back to back, so look ahead over
            # a few of them for the next thing that does parse.
            # In an all-palette section (asm/dataB.s) nothing downstream ever
            # parses structurally, so the section tail itself is the anchor:
            # accept when every remaining US entry is a palette too.
            tail_all_pal = (ekind == "gbapal"
                            and all(kind_of(e["path"]) == "gbapal" for e in us[cursor:]))
            ahead = n and (tail_all_pal or any(parses(off + j * n) for j in range(1, 9)))
            if ahead:
                name = (Path(expect["path"]).name if expect["path"]
                        else "unk-%07x.bin" % addr)
                blob = beta[off:off + n]
                emit(expect["sym"], incbin(expect["sym"], dump(name, blob)), "changed", cursor)
                dumped.append((expect["sym"], name, n,
                               "palette" if ekind == "gbapal" else "inline block"))
                cursor += 1
                addr += n
                continue

        # The beta's pairs are moved/absent relative to US, so the cursor is not
        # always on the palette that actually sits here.  Fall back to a novel
        # 0x200 palette -- but only when a later block genuinely parses, so a
        # 0x200 run that matches nothing and leads nowhere stops the walk
        # instead of being silently swallowed.
        try:
            classify(beta, off)
            parses_here = True
        except (AssetError, IndexError):
            parses_here = False
        if not parses_here and any(parses(off + j * PALETTE_SIZE) for j in range(1, 9)):
            sym = "Asset_debug_%07X" % addr
            name = "palette-%07x.gbapal" % addr
            blob = beta[off:off + PALETTE_SIZE]
            emit(sym, incbin(sym, dump(name, blob)), "novel")
            dumped.append((sym, name, PALETTE_SIZE, "palette (novel/moved)"))
            addr += PALETTE_SIZE
            continue

        # Variable-length inline `Unk_*` blocks (asm/dataC.s) sit between
        # tilemaps and carry no header, so their size is the *gap* to the next
        # blob that parses or hash-matches.  Bounded scan: if nothing parses
        # within GAP_SCAN_MAX the walk stops instead of swallowing an unknown region.
        if not parses_here:
            gap = next((k for k in range(4, GAP_SCAN_MAX + 4, 4) if parses(off + k)), None)
            if gap:
                blob = beta[off:off + gap]
                if ekind == "inline" and expect["sym"] not in emitted:
                    sym, name = expect["sym"], "unk-%07x.bin" % addr
                    cursor += 1
                    cls = "changed"
                else:
                    sym, name = "Asset_debug_%07X" % addr, "unk-%07x.bin" % addr
                    cls = "novel"
                emit(sym, incbin(sym, dump(name, blob)), cls)
                dumped.append((sym, name, gap, "inline block (%s)" % cls))
                addr += gap
                continue

        try:
            kind, size, obj = classify(beta, off)
        except (AssetError, IndexError) as e:
            stop = "%#x: %s (US cursor at %s %s)" % (
                addr, e, expect["sym"] if expect else "-",
                (expect["path"] or "inline") if expect else "")
            break
        blob = beta[off:off + size]

        same = False
        if expect and ekind == kind and expect["sym"] not in emitted:
            try:
                same = fingerprint(kind, beta, off) == fingerprint(kind, expect["blob"])
            except Exception:
                same = False

        if same:
            name = Path(expect["path"]).name
            emit(expect["sym"], incbin(expect["sym"], dump(name, blob)), "changed", cursor)
            dumped.append((expect["sym"], name, size,
                           (obj.describe() if obj else "lz77 stream") + " (changed in place)"))
            cursor += 1
        else:
            sym = "Asset_debug_%07X" % addr
            name = "%s-%07x%s" % (STEM[kind], addr, EXT[kind])
            emit(sym, incbin(sym, dump(name, blob)), "novel")
            dumped.append((sym, name, size,
                           (obj.describe() if obj else "lz77 stream") + " (novel)"))
        addr += size

    covered_idx = {r["us"] for r in out if r["us"] is not None}
    # cover_all: put *every* US entry in the .else arm, so entries the beta
    # does not use disappear from the debug build instead of being appended
    # after the .endif.  Needed when the beta's section is shorter than the
    # US one (asm/data6.s: the beta's copy ends where asm/dataB.s begins).
    last = (len(us) - 1) if cover_all else (max(covered_idx) if covered_idx else 0)

    arm = [".if DEBUG"]
    arm += [r["text"] for r in out]
    arm.append(".else\n")
    arm += [us[i]["text"] for i in range(last + 1)]
    arm.append(".endif\n")
    block = "\n".join(s.rstrip("\n") for s in arm) + "\n"

    start = text.index("global " + us[0]["sym"])
    tail_from = text.index(us[last]["text"]) + len(us[last]["text"])
    new = text[:start] + block + "\n" + text[tail_from:].lstrip("\n")
    if not dry_run:
        ASM.write_text(new)

    kinds = defaultdict(int)
    for r in out:
        kinds[r["kind"]] += 1
    print("%s: walked to %#x (%+#x into the section); stop: %s"
          % (asm_rel, addr, addr - START, stop or "end of range"))
    print("debug arm: %d entries (US arm: %d)  reuse=%d changed=%d novel=%d"
          % (len(out), last + 1, kinds["reuse"], kinds["changed"], kinds["novel"]))
    print("\ndumped %d files to data/debug/:" % len(dumped))
    for sym, name, size, desc in dumped:
        print("  %-26s %-36s %#8x  %s" % (sym, name, size, desc))
    missing = [us[i] for i in range(last + 1) if i not in covered_idx]
    print("\n%d US entries dropped from the debug arm:" % len(missing))
    for e in missing:
        print("  %-26s %s" % (e["sym"], e["path"] or "(inline .byte block)"))


if __name__ == "__main__":
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    main("--dry-run" in sys.argv, args[0] if args else "asm/dataA.s",
         "--cover-all" in sys.argv or (args[0] if args else "asm/dataA.s") in COVER_ALL)
