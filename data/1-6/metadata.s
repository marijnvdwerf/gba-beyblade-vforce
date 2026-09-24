    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/1-6/metadata.s"
.else
global LineDataE01S06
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
    .4byte LineDataE01S06_10
    .4byte LineDataE01S06_11
    .4byte LineDataE01S06_12
    .4byte LineDataE01S06_13
    .4byte LineDataE01S06_14
    .4byte LineDataE01S06_15
    .4byte LineDataE01S06_16
    .4byte LineDataE01S06_17
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL

LineDataE01S06_10:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0x700D
    linedata_18 0x700D
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0x700D, 3, 2

LineDataE01S06_11:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0x3212
    linedata_18 0x3212
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0x3212, 3, 2

LineDataE01S06_12:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0x3213
    linedata_18 0x3213
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0x3213, 3, 2

LineDataE01S06_13:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82355DC
    linedata_6 0x3259
    linedata_18 0x3259
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 1024, 0, 0
    linedata_7 0x3259, 3, 2

LineDataE01S06_14:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82355DC
    linedata_6 0x3214
    linedata_18 0x3214
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 1024, 0, 0
    linedata_7 0x3214, 3, 2

LineDataE01S06_15:
    .2byte 10
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 60661
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 0
    linedata_1 0x05CF, 3

LineDataE01S06_16:
    .2byte 8
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 13052
    linedata_1 0xCF2C, 1024

LineDataE01S06_17:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82371A0
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 68
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5
.endif
