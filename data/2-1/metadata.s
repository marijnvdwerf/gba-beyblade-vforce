    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/2-1/metadata.s"
.else
global LineDataE02S01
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
    .4byte LineDataE02S01_12
    .4byte LineDataE02S01_13
    .4byte LineDataE02S01_14
    .4byte LineDataE02S01_15
    .4byte LineDataE02S01_16
    .4byte LineDataE02S01_17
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

LineDataE02S01_12:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 57266
    linedata_1 0xCF2C, 900
    linedata_1 0xF0F8, 2

LineDataE02S01_13:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 53678
    linedata_1 0xCF2C, 900
    linedata_1 0xF0F8, 2

LineDataE02S01_14:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 35598
    linedata_1 0xCF2C, 900
    linedata_1 0xF0F8, 2

LineDataE02S01_15:
    .2byte 11
    .align 2, 0
    linedata_1 0xD368, 300
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 90
    linedata_1 0x3AB4, 300
    linedata_1 0x505B, 10
    linedata_3 0x59C3, 34002
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 1
    linedata_1 0x37AE, 74
    linedata_1 0x05CF, 0

LineDataE02S01_16:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82371A0
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 61
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5

LineDataE02S01_17:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xDD47
    linedata_18 0xDD47
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 7
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xDD47, 3, 5
.endif
