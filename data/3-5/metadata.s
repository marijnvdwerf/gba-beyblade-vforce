    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/3-5/metadata.s"
.else
global LineDataE03S05
    .rept   0x8C
    .byte   0
    .endr
.endif
