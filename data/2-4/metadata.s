    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/2-4/metadata.s"
.else
global LineDataE02S04
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte LineDataE02S04_20
    .4byte LineDataE02S04_21
    .4byte LineDataE02S04_22
    .4byte NULL
    .4byte LineDataE02S04_24
    .4byte LineDataE02S04_25
    .4byte LineDataE02S04_26
    .4byte LineDataE02S04_27
    .4byte LineDataE02S04_28
    .4byte LineDataE02S04_29
    .4byte LineDataE02S04_30
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL

LineDataE02S04_20:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B40
    linedata_18 0x0B40
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B40, 3, 2

LineDataE02S04_21:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B41
    linedata_18 0x0B41
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B41, 3, 2

LineDataE02S04_22:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B42
    linedata_18 0x0B42
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B42, 3, 2

LineDataE02S04_24:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 60661
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 3

LineDataE02S04_25:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16283
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 3

LineDataE02S04_26:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16284
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 3

LineDataE02S04_27:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16285
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 3

LineDataE02S04_28:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16287
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 2

LineDataE02S04_29:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16286
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 2

LineDataE02S04_30:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82325B0
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 91
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5
.endif
