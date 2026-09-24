#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Map the beta ROM's dataA entry list against asm/dataA.s (US) order.

At every position: hash-match the beta bytes against every data/ file (any
size), which identifies unchanged-but-moved assets exactly; otherwise parse as
a sprite sheet and report it as novel content.  Finishes with a set-level diff
of the US entry list vs the beta's.
"""
import hashlib
import re
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, 'tools')
from spritesheet import SpriteSheet, SpriteSheetError, ROM_BASE

beta = Path('baserom/debug.gba').read_bytes()

by_size = defaultdict(dict)
for f in Path('data').rglob('*'):
    if f.is_file() and f.suffix in ('.bbsprites', '.gbapal', '.bbmap'):
        b = f.read_bytes()
        by_size[len(b)][hashlib.sha1(b).hexdigest()] = str(f.relative_to('data'))
sizes = sorted(by_size, reverse=True)

asm = Path('asm/dataA.s').read_text()
us_order = re.findall(r'^global (\S+)\n\s*\.incbin "data/([^"]+)"', asm, re.M)
us_names = [n for _s, n in us_order]
sym_of = {n: s for s, n in us_order}

START = 0x8219308
END = START + 0xde6e0
addr, i = START, 0
seen = []
while addr < END:
    off = addr - ROM_BASE
    hit = None
    for sz in sizes:
        h = hashlib.sha1(beta[off:off + sz]).hexdigest()
        if h in by_size[sz]:
            hit = (sz, by_size[sz][h])
            break
    if hit:
        us_idx = us_names.index(hit[1]) if hit[1] in us_names else -1
        print('%3d %08x %7x  = US[%3d] %s' % (i, addr, hit[0], us_idx, hit[1]))
        seen.append(hit[1])
        addr += hit[0]
    else:
        try:
            s = SpriteSheet(beta, off)
            print('%3d %08x %7x  ** NOVEL **  %s' % (i, addr, s.size(), s.describe()))
            addr += s.size()
        except SpriteSheetError as e:
            print('%3d %08x  STOP: %s' % (i, addr, e))
            print('     %s' % beta[off:off + 0x20].hex(' '))
            break
    i += 1
print('reached %08x (dataA .rodata ends %08x)' % (addr, END))

covered = set(seen)
print('\nUS entries in the walked prefix that never appear in the beta:')
for n in us_names[:us_names.index(seen[-1]) + 1 if seen else 0]:
    if n not in covered:
        print('  %-28s %s' % (sym_of[n], n))
