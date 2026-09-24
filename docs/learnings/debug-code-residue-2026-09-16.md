# Debug ROM: remaining code residue after the struct fixes (2026-09-16)

The debug build's code residue went 162 -> 57 bytes by fixing three *structural*
root causes rather than individual instructions. The 57 bytes below are what is
left; each entry records the observed bytes and the best hypothesis, so nobody
has to re-derive them.

## Fixed (root causes, for reference)

- `LevelDescription` is **0xCC** in the beta, not 0xD0: the 0x0C word is gone and
  every later field sits 4 lower. Proof: `getLevelMetadata` loads `+0x28`
  (`ldr r0,[r0,#0x28]`) where the US build loads `+0x2C`, and `asm/data9.s`'s
  `LevelDescriptions` spans exactly `56 * 0xCC`. Fixed in `src/common.h`
  (`SizeCheck` now 0xCC). Cleared levelselect, gamestate and part of gameinit.
- `GameData` is **4 bytes shorter before `PolyTable unkB88`**: every field from
  0xB88 onward sits 4 lower (0xB88->0xB84, 0xC26->0xC22, 0x13FC->0x13F8,
  0x161C->0x1618, ...). Fixed by `padB5C[0x2C] -> [0x28]` in `src/ram.h`.
  One line; cleared nine objects (hud, levelhud, collectable, event, collision,
  gameloop, ai partly, frontend, tutorial partly).
  **Note:** field *names* still spell the US offsets and are now off by 4 from
  0xB88 up. Renaming was deliberately not done (large ripple, no behavioural
  gain).
- The shadow font sheet the C code calls `SpriteSheet_82B05EC` is, in the beta,
  the 150-frame 8x8 sheet at `0x082AB330`. Expressed as an extra `global
  SpriteSheet_82B05EC` alias on `Asset_debug_82AB330` in `asm/dataA.s`'s DEBUG
  arm (and its `undefined.txt` line dropped), so no C source needed editing.
  Cleared credits, tutorial and 3 festate sites.

## Left differing

### src/rider.c (32 bytes) and src/riderstate.c (3) -- RiderBase is 4 bytes shorter
**Identified (2026-09-16, second pass).** These are NOT sprite indices. Every
site is a `movs rN,#imm; lsls rN,rN,#2` pair, i.e. a *struct field offset* of
`imm * 4`, and they are all `RiderBase` fields:

    #0x8e -> 0x238  Actor unk238          #0xbf -> 0x2FC  Actor unk2FC
    #0xf3 -> 0x3CC  unk3CC                #0xbc -> 0x2F0  unk238.unkB8
    #0xed -> 0x3B4  unk2FC.unkB8          #0xfa/#0xfb/#0xba likewise

The beta has each exactly 4 lower (0x238->0x234, 0x2FC->0x2F8, 0x3CC->0x3C8),
and the Actor-to-Actor distance is 0xC4 in both, so `Actor` itself is unchanged:
**the beta's RiderBase drops one 4-byte word before 0x234**, exactly like the
GameData and LevelDescription findings.

Two candidate removals were tried and both fail to compile:
`unk32 unk234` is used by `src/riderphysics.c` (x3), `src/gameinit.c` and
`src/hud.c`; `unk16 unk230 + pad232[2]` is used by `src/riderphysics.c` (x6).
`riderphysics.c` and `hud.c` currently match the beta **byte for byte**, so
whatever the beta did preserves those accesses -- the word removed is not simply
either of those two fields. Resolving this needs someone who knows what
`unk230`/`unk234` are; the payoff is all 35 bytes at once.

### (superseded) original guess
32 single-byte sites in `renderRider`, plus 3 in `sub_805000C` / `sub_80501F8`.
All are `movs rN, #imm` immediates that are **exactly 1 lower** in the beta:

    renderRider+0x0e  movs r0,#0x8e -> #0x8d      +0x14  movs r1,#0xbf -> #0xbe
    renderRider+0x1c  movs r2,#0xf3 -> #0xf2      +0x2c  movs r3,#0xbc -> #0xbb
    renderRider+0x40  movs r0,#0xed -> #0xec      +0x54  movs r1,#0xfa -> #0xf9
    renderRider+0x62  movs r2,#0xfb -> #0xfa      +0x6e  movs r3,#0xba -> #0xb9
    riderstate sub_805000C+0x28  #0xf3 -> #0xf2
    riderstate sub_80501F8+0x04  #0x8e -> #0x8d   +0x46  #0xf3 -> #0xf2

Hypothesis: a single shared base index (sprite/tile/palette slot) that the beta
numbers one lower, e.g. a `#define` or an enum's first member. The surrounding
`lsls rN,rN,#N` scaling is byte-identical, so only the base changed, not the
arithmetic. Finding that one constant should clear all 35 bytes at once; it was
not obvious from `renderRider`'s source in the probes taken.

### src/festate.c (8 bytes)
- `sub_8043DB8+0x160`: `Str_debug_86F9834` -> `Str_debug_86F9D4C`. A different
  string literal at that call site.
- `sub_8046500+0xf4`: sheet pointer -> `Asset_debug_8237DA4` (the beta's novel
  2-frame 16x16 sheet). Same class as the `SpriteSheet_82B05EC` alias above and
  probably fixable the same way once the right source symbol is identified.
