#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Emit debug-ROM variants of every per-level LineData metadata object.

The metadata run is a plain concatenation of `data/<level>/metadata.s.o(.text)`
sections (ld_script.ld), so a size change in one object cascades into all the
later ones.  That is why this converts the run *as a whole*, front to back:
each object is parsed from the beta at the address the previous objects'
**beta** sizes put it at, not at its current linked address.  Converting every
object at once makes the run's total equal the beta's by construction, so the
start of the following section (and therefore dataA) does not move.

Per level it writes data/debug/<level>/metadata.s as real macro source
(`global`, `.4byte NULL`/record labels, `linedata_<type>` objects with pointer
words resolved through build/debug/rom.map) and wraps the original:

    .if DEBUG
        .include "data/debug/<level>/metadata.s"
    .else
    ... US body ...
    .endif

For the three levels the user had hand-truncated (3-5, 7-5, 7-7) the current
body is first archived to data/debug/<level>/metadata-user-draft.s and the
`.else` arm is restored from `git show HEAD:data/<level>/metadata.s`.

    tools/metadata-gen-debug.py [--dry-run]
"""

import re
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from geometry import Geometry, ROM_BASE, geometry_sections  # noqa: E402
from linedata import LineData, LineDataError, symbol_table  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
USER_EDITED = {"3-5", "7-5", "7-7"}


def link_order():
    text = (ROOT / "ld_script.ld").read_text()
    return re.findall(r'data/([0-9-]+)/metadata\.s\.o\(\.text\)', text)


def run_start():
    pat = re.compile(r'^\s+\.text\s+0x0*([0-9a-fA-F]+)\s+0x[0-9a-fA-F]+\s+'
                     r'data/[0-9-]+/metadata\.s\.o\s*$')
    for line in (ROOT / "build/debug/rom.map").read_text().splitlines():
        m = pat.match(line)
        if m:
            return int(m.group(1), 16)
    raise SystemExit("no metadata .text section in build/debug/rom.map")


GLOBAL_RE = re.compile(r'^global ', re.M)


def body_start(text):
    """Offset of the first line-anchored `global` directive.

    Must be line-anchored: data/7-7/metadata.s opens with `.global off_8000281`,
    and a plain substring search cuts that line in half.
    """
    m = GLOBAL_RE.search(text)
    if not m:
        raise SystemExit("no `global` directive found")
    return m.start()


def us_body(level):
    """The pristine body of a metadata.s, from `global` to EOF, at HEAD."""
    text = subprocess.run(["git", "show", "HEAD:data/%s/metadata.s" % level],
                          cwd=ROOT, capture_output=True, text=True, check=True).stdout
    return text[body_start(text):].rstrip("\n") + "\n"


IF_RE = re.compile(r'^\.if DEBUG\n\s*\.include "data/debug/[^"]+"\n\.else\n(.*?)^\.endif\n',
                   re.M | re.S)


def unwrap(text):
    prev = None
    while prev != text:
        prev = text
        text = IF_RE.sub(lambda m: m.group(1), text)
    return text


def main(dry_run):
    beta = (ROOT / "baserom/debug.gba").read_bytes()
    mp = str(ROOT / "build/debug/rom.map")
    syms = symbol_table(mp)
    counts = {level: Geometry(beta, addr - ROM_BASE).n_lines
              for level, addr, _s in geometry_sections(mp)}

    addr = run_start()
    start = addr
    rows = []
    for level in link_order():
        n = counts.get(level)
        if n is None:
            print("STOP: %s has no sibling geometry" % level)
            return 2
        try:
            ld = LineData(beta, addr - ROM_BASE, n)
            size = ld.size()
            sym = "LineData" + "E%02dS%02d" % tuple(int(x) for x in level.split("-"))
            src = ld.render(sym, lambda a: syms.get(a))
        except LineDataError as e:
            print("STOP: %-5s at beta %#x: %s" % (level, addr, e))
            print("  bytes: %s" % beta[addr - ROM_BASE:addr - ROM_BASE + 0x20].hex(' '))
            return 2
        rows.append((level, addr, size, sym, src, n, len(ld.records)))
        addr += size

    total = addr - start
    print("metadata run: beta total %#x starting at %#x (ends %#x)" % (total, start, addr))

    if not dry_run:
        for level, _a, _sz, _sym, src, _n, _r in rows:
            dest = ROOT / "data/debug" / level / "metadata.s"
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text(src)

            f = ROOT / "data" / level / "metadata.s"
            text = unwrap(f.read_text())
            if level in USER_EDITED:
                draft = dest.parent / "metadata-user-draft.s"
                if not draft.exists():
                    draft.write_text(text[body_start(text):])
                body = us_body(level)
            else:
                body = text[body_start(text):].rstrip("\n") + "\n"
            head = text[:body_start(text)]
            f.write_text(head
                         + '.if DEBUG\n    .include "data/debug/%s/metadata.s"\n.else\n' % level
                         + body + ".endif\n")

    for level, a, size, _sym, _src, n, recs in rows:
        print("  %-5s beta %#09x size %#6x  slots=%-4d records=%d" % (level, a, size, n, recs))
    return 0


if __name__ == "__main__":
    sys.exit(main("--dry-run" in sys.argv))
