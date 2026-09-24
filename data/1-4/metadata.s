    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/1-4/metadata.s"
.else
global LineDataE01S04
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
    .4byte LineDataE01S04_12
    .4byte LineDataE01S04_13
    .4byte LineDataE01S04_14
    .4byte LineDataE01S04_15
    .4byte LineDataE01S04_16
    .4byte NULL
    .4byte LineDataE01S04_18
    .4byte LineDataE01S04_19
    .4byte LineDataE01S04_20
    .4byte LineDataE01S04_21
    .4byte LineDataE01S04_22
    .4byte LineDataE01S04_23
    .4byte LineDataE01S04_24
    .4byte LineDataE01S04_25
    .4byte LineDataE01S04_26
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

LineDataE01S04_12:
    .2byte 6
    .align 2, 0
    linedata_6 0x28E6
    linedata_18 0x28E6
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0x28E6, 2, 1

LineDataE01S04_13:
    .2byte 3
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822EC7C
    linedata_2 0xFB93, SpriteSheet_8238608
    linedata_4 0xFB93, -64, 16, 0

LineDataE01S04_14:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822EC7C
    linedata_2 0xFB93, SpriteSheet_822F00C
    linedata_4 0xFB93, 0, 16, 0
    linedata_1 0xBF84, 60
    linedata_11 0xD679, 0x00, 0x00, 0x00, 0x00
    linedata_18 0x28E6
    linedata_5 0xA6B3, 0, 128, 0
    linedata_7 0x28E6, 6, 1

LineDataE01S04_15:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822F4E0
    linedata_2 0xFB93, SpriteSheet_822F830
    linedata_4 0xFB93, 0, 16, 0
    linedata_1 0xBF84, 60
    linedata_11 0xD679, 0x00, 0x00, 0x00, 0x00
    linedata_18 0x28E6
    linedata_5 0xA6B3, 0, 128, 0
    linedata_7 0x28E6, 6, 1

LineDataE01S04_16:
    .2byte 3
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822FEC4
    linedata_2 0xFB93, SpriteSheet_8230398
    linedata_4 0xFB93, -64, 16, 0

LineDataE01S04_18:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1997
    linedata_18 0x1997
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1997, 3, 3

LineDataE01S04_19:
    .2byte 4
    .align 2, 0
    linedata_6 0x9980
    linedata_18 0x9980
    linedata_1 0x8CEC, 9
    linedata_7 0x9980, 2, 1

LineDataE01S04_20:
    .2byte 4
    .align 2, 0
    linedata_6 0xE4C5
    linedata_18 0xE4C5
    linedata_1 0x8CEC, 10
    linedata_7 0xE4C5, 2, 1

LineDataE01S04_21:
    .2byte 4
    .align 2, 0
    linedata_6 0xE4C6
    linedata_18 0xE4C6
    linedata_1 0x8CEC, 11
    linedata_7 0xE4C6, 2, 1

LineDataE01S04_22:
    .2byte 10
    .align 2, 0
    linedata_1 0xD368, 480
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 60661
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 3
    linedata_1 0x37AE, 10

LineDataE01S04_23:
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
    linedata_1 0xF0F8, 3

LineDataE01S04_24:
    .2byte 9
    .align 2, 0
    linedata_1 0xD368, 480
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 0
    linedata_1 0x3AB4, 60
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16283
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 3

LineDataE01S04_25:
    .2byte 9
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_8227CEC
    linedata_6 0x1998
    linedata_18 0x1998
    linedata_8 0x002D, 1, 2
    linedata_13 0x002D, 0, 0x00, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_1 0x2A39, 0
    linedata_7 0x1998, 3, 3

LineDataE01S04_26:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82371A0
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 15360
    linedata_1 0x37AE, 71
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5
.endif
