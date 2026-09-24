
	.global off_8000281
off_8000281:

    .include "asm/common.inc"

.if DEBUG
    .include "data/debug/7-7/metadata.s"
.else
global LineDataE07S07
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
    .4byte LineDataE07S07_14
    .4byte NULL

LineDataE07S07_14:
    .2byte 11
    .align 2, 0
    linedata_1 0xD368, 350
    linedata_1 0x6ACE, 8
    linedata_1 0x5BBE, 8
    linedata_1 0x215D, 100
    linedata_1 0x3AB4, 200
    linedata_1 0x505B, 1000
    linedata_1 0xD271, 0
    linedata_3 0x59C3, 27661
    linedata_1 0xCF2C, 1024
    linedata_1 0xF0F8, 1
    linedata_1 0x05CF, 3
.endif
