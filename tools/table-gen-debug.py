#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Emit `.if DEBUG` arms for the pointer tables in asm/data9.s, data12.s, data8.s.

These files are hand-written word tables (LevelDescriptions, LevelDesigns,
RiderSpriteSheets, ...).  Their *layout* already matches the beta -- e.g.
LevelDescriptions sits at the beta's 0x080744E4 and its span is exactly
56 * 0xCC, the beta's reshaped stride, with the metadata pointer at +0x28 and
the language tables at +0x3C.  What differs is the *contents*: pointer words
that name assets, strings and metadata objects the beta arranges differently.

So this is diff-driven and symbol-granular.  For every top-level `global` region
whose linked bytes differ from the beta, it emits the beta's words verbatim as
a `.if DEBUG` arm, resolving each ROM-range word through build/debug/rom.map
(`Str_debug_*`, `Asset_debug_*`, `LineData*`, ... all resolve because the
earlier passes named them), and leaves the original text in the `.else` arm.

A word that points into ROM but resolves to no symbol stops the run for that
region, which is reported rather than guessed.

    tools/table-gen-debug.py asm/data9.s [--dry-run]
"""

import bisect
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ROM_BASE = 0x08000000

BLOCK_RE = re.compile(r'^\.if DEBUG\n.*?^\.else\n(.*?)^\.endif\n', re.M | re.S)
GLOBAL_RE = re.compile(r'^global (\S+)\s*$', re.M)


def unwrap(text):
    prev = None
    while prev != text:
        prev = text
        text = BLOCK_RE.sub(lambda m: m.group(1), text)
    return text


def section_of(obj):
    pat = re.compile(r'^\s+\.rodata\s+0x0*([0-9a-fA-F]+)\s+0x([0-9a-fA-F]+)\s+'
                     + re.escape(obj) + r'\s*$')
    for line in (ROOT / "build/debug/rom.map").read_text().splitlines():
        m = pat.match(line)
        if m and int(m.group(2), 16):
            return int(m.group(1), 16), int(m.group(2), 16)
    raise SystemExit("no .rodata for %s" % obj)


ROM_END = 0x08800000          # 8 MiB cart; values above this are not pointers


def symbol_table():
    by_addr, by_name, names_at = {}, {}, {}
    for line in (ROOT / "build/debug/rom.map").read_text().splitlines():
        m = re.match(r'\s+0x0*([0-9a-fA-F]+)\s+([A-Za-z_][\w.]*)\s*$', line)
        if m:
            name = m.group(2).replace(".NON_MATCHING", "")
            addr = int(m.group(1), 16)
            by_addr.setdefault(addr, name)
            by_name.setdefault(name, addr)
            names_at.setdefault(addr, [])
            if name not in names_at[addr]:
                names_at[addr].append(name)
    return by_addr, by_name, names_at


def regions(text, by_name):
    """[(symbol, addr, start, end)] for each top-level `global` block."""
    marks = list(GLOBAL_RE.finditer(text))
    out = []
    for i, m in enumerate(marks):
        end = marks[i + 1].start() if i + 1 < len(marks) else len(text)
        name = m.group(1)
        if name in by_name:
            out.append([name, by_name[name], m.start(), end])
    # Consecutive globals at the same address are aliases of one block.
    merged = []
    for r in out:
        if merged and merged[-1][1] == r[1]:
            merged[-1][3] = r[3]
        else:
            merged.append(r)
    return merged


ITEM = {".4byte": 4, ".word": 4, ".2byte": 2, ".short": 2, ".byte": 1}


def text_labels(region_text):
    """offset -> [label lines] parsed from the original region source.

    The linker map only lists exported symbols; these files also carry plain
    local labels (`_807C3AC:` in asm/data8.s) that references rely on, so the
    replaced text has to be scanned for them directly.
    """
    out, off = {}, 0
    for line in region_text.split("\n"):
        s = line.strip()
        if not s or s.startswith("@"):
            continue
        m = re.match(r'^(?:\.global\s+(\S+)|global\s+(\S+)|(\w+):)\s*$', s)
        if m:
            nm = m.group(1) or m.group(2) or m.group(3)
            kind = "global %s" % nm if (m.group(1) or m.group(2)) else "%s:" % nm
            out.setdefault(off, [])
            if kind not in out[off]:
                out[off].append(kind)
            continue
        d = s.split()[0]
        if d in ITEM:
            args = s[len(d):].split("@")[0]
            off += ITEM[d] * len([x for x in args.split(",") if x.strip()])
    return out


def main(argv):
    dry = "--dry-run" in argv
    rel = next(a for a in argv if not a.startswith("--"))
    by_addr, by_name, names_at = symbol_table()
    start, size = section_of(rel + ".o")
    sorted_addrs = sorted(by_addr)
    beta = (ROOT / "baserom/debug.gba").read_bytes()
    built = (ROOT / "build/debug/rom.gba").read_bytes()

    path = ROOT / rel
    raw = path.read_text()
    # Regions already carrying a DEBUG arm must keep one: once wrapped, the
    # build matches the beta there, so a diff-only test would unwrap it again
    # and the generator would oscillate instead of converging.
    already = set(re.findall(r'^\.if DEBUG\nglobal (\S+)', raw, re.M))
    text = unwrap(raw)
    regs = regions(text, by_name)
    regs = [r for r in regs if start <= r[1] < start + size]
    # region byte extent = up to the next region's address (or section end)
    for i, r in enumerate(regs):
        r.append(regs[i + 1][1] if i + 1 < len(regs) else start + size)

    out, wrapped, skipped, unresolved = [], 0, [], 0
    pos = 0
    for name, addr, s, e, end_addr in regs:
        o = addr - ROM_BASE
        n = end_addr - addr
        if built[o:o + n] == beta[o:o + n] and name not in already:
            continue
        if n % 4:
            skipped.append((name, "region size %#x is not word-aligned" % n))
            continue
        words = []
        bad = None
        for k in range(0, n, 4):
            v = struct.unpack_from("<I", beta, o + k)[0]
            if ROM_BASE <= v < ROM_END:
                sym = by_addr.get(v)
                if sym is not None:
                    words.append(sym)
                else:
                    # Interior pointer: spell it relative to the enclosing
                    # symbol, which is byte-exact and keeps the reference
                    # symbolic instead of hard-coding a linked address.
                    i = bisect.bisect_right(sorted_addrs, v) - 1
                    if i < 0 or v - sorted_addrs[i] > 0x10000:
                        bad = ("word at +%#x is %#x, which resolves to no symbol"
                               % (k, v))
                        break
                    base = sorted_addrs[i]
                    words.append("%s + %#x" % (by_addr[base], v - base))
            else:
                words.append("%d" % v)
        if bad:
            skipped.append((name, bad))
            unresolved += 1
            continue
        # Every label the replaced text defined must be redefined here, or
        # references to interior labels become undefined in the debug build.
        labels = text_labels(text[s:e])
        body = []
        run = []
        for k, w in enumerate(words):
            here = list(labels.get(4 * k, []))
            for nm in names_at.get(addr + 4 * k, []):
                if ("global %s" % nm) not in here and ("%s:" % nm) not in here:
                    here.append("global %s" % nm)
            if here:
                if run:
                    body.append("    .4byte " + ", ".join(run))
                    run = []
                body.extend(here)
            run.append(w)
            if len(run) == 4:
                body.append("    .4byte " + ", ".join(run))
                run = []
        if run:
            body.append("    .4byte " + ", ".join(run))
        out.append((s, e, "\n".join(body) + "\n"))
        wrapped += 1

    new, pos = [], 0
    for s, e, body in out:
        new.append(text[pos:s])
        new.append(".if DEBUG\n" + body + ".else\n"
                   + text[s:e].rstrip("\n") + "\n.endif\n\n")
        pos = e
    new.append(text[pos:])
    if not dry:
        path.write_text("".join(new))

    print("%s: %d regions, %d wrapped, %d skipped" % (rel, len(regs), wrapped, len(skipped)))
    for name, why in skipped:
        print("   SKIP %-24s %s" % (name, why))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
