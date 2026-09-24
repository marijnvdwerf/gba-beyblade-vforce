    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/2-8/metadata.s"
.else
global LineDataE02S08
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
    .4byte LineDataE02S08_13
    .4byte LineDataE02S08_14
    .4byte LineDataE02S08_15
    .4byte LineDataE02S08_16
    .4byte LineDataE02S08_17
    .4byte LineDataE02S08_18
    .4byte LineDataE02S08_19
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

LineDataE02S08_13:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82371A0
    linedata_6 0xDD47
    linedata_18 0xDD47
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 44080
    linedata_1 0x37AE, 79
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xDD47, 3, 5

LineDataE02S08_14:
    .2byte 11
    .align 2, 0
    linedata_2 0xD679, SpriteSheet_82325B0
    linedata_6 0xDD46
    linedata_18 0xDD46
    linedata_8 0x002D, 1, 2
    linedata_10 0xD679, 0, 960
    linedata_3 0x37AE, 44080
    linedata_1 0x37AE, 100
    linedata_13 0x002D, 0, 0x8C, 0x30, 0x00, 0x00, 0x00, 0x00, 0x00
    linedata_7 0xDD46, 3, 5

LineDataE02S08_15:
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

LineDataE02S08_16:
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

LineDataE02S08_17:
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

LineDataE02S08_18:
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

LineDataE02S08_19:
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
.endif
