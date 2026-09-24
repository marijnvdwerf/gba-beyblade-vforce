    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/3-4/metadata.s"
.else
global LineDataE03S04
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
    .4byte LineDataE03S04_27
    .4byte LineDataE03S04_28
    .4byte LineDataE03S04_29
    .4byte LineDataE03S04_30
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

LineDataE03S04_27:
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

LineDataE03S04_28:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8233A18
    linedata_6 0xA23E
    linedata_18 0xA23E
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, 1024, 0
    linedata_7 0xA23E, 3, 2

LineDataE03S04_29:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1997
    linedata_18 0x1997
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1997, 3, 3

LineDataE03S04_30:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82325B0
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 99
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5
.endif
