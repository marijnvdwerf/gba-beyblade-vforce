    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/1-3/metadata.s"
.else
global LineDataE01S03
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
    .4byte LineDataE01S03_14
    .4byte LineDataE01S03_15
    .4byte LineDataE01S03_16
    .4byte NULL
    .4byte LineDataE01S03_18
    .4byte LineDataE01S03_19
    .4byte LineDataE01S03_20
    .4byte LineDataE01S03_21
    .4byte LineDataE01S03_22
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

LineDataE01S03_14:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B40
    linedata_18 0x0B40
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B40, 3, 2

LineDataE01S03_15:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B42
    linedata_18 0x0B42
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B42, 3, 2

LineDataE01S03_16:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82309EC
    linedata_6 0x0B41
    linedata_18 0x0B41
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 0, 900
    linedata_7 0x0B41, 3, 2

LineDataE01S03_18:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1998
    linedata_18 0x1998
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1998, 3, 3

LineDataE01S03_19:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1997
    linedata_18 0x1997
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1997, 3, 3

LineDataE01S03_20:
    .2byte 4
    .align 2, 0
    linedata_6 0x2FB1
    linedata_18 0x2FB1
    linedata_1 0x8CEC, 7
    linedata_7 0x2FB1, 2, 1

LineDataE01S03_21:
    .2byte 4
    .align 2, 0
    linedata_6 0x2FB2
    linedata_18 0x2FB2
    linedata_1 0x8CEC, 8
    linedata_7 0x2FB2, 2, 1

LineDataE01S03_22:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 30
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5
.endif
