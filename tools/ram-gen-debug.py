#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Solve and emit the beta ROM's IWRAM layout as an `#if DEBUG` arm of src/ram.c.

The beta does not differ from the US build by a few pads: the delta map of its
IWRAM addresses is *non-monotone* (ranges shift, then un-shift, then shift
again), which no sequence of insertions can produce.  It is a different
definition order.  So this re-emits the same symbol SET in a different ORDER,
with explicit padding, under `#if DEBUG`.

Constraints
-----------
hard   Every IWRAM address pooled by an object that is currently byte-identical
       to the beta must keep its value -- moving it would regress a matching
       object.  166 of 219 objects match, pinning 655 addresses.
soft   Every symbol whose ROM references agree on a single delta must move by
       exactly that delta (133 symbols move, 184 stay).
noise  Symbols with contradictory references (both 0 and a shift) are ignored;
       those come from code that does not match the beta yet.
free   Symbols with no ROM-visible address may go anywhere that fits.

The hard and soft sets are disjoint -- 0 conflicts -- so the system is
satisfiable.  Sizes come from the compiled object's symbol table, not from
address gaps (a gap includes alignment padding and would produce a phantom
overlap at `_unk30000D6`).

    tools/ram-gen-debug.py [--dry-run]
"""

import re
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src/ram.c"
OBJ = ROOT / "build/debug/CMakeFiles/rom.dir/src/ram.c.o"
IWRAM_BASE = 0x3000000

BLOCK_RE = re.compile(r'^#if DEBUG\n.*?^#else\n(.*?)^#endif /\* DEBUG \*/\n', re.M | re.S)


def unwrap(text):
    prev = None
    while prev != text:
        prev = text
        text = BLOCK_RE.sub(lambda m: m.group(1), text)
    return text


def object_symbols():
    """name -> (offset, size) from the compiled ram.c object."""
    out = {}
    r = subprocess.run(["arm-none-eabi-nm", "-S", "--defined-only", str(OBJ)],
                       capture_output=True, text=True, check=True)
    for line in r.stdout.splitlines():
        f = line.split()
        # pad_debug_* exist only in a previously generated arm; they are
        # recomputed, so they must not be treated as real symbols.
        if len(f) == 4 and not f[3].startswith("pad_debug_"):
            out[f[3]] = (int(f[0], 16), int(f[1], 16))
    return out


def evidence():
    """IWRAM address -> single agreed delta (0 or a shift); noisy ones dropped."""
    a = (ROOT / "build/debug/rom.gba").read_bytes()
    b = (ROOT / "baserom/debug.gba").read_bytes()
    syms = {}
    for line in (ROOT / "build/debug/rom.map").read_text().splitlines():
        m = re.match(r'\s+0x0*([0-9a-fA-F]+)\s+([A-Za-z_][\w.]*)\s*$', line)
        if m:
            v = int(m.group(1), 16)
            if IWRAM_BASE <= v < 0x3008000:
                syms.setdefault(v, m.group(2).replace(".NON_MATCHING", ""))
    ev = {}
    for off in range(0, len(a) - 3, 4):
        ua = struct.unpack_from("<I", a, off)[0]
        if ua not in syms:
            continue
        if a[off:off + 4] == b[off:off + 4]:
            ev.setdefault(ua, set()).add(0)
        else:
            ub = struct.unpack_from("<I", b, off)[0]
            if IWRAM_BASE <= ub < 0x3008000:
                ev.setdefault(ua, set()).add(ub - ua)
    return {k: next(iter(v)) for k, v in ev.items() if len(v) == 1}, syms


# Symbols whose references disagree (both 0 and a shift) and which the evidence
# scan therefore left unmoved, but whose beta home is known from a pointer word
# that lands on a generated pad instead of a variable.
# Contradictory symbols (references disagree), pinned by an ABSOLUTE beta
# address rather than a delta: a delta would be applied relative to whatever
# the previous run produced, so it could never converge on a fixed target.
# Evidence: the beta's pointer word at that site, which currently lands on a
# generated pad instead of the variable.
# Keyed by NAME: the symbol's current address already reflects the last
# generated arm, so an address key would stop matching after the first run.
ABS_TARGET = {
    "_unk3000D00": 0x3000D50,   # src/layer.c sub_8058F60+0xf4, sub_8059B00+0x10c
}


def align_of(size):
    return 4 if size % 4 == 0 and size >= 4 else (2 if size % 2 == 0 and size >= 2 else 1)


def solve(objsyms, deltas):
    """[(name, offset, size)] in beta order, plus the required total span."""
    placed, free = [], []
    for name, (off, size) in objsyms.items():
        cur = IWRAM_BASE + off
        if name in ABS_TARGET:
            placed.append((name, ABS_TARGET[name] - IWRAM_BASE, size))
            continue
        d = deltas.get(cur)
        if d is None:
            free.append((name, off, size))
        else:
            placed.append((name, off + d, size))
    placed.sort(key=lambda t: t[1])
    for (n1, o1, s1), (n2, o2, _s2) in zip(placed, placed[1:]):
        if o1 + s1 > o2:
            raise SystemExit("unsatisfiable: %s@%#x+%#x overlaps %s@%#x"
                             % (n1, o1, s1, n2, o2))

    # Fill the gaps between constrained symbols with the free ones.
    free.sort(key=lambda t: -t[2])
    out, cur = [], 0
    for name, off, size in placed:
        while True:
            pick = None
            for i, (fn, _fo, fs) in enumerate(free):
                start = (cur + align_of(fs) - 1) & ~(align_of(fs) - 1)
                if start + fs <= off:
                    pick = i
                    break
            if pick is None:
                break
            fn, _fo, fs = free.pop(pick)
            start = (cur + align_of(fs) - 1) & ~(align_of(fs) - 1)
            out.append((fn, start, fs))
            cur = start + fs
        out.append((name, off, size))
        cur = off + size
    for fn, _fo, fs in free:                      # leftovers go after the end
        start = (cur + align_of(fs) - 1) & ~(align_of(fs) - 1)
        out.append((fn, start, fs))
        cur = start + fs
    return out, cur


def main(dry_run):
    objsyms = object_symbols()
    deltas, _syms = evidence()
    layout, span = solve(objsyms, deltas)

    text = unwrap(SRC.read_text())
    # Any type declared mid-file must be hoisted above the conditional, or the
    # DEBUG arm references it before its typedef.
    hoist = []
    def _take(m):
        hoist.append(m.group(0).rstrip("\n"))
        return ""
    text = re.sub(r'^typedef struct \w+ \{\n(?:.*\n)*?\} \w+;\n', _take, text, flags=re.M)
    decl = {}
    order = []
    for line in text.split("\n"):
        s = line.strip()
        if not s or s.startswith(("#", "//", "}", "typedef")) or ";" not in s:
            continue
        # A definition line is identified by the symbol it defines; the shapes
        # vary (`s32 x = 0;`, `void (*x)(void) = NULL;`, `unk8 x[4] = { 0 }; // c`).
        names = [w for w in re.findall(r'\b\w+\b', s) if w in objsyms]
        if len(names) == 1 and names[0] not in decl:
            decl[names[0]] = line
            order.append(names[0])
    missing = set(objsyms) - set(decl)
    if missing:
        raise SystemExit("no declaration found for: %s" % sorted(missing)[:10])

    arm = ["#if DEBUG",
           "/* Generated by tools/ram-gen-debug.py. The beta's IWRAM layout is a",
           " * different definition ORDER, not a padded version of this one: its",
           " * address deltas are non-monotone (e.g. 0x30005B0-0x30005FC sits at",
           " * delta 0 between two -0x10 ranges). Same symbol set as the #else arm;",
           " * only order and padding differ. Constrained placements are pinned by",
           " * literal-pool evidence, free ones fill the gaps. */"]
    cur = 0
    npad = 0
    for name, off, size in layout:
        if off > cur:
            arm.append("unk8 pad_debug_%07X[%#x] = { 0 };" % (IWRAM_BASE + cur, off - cur))
            npad += 1
        elif off < cur:
            raise SystemExit("placement regression at %s" % name)
        d = deltas.get(IWRAM_BASE + objsyms[name][0])
        note = ""
        if d:
            note = "  /* beta %+#x */" % d
        arm.append(decl[name] + note)
        cur = off + size
    arm.append("#else")

    first = text.index(decl[order[0]])
    head, body = text[:first], text[first:]
    if hoist:
        head = head.rstrip("\n") + "\n\n" + "\n\n".join(hoist) + "\n\n"
    new = head + "\n".join(arm) + "\n" + body.rstrip("\n") + "\n#endif /* DEBUG */\n"
    if not dry_run:
        SRC.write_text(new)
    print("ram.c debug arm: %d symbols, %d pads, span %#x (US span %#x)"
          % (len(layout), npad, span, max(o + s for o, s in objsyms.values())))
    print("  constrained=%d free=%d" % (sum(1 for n, _o, _s in layout
                                            if IWRAM_BASE + objsyms[n][0] in deltas),
                                        sum(1 for n, _o, _s in layout
                                            if IWRAM_BASE + objsyms[n][0] not in deltas)))
    print("  ram.c beta end = %#x -> ld `. = 0x%X` for the ram2 pin"
          % (IWRAM_BASE + span, (span + 0xF) & ~0xF))
    return 0


if __name__ == "__main__":
    sys.exit(main("--dry-run" in sys.argv))
