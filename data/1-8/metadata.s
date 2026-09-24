    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/1-8/metadata.s"
.else
global LineDataE01S08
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
    .4byte LineDataE01S08_14
    .4byte LineDataE01S08_15
    .4byte LineDataE01S08_16
    .4byte LineDataE01S08_17
    .4byte LineDataE01S08_18
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte NULL
    .4byte LineDataE01S08_27
    .4byte LineDataE01S08_28
    .4byte LineDataE01S08_29
    .4byte LineDataE01S08_30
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

LineDataE01S08_14:
    .2byte 8
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 600
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16282
    linedata_1 0xCF2C, 1024

LineDataE01S08_15:
    .2byte 8
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 600
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16283
    linedata_1 0xCF2C, 1024

LineDataE01S08_16:
    .2byte 8
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 600
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16284
    linedata_1 0xCF2C, 1024

LineDataE01S08_17:
    .2byte 8
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 600
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16285
    linedata_1 0xCF2C, 1024

LineDataE01S08_18:
    .2byte 8
    .align 2, 0
    linedata_1 0xD368, 256
    linedata_1 0x6ACE, 10
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 600
    linedata_1 0x505B, 1000
    linedata_3 0x59C3, 16286
    linedata_1 0xCF2C, 1024

LineDataE01S08_27:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82355DC
    linedata_6 0x4517
    linedata_18 0x4517
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 1024, 0, 0
    linedata_7 0x4517, 3, 2

LineDataE01S08_28:
    .2byte 8
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822BC50
    linedata_6 0xA23E
    linedata_18 0xA23E
    linedata_8 0x002D, 1, 0
    linedata_4 0xB396, 0, -1024, 0
    linedata_7 0xA23E, 3, 2

LineDataE01S08_29:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82325B0
    linedata_6 0xB9DE
    linedata_18 0xB9DE
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 44080
    linedata_1 0x37AE, 97
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xB9DE, 3, 5

LineDataE01S08_30:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_822D814
    linedata_6 0xDD47
    linedata_18 0xDD47
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 44080
    linedata_1 0x37AE, 59
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xDD47, 3, 5
.endif
