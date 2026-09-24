    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/4-6/metadata.s"
.else
global LineDataE04S06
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
    .4byte LineDataE04S06_20
    .4byte LineDataE04S06_21
    .4byte LineDataE04S06_22
    .4byte LineDataE04S06_23
    .4byte LineDataE04S06_24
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

LineDataE04S06_20:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 480
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 60661
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 2

LineDataE04S06_21:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 480
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16282
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 2

LineDataE04S06_22:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 21
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5

LineDataE04S06_23:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xDD47
    linedata_18 0xDD47
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 22
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xDD47, 3, 5

LineDataE04S06_24:
    .2byte 10
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 150
    linedata_1 0x3AB4, 900
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 33400
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 1
    linedata_1 0x37AE, 66
.endif
