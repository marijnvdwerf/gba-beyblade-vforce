    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/6-7/metadata.s"
.else
global LineDataE06S07
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte LineDataE06S07_6
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte LineDataE06S07_16
    .4byte LineDataE06S07_17
    .4byte LineDataE06S07_18
    .4byte LineDataE06S07_19
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL

LineDataE06S07_6:
    .2byte 11
    .align 2, 0
    linedata_1 0xD368, 210
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 9
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 20000
    linedata_1 0x505B, 1000
    linedata_1 0xD271, 0
    linedata_3 0x59C3, 27661
    linedata_1 0xCF2C, 1024
    linedata_1 0x05CF, 9
    linedata_1 0xF0F8, 1

LineDataE06S07_16:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1997
    linedata_18 0x1997
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1997, 3, 3

LineDataE06S07_17:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1998
    linedata_18 0x1998
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1998, 3, 3

LineDataE06S07_18:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1999
    linedata_18 0x1999
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1999, 3, 3

LineDataE06S07_19:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x199A
    linedata_18 0x199A
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x199A, 3, 3
.endif
