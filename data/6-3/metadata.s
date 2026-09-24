    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/6-3/metadata.s"
.else
global LineDataE06S03
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte LineDataE06S03_5
    .4byte LineDataE06S03_6
    .4byte LineDataE06S03_7
    .4byte LineDataE06S03_8
    .4byte LineDataE06S03_9
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte LineDataE06S03_14
    .4byte LineDataE06S03_15
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL

LineDataE06S03_5:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B42
    linedata_18 0x0B42
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B42, 3, 2

LineDataE06S03_6:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B41
    linedata_18 0x0B41
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B41, 3, 2

LineDataE06S03_7:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B43
    linedata_18 0x0B43
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B43, 3, 2

LineDataE06S03_8:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1998
    linedata_18 0x1998
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1998, 3, 3

LineDataE06S03_9:
    .2byte 11
    .align 2, 0
    linedata_1 0xD368, 190
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 10
    linedata_1 0x215D, 200
    linedata_1 0x3AB4, 100
    linedata_1 0x505B, 1000
    linedata_1 0xD271, 0
    linedata_3 0x59C3, 16284
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 1
    linedata_1 0x05CF, 12

LineDataE06S03_14:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xFB9B
    linedata_18 0xFB9B
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 12
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xFB9B, 3, 5

LineDataE06S03_15:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0xA096
    linedata_18 0xA096
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0xA096, 3, 2
.endif
