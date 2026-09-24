    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/2-5/metadata.s"
.else
global LineDataE02S05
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
    .4byte LineDataE02S05_16
    .4byte LineDataE02S05_17
    .4byte NULL
    .4byte LineDataE02S05_19
    .4byte LineDataE02S05_20
    .4byte LineDataE02S05_21
    .4byte LineDataE02S05_22
    .4byte NULL
    .4byte NULL
    .4byte LineDataE02S05_25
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
    .4byte LineDataE02S05_45
    .4byte LineDataE02S05_46

LineDataE02S05_16:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B42
    linedata_18 0x0B42
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B42, 3, 2

LineDataE02S05_17:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B41
    linedata_18 0x0B41
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B41, 3, 2

LineDataE02S05_19:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0x700D
    linedata_18 0x700D
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0x700D, 3, 2

LineDataE02S05_20:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0x3213
    linedata_18 0x3213
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0x3213, 3, 2

LineDataE02S05_21:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 4273
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 1

LineDataE02S05_22:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 400
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 4273
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 1

LineDataE02S05_25:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 57
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5

LineDataE02S05_45:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0xCEE1
    linedata_18 0xCEE1
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0xCEE1, 3, 2

LineDataE02S05_46:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8238A5C
    linedata_6 0xCF07
    linedata_18 0xCF07
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, -1024, 0, 0
    linedata_7 0xCF07, 3, 2
.endif