- `sub_8043A0C+0x2e`: `cmp r2,#0x7c` -> `#0x3c`.
- `sub_8043F40+0x12`: `adds r5,#0x12` -> `#0x18`.
- `sub_8044ED4+0x11c` / `+0x130`: `ldr r1,[sp,#0x10]` and `[sp,#0x14]` are
  **swapped** between the two sites. The obvious source fix -- swapping `value`
  and `difference` between the `showNumber_2` and `showNumber` calls in the
  `case 0:` block -- was tried and **reverted**: it changes the object's size
  (the compiler reallocates the stack slots), which shifts the whole ROM from
  crt0 onward. The beta's difference is in the order the two values are
  *computed/stored*, not in the call arguments.

### src/layer.c -- FIXED
`tools/ram-gen-debug.py` now supports `ABS_TARGET`, a name-keyed map of
*absolute* beta addresses for the contradictory symbols. Keying by name matters:
the symbol's address already reflects the previous generated arm, so an
address-keyed or delta-based override can never converge. `_unk3000D00` is
pinned to `0x3000D50` and layer.c is clean.

### (superseded) src/layer.c (4 bytes)
`sub_8058F60+0xf4` and `sub_8059B00+0x10c` load `0x03000D50`; our `_unk3000D00`
sits at `0x03000D00`. That symbol is one of the 13 with *contradictory*
references (some say delta 0, some +0x50), so `tools/ram-gen-debug.py` left it
unmoved. Forcing it via an `OVERRIDE` table was tried and reverted: the solver's
deltas are relative to the *current* build, so an override moves the symbol
relative to wherever the previous run put it rather than to an absolute target.
Fixing this properly means giving the solver absolute beta targets for the
contradictory symbols, not deltas.

The same shape affects two `asm/data3.s` table words (`_unk3005E00` wants
`0x3005EA0`, `_unk3005E20` wants `0x3005E70`).

### Remaining singles
- `src/beyblade.c` (3): `sub_8057094+0x14` pointer -> `Asset_debug_834C100`.
- `src/menuobject.c` (2): `strb` immediate offsets 8 higher in the beta
  (`sub_8043370+0x170`, `sub_8043558+0xa4`).
- `src/ai.c` (2): two `deallocateAiManagement` constants 4 lower -- looks like a
  second, smaller struct with the same treatment `GameData` needed.
- `src/transition.c`: **FIXED** -- `if (_unk30000E0 <= 4)` is `<= 5` in the beta
  (`cmp r0,#4` -> `cmp r0,#5`).
- `src/gameinit.c` (1), `src/effects.c` (1): single constants (`0x0c8c`->`0x0c88`,
  `0x10fa`->`0x10fe`).

## Third pass (2026-09-16) -- singles cleared, 55 -> 43 bytes

Fixed, with the beta change in each case:

- **`src/beyblade.c`** -- `sub_8057094`'s fallback sheet. The beta uses the blob
  at `0x0834C100`; expressed as a `global SpriteSheet_836087C` alias on
  `Asset_debug_834C100` in `asm/data7.s` (undefined.txt line dropped).
- **`src/ai.c`** -- `deallocateAiManagement` is `INCLUDE_ASM`; its two literal
  constants are GameData offsets and follow the GameData shrink:
  `0xcbc -> 0xcb8`, `0xddc -> 0xdd8` in
  `asm/dump/804a388-tutorial/80577a0-deallocateAiManagement.s`.
- **`src/gameinit.c`** -- same thing in `asm/dump/804a388-tutorial/80539c4.s`:
  `0xc8c -> 0xc88`.
- **`src/menuobject.c`** -- both table pointers are **8 bytes further in** in the
  beta (`&_8068840 + 8`, `_8068868 + 8`). Written as explicit byte-offset casts.
- **`src/effects.c`** -- `sub_80556C4` zeroes the field at `+0x7E`, not `+0x7A`:
  `_gameData->projectileSystem.unk7C.parts.unk7E = 0;`.
- **`src/festate.c`** -- the `case 8:` guard is `arg2 > 0x3C`, not `> 0x7C`
  (first of the two identical-looking sites only); and `sub_8046500`'s sheet is
  the beta's `Asset_debug_8237DA4`, aliased as `SpriteSheet_823BF04` in
  `asm/dataA.s`.

### Size-change trap, hit twice

Two edits produced the *correct byte* at the target site but changed the
object's size, shifting the whole ROM from crt0 on (43 bytes became ~5.5 MB).
Both were reverted:

1. festate's `showNumber_2`/`showNumber` argument swap (documented above).
2. festate line 281 `(arg2 >> 8) + 0x12 -> + 0x18`. There are **four** identical
   `(arg2 >> 8) + 0x12` expressions in that function and agbcc computes the value
   once and reuses it; changing only the first forces a second computation and
   adds an instruction. The beta's version presumably differs in how the four
   sites are grouped, not in a single constant.

**Always re-check ROM-wide size after a code edit, not just the target byte.**

### Left (43 bytes, 3 objects)
`src/rider.c` 32 + `src/riderstate.c` 3 -- the RiderBase 4-byte shrink, parked
for the user (see above). `src/festate.c` 5 -- the two swapped stack slots and
the `+0x12` grouping, both blocked by the size-change trap, plus one string pool
word (`Str_debug_86F9834 -> Str_debug_86F9D4C`, a different string literal at
`sub_8043DB8+0x160`).

