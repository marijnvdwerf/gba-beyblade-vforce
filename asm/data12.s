    .include "asm/common.inc"

    .section .rodata

_8067D3C:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E664
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806892C

.if DEBUG
global Credits
    .4byte Str_86FCD28, 1048576, 14, Str_86FCD1C
    .4byte 655360, 15, 0, 0
    .4byte 0, Str_86FCD10, 1048576, 14
    .4byte Str_86FCD00, 655360, 15, Str_86FCCEC
    .4byte 655360, 15, Str_86FCCDC, 655360
    .4byte 15, 0, 0, 0
    .4byte Str_86FCCD4, 1048576, 14, Str_86FCCC4
    .4byte 655360, 15, 0, 0
    .4byte 0, Str_86FCCB8, 1048576, 14
    .4byte Str_86FCCA8, 655360, 15, 0
    .4byte 0, 0, Str_86FCC98, 1048576
    .4byte 14, Str_86FCC80, 655360, 15
    .4byte Str_86FCC8C, 655360, 15, Str_debug_86F96D4
    .4byte 655360, 15, 0, 0
    .4byte 0, Str_86FCE40, 1048576, 14
    .4byte Str_86FCCC4, 655360, 15, 0
    .4byte 0, 0, Str_86FCC48, 1048576
    .4byte 14, Str_86FCD00, 655360, 15
    .4byte 0, 0, 0, Str_86FCC34
    .4byte 1048576, 14, Str_86FCC8C, 655360
    .4byte 15, 0, 0, 0
    .4byte Str_86FC990, 1048576, 14, Str_86FC984
    .4byte 655360, 15, Str_86FC96C, 655360
    .4byte 15, Str_86FC960, 655360, 15
    .4byte Str_86FC954, 655360, 15, Str_86FC948
    .4byte 655360, 15, Str_86FC938, 655360
    .4byte 15, 0, 0, 0
    .4byte 0, 1, 0
global _80685E0
_80685E0:
    .4byte 1573120, 1573120, FontStyle_806890C, Str_86FCF20
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .4byte 160, 0, 0, 3670272
    .4byte 3670272, FontStyle_80688B8, Str_86FCF20, Str_86FCF20
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, 160
    .4byte 0, 0, 4718848, 4718848
    .4byte FontStyle_80688B8, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .4byte Str_86FCF20, Str_86FCF20, 160, 0
    .4byte 0, 6029568, 6029568, FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .4byte Str_86FCF20, 90, 0, 0
    .4byte 6947072, 6947072, FontStyle_80688B8, Str_86FCF20
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .4byte 90, 0, 0, 6947072
    .4byte 6947072, FontStyle_80688B8, Str_86FCF20, Str_86FCF20
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, 90
    .4byte 0, 0
_80686E8:
    .4byte 8, 0, 0, 0
    .4byte _806E650 + 0x40, 6, _80685E0, 0
    .4byte 0, FontStyle_8068918 + 0x24
.else
global Credits
    .4byte Str_86FCEC0
    .2byte 0
    .2byte 24
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCEB4
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCEA4
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE90
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE7C
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE6C
    .2byte 0
    .2byte 24
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE5C
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE4C
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE40
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE34
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCE2C
    .2byte 0
    .2byte 24
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCDF8
    .2byte 0
    .2byte 24
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCDEC
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCDC8
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCDB4
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCDA4
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD98
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD80
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD74
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD54
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD44
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD28
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD1C
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 0
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD10
    .2byte 0
    .2byte 16
    .byte 14
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCD00
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte Str_86FCCEC
    .2byte 0
    .2byte 10
    .byte 15
    .byte 0, 0, 0 @ padding

    .4byte NULL
    .2byte 1
    .2byte 0
    .byte 0
    .byte 0, 0, 0 @ padding


.global _80685E0
_80685E0:
    .byte  0,  1, 24,  0,  0,  1, 24,  0
    .4byte FontStyle_806890C
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 160,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 56,  0,  0,  1, 56,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 160,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 72,  0,  0,  1, 72,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 160,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 92,  0,  0,  1, 92,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 90,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte   0,   1, 106,   0,   0,   1, 106,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 90,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte   0,   1, 106,   0,   0,   1, 106,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 90,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0


_80686E8:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E690
    .4byte 6
    .4byte _80685E0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806893C
.endif

.if DEBUG
global _8068710
_8068710:
    .4byte 4, 26, 236, 0
    .4byte 88, 60, 144, 0
    .4byte 88, 80, 144, 0
    .4byte 88, 80, 144, 0
    .4byte 88, 92, 144, 0
    .4byte 88, 104, 144, 0
_8068770:
    .4byte 7340288, 7340032, FontStyle_80688B8, Str_86FCF20
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .4byte 240, 0, 0
_806879C:
    .4byte 8, 0, 0, 0
    .4byte 0, 1, _8068710 + 0x60, 0
    .4byte 0, FontStyle_8068918 + 0xc, Str_86FCF98
_80687C8:
    .4byte 8, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x14
.else
global _8068710
_8068710:
    .4byte 0x4
    .4byte 0x1A
    .4byte 0xEC
    .2byte 0
    .byte 0, 0

    .4byte 0x58
    .4byte 0x3C
    .4byte 0x90
    .2byte 0
    .byte 0, 0

    .4byte 0x58
    .4byte 0x50
    .4byte 0x90
    .2byte 0
    .byte 0, 0

    .4byte 0x58
    .4byte 0x50
    .4byte 0x90
    .2byte 0
    .byte 0, 0

    .4byte 0x58
    .4byte 0x5C
    .4byte 0x90
    .2byte 0
    .byte 0, 0

    .4byte 0x58
    .4byte 0x68
    .4byte 0x90
    .2byte 0
    .byte 0, 0

_8068770:
    .byte   0,   1, 112,   0,   0,   0, 112,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20, Str_86FCF20
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0


_806879C:
    .4byte 7
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte NULL
    .4byte 1
    .4byte _8068770
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068924

    .4byte Str_86FCF98

_80687C8:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte NULL
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806892C
.endif

.if DEBUG
global _80687F0
    .4byte TileMap_82B8F2C, Pal_82BB948, TileMap_82BBB48, Pal_82BFA24
    .4byte TileMap_82BFC24, Pal_82C2F40, TileMap_82B8F2C, Pal_82BB948
    .4byte TileMap_82BBB48, Pal_82BFA24
_8068818:
    .4byte TileMap_82BFC24, Pal_82C2F40, 8, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0
.else
global _80687F0
    .4byte TileMap_82B8F2C
    .4byte Pal_82BB948
    .4byte TileMap_82BBB48
    .4byte Pal_82BFA24
    .4byte TileMap_82BFC24
    .4byte Pal_82C2F40
    .4byte TileMap_82C3140
    .4byte Pal_82C65DC
    .4byte TileMap_82C67DC
    .4byte Pal_82C90F8

_8068818:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte NULL
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806892C
.endif

.if DEBUG
global _8068840
_8068840:
    .4byte 0, FontStyle_8068918 + 0x14, 0, 64
    .4byte 0, 4, 0, 256
    .4byte 0, 16
.else
global _8068840
_8068840:
    .byte 0x00, 0x00, 0x00, 0x00, 0x40, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
.endif

.if DEBUG
global _8068868
_8068868:
    .4byte 0, 2, 512, 0
    .4byte 0, 0, 2048, 0
    .4byte 0, 0, 0, 0
.else
global _8068868
_8068868:
    .byte 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00


.4byte 0, 0
.endif

global _8068890
_8068890:
    .byte 0x00, 0x00, 0x00, 0x00, 0xA0, 0xFF, 0xFF, 0xFF
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

    .byte 0x00, 0xFC, 0xFF, 0xFF, 0x00, 0xFC, 0xFF, 0xFF
    .byte 0xC0, 0xFF, 0xFF, 0xFF, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

.if DEBUG
global FontStyle_80688B8
    .4byte Asset_debug_82AB330, ShadowFontMeta, 983040
.else
global FontStyle_80688B8
    .4byte SpriteSheet_82B05EC
    .4byte ShadowFontMeta
    .2byte 0, 15
.endif

.if DEBUG
global FontStyle_80688C4
    .4byte Asset_debug_82AB330, ShadowFontMeta, 983042
.else
global FontStyle_80688C4
    .4byte SpriteSheet_82B05EC
    .4byte ShadowFontMeta
    .2byte 2, 15
.endif

.if DEBUG
global FontStyle_80688D0
    .4byte Asset_debug_82AB330, ShadowFontMeta, 983041
.else
global FontStyle_80688D0
    .4byte SpriteSheet_82B05EC
    .4byte ShadowFontMeta
    .2byte 1, 15
.endif

global FontStyle_80688DC
    .4byte SpriteSheet_82B687C
    .4byte NormalFontMeta
    .2byte 0, 15

global FontStyle_80688E8
    .4byte SpriteSheet_82B687C
    .4byte NormalFontMeta
    .2byte 2, 15

global FontStyle_80688F4
    .4byte SpriteSheet_82B687C
    .4byte NormalFontMeta
    .2byte 2, 14

.if DEBUG
global FontStyle_8068900
    .4byte Asset_debug_82AC760, LargeFontMeta, 917506
.else
global FontStyle_8068900
    .4byte SpriteSheet_82B1A84
    .4byte LargeFontMeta
    .2byte 2, 14
.endif

.if DEBUG
global FontStyle_806890C
    .4byte Asset_debug_82AC760, LargeFontMeta, 917504
.else
global FontStyle_806890C
    .4byte SpriteSheet_82B1A84
    .4byte LargeFontMeta
    .2byte 0, 14
.endif

global FontStyle_8068918
    .4byte SpriteSheet_82B687C
    .4byte NormalFontMeta
    .2byte 0, 14

_8068924:
    .4byte -256
    .4byte -256

_806892C:
    .4byte 0
    .4byte 0

_8068934:
    .4byte 240
    .4byte 0

_806893C:
    .4byte 0
    .4byte 160

_8068944:
    .4byte 240
    .4byte 160

_806894C:
    .4byte 120
    .4byte 80

_8068954:
    .byte   0,   0,   0,   0,  64,   0,   0,   0
    .byte   0,   0,   0,   0,   4,   0,   0,   0
    .byte   0,   0,   0,   0,   0,   2,   0,   0
    .byte   0,   0,   0,   0,  16,   0,   0,   0
    .byte   0,   0,   0,   0,   2,   0, 160,   0

_806897C:
    .byte   0,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0,   0,   0,   0,   0
    .byte   0, 252, 255, 255,   0,   2,   0,   0
    .byte  64,   0,   0,   0,  48,   0,   0,   0
    .byte   0,   0,   0,   0,   0,   0,   0,   0

.if DEBUG
global _80689A4
    .4byte FontStyle_8068900, 5, 15360, 30720
    .4byte 5120, 0, 30720, TutorialPages + 0xa04
    .4byte 360
_80689C8:
    .4byte 8, 0, 0, 0
    .4byte TutorialPages + 0x9d8, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x34
.else
global _80689A4
    .4byte FontStyle_8068900
    .4byte 5
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134666724
    .4byte 0x168

_80689C8:
    .4byte -1
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806D9B8
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806894C
.endif

global _80689F0
    .4byte Str_86FD368, Str_86FD358, Str_86FD348, Str_86FD338, Str_86FD328
    .4byte Str_86FD320, Str_86FD310, Str_86FD300, Str_86FD2F0, Str_86FD2E0

global _8068A18
    .4byte Str_86FD3D8, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3D0, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3CC, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3C8, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3C4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3C0, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3BC, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3B8, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3B4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3B0, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3AC, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3A8, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3A4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD3A0, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD39C, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD398, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD394, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD390, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD38C, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD388, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD384, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD380, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD37C, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD378, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte Str_86FD374, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4, Str_86FD3D4
    .4byte NULL, NULL, NULL, NULL, NULL

.if DEBUG
global _8068C20
    .4byte Str_86FD3DC, Str_86FD3DC, Str_86FD3DC, Str_86FD3DC
    .4byte Str_86FD3DC, 1, _8068A18, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
_8068C60:
    .4byte 4286578688, 0, FontStyle_80688C4, _8068C20
    .4byte 721136, 252514061
_8068C78:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_86FD414
    .4byte Str_86FD408, Str_86FD3FC, Str_86FD3F0, Str_86FD3E4
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_8068CA4:
    .4byte 8, 0, 0, 0
    .4byte _8068C20 + 0x58, 0, 0, 1
    .4byte _8068C20 + 0x40, FontStyle_8068918 + 0x1c
_8068CCC:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_86FD45C
    .4byte Str_86FD44C, Str_86FD43C, Str_86FD42C, Str_86FD41C
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_8068CF8:
    .4byte 8, 0, 0, 0
    .4byte _8068C20 + 0xac, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_8068D20:
    .4byte 2621696, 2621696, FontStyle_80688D0, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 80, 0, 0, 2621696
    .4byte 2621696, FontStyle_80688C4, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 80
    .4byte 0, 0, 3408128, 3408128
    .4byte FontStyle_80688D0, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 80, 0
    .4byte 0, 3408128, 3408128, FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, 80, 0, 0
    .4byte 4194560, 4194560, FontStyle_80688D0, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 80, 0, 0, 4194560
    .4byte 4194560, FontStyle_80688C4, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 80
    .4byte 0, 0, 4980992, 4980992
    .4byte FontStyle_80688D0, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 80, 0
    .4byte 0, 4980992, 4980992, FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, 80, 0, 0
    .4byte 6291712, 6291712, FontStyle_80688C4, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 240, 0, 0, 7340288
    .4byte 7340288, FontStyle_80688C4, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 240
    .4byte 0, 0
_8068ED8:
    .4byte 8, 0, 0, 0
    .4byte _806E97C + 0xb4, 10, _8068C20 + 0x100, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_8068F00:
    .4byte 2621696, 2621696, FontStyle_80688D0, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 80, 0, 0, 2621696
    .4byte 2621696, FontStyle_80688C4, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 80
    .4byte 0, 0, 3408128, 3408128
    .4byte FontStyle_80688D0, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 80, 0
    .4byte 0, 3408128, 3408128, FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, 80, 0, 0
    .4byte 4194560, 4194560, FontStyle_80688D0, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 80, 0, 0, 4194560
    .4byte 4194560, FontStyle_80688C4, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 80
    .4byte 0, 0, 4980992, 4980992
    .4byte FontStyle_80688D0, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 80, 0
    .4byte 0, 4980992, 4980992, FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, 80, 0, 0
    .4byte 6291712, 6291712, FontStyle_80688C4, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 240, 0, 0, 7340288
    .4byte 7340288, FontStyle_80688C4, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 240
    .4byte 0, 0
_80690B8:
    .4byte 8, 0, 0, 0
    .4byte _806E914 + 0x3c, 10, _8068C20 + 0x2e0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_80690E0:
    .4byte 8, 0, 0, 0
    .4byte TutorialPages + 0xaf4, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
.else
global _8068C20
    .4byte Str_86FD3DC, Str_86FD3DC, Str_86FD3DC, Str_86FD3DC, Str_86FD3DC

    .byte 0x01, 0x00, 0x00, 0x00
    .4byte _8068A18
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    
_8068C60:
    .byte 0x00, 0x00, 0x80, 0xFF
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte FontStyle_80688C4
    .4byte _8068C20
    .byte 0xF0, 0x00, 0x0B, 0x00
    .byte 0x0D, 0x0F, 0x0D, 0x0F

_8068C78:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_86FD414, Str_86FD408, Str_86FD3FC, Str_86FD3F0, Str_86FD3E4
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_8068CA4:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _8068C78
    .4byte 0
    .4byte NULL
    .byte   1,   0,   0,   0
    .4byte _8068C60
    .4byte _8068934

_8068CCC:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_86FD45C, Str_86FD44C, Str_86FD43C, Str_86FD42C, Str_86FD41C
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_8068CF8:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _8068CCC
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_8068D20:
    .byte  0,  1, 40,  0,  0,  1, 40,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 86,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 40,  0,  0,  1, 40,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 52,  0,  0,  1, 52,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 86,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 52,  0,  0,  1, 52,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 64,  0,  0,  1, 64,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 86,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 64,  0,  0,  1, 64,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 76,  0,  0,  1, 76,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 86,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 76,  0,  0,  1, 76,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 96,  0,  0,  1, 96,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte   0,   1, 112,   0,   0,   1, 112,   0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0


_8068ED8:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806EA30
    .4byte 10
    .4byte _8068D20
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_8068F00:
    .byte  0,  1, 40,  0,  0,  1, 40,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 40,  0,  0,  1, 40,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 52,  0,  0,  1, 52,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 52,  0,  0,  1, 52,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 64,  0,  0,  1, 64,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 64,  0,  0,  1, 64,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 76,  0,  0,  1, 76,  0
    .4byte FontStyle_80688D0
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 76,  0,  0,  1, 76,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 80,  0,  0,  0,  0,  0,  0,  0
    .byte  0,  0,  0,  0

    .byte  0,  1, 96,  0,  0,  1, 96,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte   0,   1, 112,   0,   0,   1, 112,   0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0


_80690B8:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E950
    .4byte 10
    .4byte _8068F00
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_80690E0:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DAD4
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944
.endif

.if DEBUG
global _8069108
    .4byte FontStyle_8068900, 2, 15360, 30720
    .4byte 5120, 0, 30720, TutorialPages + 0xb20
    .4byte 360
_806912C:
    .4byte 8, 0, 0, 0
    .4byte TutorialPages + 0xb80, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_8069154:
    .4byte 8, 0, 0, 0
    .4byte _806DB8C + 0x50, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_806917C:
    .4byte 8, 0, 0, 0
    .4byte _806DB8C + 0x7c, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
.else
global _8069108
    .4byte FontStyle_8068900
    .4byte 2
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134667008
    .4byte 0x168

_806912C:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DB60
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_8069154:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DBDC
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_806917C:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DC08
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944
.endif

global _80691A4
    .4byte Str_86FD4D8, Str_86FD4CC, Str_86FD4C0, Str_86FD4B4, Str_86FD4A8

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00

global _80691C4
    .4byte Str_86FD4A4, Str_86FD498, Str_86FD48C, Str_86FD480, Str_86FD474

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xFF
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte FontStyle_80688C4, _80691A4
    .byte 0xF0, 0x00, 0x0C, 0x00
    .byte 0x0D, 0x0F, 0x0D, 0x0F

_806927C:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DC34
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

.if DEBUG
global _80692A4
    .4byte FontStyle_8068900, 4, 15360, 30720
    .4byte 5120, 0, 30720, _806DB8C + 0xd4
    .4byte 360
_80692C8:
    .4byte 4294967295, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0xc
_80692F0:
    .4byte 4294967295, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0
_8069318:
    .4byte 8, 0, 0, 0
    .4byte _806DB8C + 0x1e4, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x14, 0, 0
    .4byte 0, 64, 28672, 0
    .4byte 2, 0, 0, 0
    .4byte 4294967168, 0, 0, 0
global _8069378
_8069378:
    .4byte 4, 4194336, 33554944, 0
    .4byte 0
global _806938C
_806938C:
    .4byte 4, 33554434, 8388864, 0
    .4byte 0
global _80693A0
_80693A0:
    .4byte 4, 8388624, 33554688, 0
    .4byte 0
global _80693B4
_80693B4:
    .4byte 4, 2097664, 1048832, 0
    .4byte 0
global _80693C8
_80693C8:
    .4byte 4, 33554434, 16777218, 0
    .4byte 0
.else
global _80692A4
    .4byte FontStyle_8068900
    .4byte 4
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134667360
    .4byte 0x168

_80692C8:
    .4byte -1
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte NULL
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068924

_80692F0:
    .4byte -1
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte NULL
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte NULL

_8069318:
    .4byte -1
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DD70
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806892C

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x40, 0x00, 0x00, 0x00
    .byte 0x00, 0x68, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x80, 0xFF, 0xFF, 0xFF, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    global _8069378
_8069378:
    .byte 0x04, 0x00, 0x00, 0x00, 0x20, 0x00, 0x40, 0x00
    .byte 0x00, 0x02, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    global _806938C
_806938C:
    .byte 0x04, 0x00, 0x00, 0x00
    .byte 0x02, 0x00, 0x00, 0x02, 0x00, 0x01, 0x80, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    global _80693A0
_80693A0:
    .byte 0x04, 0x00, 0x00, 0x00, 0x10, 0x00, 0x80, 0x00
    .byte 0x00, 0x01, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    global _80693B4
_80693B4:
    .byte 0x04, 0x00, 0x00, 0x00
    .byte 0x00, 0x02, 0x20, 0x00, 0x00, 0x01, 0x10, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    global _80693C8
_80693C8:
    .byte 0x04, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x02
    .byte 0x02, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
.endif

.if DEBUG
global _80693DC
    .4byte FontStyle_8068900, 5, 15360, 30720
    .4byte 5120, 0, 30720, _806DB8C + 0x23c
    .4byte 360
_8069400:
    .4byte 8, 0, 0, 0
    .4byte _806DB8C + 0x210, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x34
.else
global _80693DC
    .4byte FontStyle_8068900
    .4byte 5
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134667720
    .4byte 0x168

_8069400:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DD9C
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806894C
.endif

.if DEBUG
global _8069428
    .4byte FontStyle_8068900, 4, 15360, 30720
    .4byte 5120, 0, 30720, _806DB8C + 0x32c
    .4byte 360
_806944C:
    .4byte 8, 0, 0, 0
    .4byte _806DF78, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x24
.else
global _8069428
    .4byte FontStyle_8068900
    .4byte 4
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134667960
    .4byte 0x168

_806944C:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DF78
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806893C
.endif

global _8069474
    .4byte Str_86FD588, Str_86FD574, Str_86FD560, Str_86FD54C, Str_86FD538

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00

global _8069494
    .4byte Str_86FD52C, Str_86FD518, Str_86FD504, Str_86FD4F0, Str_86FD4DC

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xFF
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte FontStyle_80688C4
    .4byte _8069474
    .byte 0xF0, 0x00, 0x0B, 0x00
    .byte 0x0D, 0x0F, 0x0D, 0x0F

_80694EC:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DFA4
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

.if DEBUG
global _8069514
    .4byte FontStyle_8068900, 2, 15360, 30720
    .4byte 5120, 0, 30720, _806EA70 + 0x40
    .4byte 360
_8069538:
    .4byte 8, 0, 0, 0
    .4byte _806EA70 + 0x14, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
.else
global _8069514
    .4byte FontStyle_8068900
    .4byte 2
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134671024
    .4byte 0x168

_8069538:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806EA84
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944
.endif

global _8069560
    .4byte Str_86FD5B0, Str_86FD5B0, Str_86FD5B0, Str_86FD5B0, Str_86FD5B0
    .4byte Str_86FD5A8, Str_86FD5A8, Str_86FD5A8, Str_86FD5A8, Str_86FD5A8
    .4byte Str_86FD5A0, Str_86FD5A0, Str_86FD5A0, Str_86FD5A0, Str_86FD5A0
    .4byte Str_86FD598, Str_86FD598, Str_86FD598, Str_86FD598, Str_86FD598
    .4byte NULL, NULL, NULL, NULL, NULL

.if DEBUG
global _80695C4
    .4byte Str_86FD5F8, Str_86FD5E8, Str_86FD5D8, Str_86FD5C8
    .4byte Str_86FD5B8, 1, _8069560, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
_8069604:
    .4byte 4286578688, 0, FontStyle_80688C4, _80695C4
    .4byte 721136, 252514061
_806961C:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_86FD630
    .4byte Str_86FD624, Str_86FD618, Str_86FD60C, Str_86FD600
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_8069648:
    .4byte 8, 0, 0, 0
    .4byte _80695C4 + 0x58, 0, 0, 1
    .4byte _80695C4 + 0x40, FontStyle_8068918 + 0x1c
_8069670:
    .4byte 1573120, 1572944, FontStyle_806890C, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 160, 0, 0, 4194560
    .4byte 4194384, FontStyle_80688B8, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 160
    .4byte 0, 0, 6553856, 6553680
    .4byte FontStyle_80688B8, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 160, 0
    .4byte 0
_80696F4:
    .4byte 8, 0, 0, 0
    .4byte _806DFD0 + 0x28, 3, _80695C4 + 0xac, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_806971C:
    .4byte 8, 0, 0, 0
    .4byte _806DFD0 + 0x54, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x24
.else
global _80695C4
    .4byte Str_86FD5F8, Str_86FD5E8, Str_86FD5D8, Str_86FD5C8, Str_86FD5B8

    .byte 0x01, 0x00, 0x00, 0x00
    .4byte _8069560
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00

_8069604:
    .byte 0x00, 0x00, 0x80, 0xFF
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte FontStyle_80688C4
    .4byte _80695C4
    .byte 0xF0, 0x00, 0x0B, 0x00
    .byte 0x0D, 0x0F, 0x0D, 0x0F

_806961C:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_86FD630, Str_86FD624, Str_86FD618, Str_86FD60C, Str_86FD600
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_8069648:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806961C
    .4byte 0
    .4byte NULL
    .byte   1,   0,   0,   0
    .4byte _8069604
    .4byte _8068934

_8069670:
    .byte  0,  1, 24,  0, 80,  0, 24,  0
    .4byte FontStyle_806890C
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 160,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 64,  0, 80,  0, 64,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 160,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte   0,   1, 100,   0,  80,   0, 100,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 160,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0


_80696F4:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806DFF8
    .4byte 3
    .4byte _8069670
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_806971C:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E024
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806893C
.endif

.if DEBUG
global _8069744
    .4byte FontStyle_8068900, 2, 15360, 30720
    .4byte 5120, 0, 30720, _806DFD0 + 0x80
    .4byte 360
.else
global _8069744
    .4byte FontStyle_8068900
    .4byte 2
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134668368
    .4byte 0x168
.endif

.if DEBUG
global _8069768
    .4byte 4849920, 4849664, FontStyle_80688C4, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 240, 0, 0
.else
global _8069768
    .byte  0,  1, 74,  0,  0,  0, 74,  0
    .4byte FontStyle_80688C4
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 208,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0
.endif

.if DEBUG
global _8069794
_80697BC:
    .4byte 8, 0, 0, 0
    .4byte _806DFD0 + 0xe0, 1, _8069768, 0
    .4byte 0, FontStyle_8068918 + 0x24
_80697E4:
    .4byte 8, 0, 0, 0
    .4byte _806E184, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x24
.else
global _8069794

_80697BC:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E12C
    .4byte 1
    .4byte _806E158
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806893C

_80697E4:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E184
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806893C
.endif

.if DEBUG
global _806980C
    .4byte FontStyle_8068900, 3, 15360, 30720
    .4byte 5120, 0, 30720, SubMenu_134668720
    .4byte 360
.else
global _806980C
    .4byte FontStyle_8068900
    .4byte 3
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134668720
    .4byte 0x168
.endif

.if DEBUG
global _8069830
    .4byte FontStyle_8068900, 2, 15360, 30720
    .4byte 5120, 0, 30720, SubMenu_134668720
    .4byte 360
_8069854:
    .4byte 1573120, 1573120, FontStyle_8068900, Str_86FD638
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 240, 0, 0, 3670272
    .4byte 3670272, FontStyle_80688B8, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 240
    .4byte 0, 0, 4718848, 4718848
    .4byte FontStyle_80688B8, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 240, 0
    .4byte 0, 5243136, 4718848, FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, 240, 0, 0
    .4byte 5767424, 5767424, FontStyle_80688B8, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte 240, 0, 0, 6553856
    .4byte 6553856, FontStyle_80688B8, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, 240
    .4byte 0, 0, 7340288, 7340288
    .4byte FontStyle_80688B8, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, Str_86FD464, 240, 0
    .4byte 0, 7340288, 7340288, FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .4byte Str_86FD464, 240, 0, 0
_80699B4:
    .4byte 8, 0, 0, 0
    .4byte _806E31C + 0x3c, 8, _8069830 + 0x24, 0
    .4byte 0
_80699D8:
    .4byte FontStyle_8068918 + 0x24
global _80699DC
_80699DC:
    .4byte 4, 26, 236, 0
    .4byte 88, 76, 148, 16
    .4byte 88, 88, 148, 0
    .4byte 88, 112, 148, 16
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 4, 26, 236, 0
    .4byte 88, 70, 148, 16
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 88, 84, 64, 1
    .4byte 88, 96, 64, 1
    .4byte 88, 108, 64, 1
    .4byte 0, 0, 240, 0
    .4byte 4, 26, 236, 0
    .4byte 88, 70, 148, 16
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 88, 84, 64, 1
    .4byte 88, 96, 64, 1
    .4byte 88, 108, 64, 1
    .4byte 0, 0, 240, 0
    .4byte 4, 26, 236, 0
    .4byte 88, 70, 148, 16
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 88, 84, 64, 1
    .4byte 88, 96, 64, 1
    .4byte 88, 108, 64, 1
    .4byte 0, 0, 0, 0
    .4byte 4, 26, 236, 0
    .4byte 88, 94, 148, 16
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 24, 26, 236, 0
    .4byte 88, 66, 148, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
    .4byte 0, 0, 240, 0
_8069CDC:
    .4byte 8, 0, 0, 0
    .4byte _806E31C + 0x68, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
.else
global _8069830
    .4byte FontStyle_8068900
    .4byte 2
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134668720
    .4byte 0x168

_8069854:
    .byte  0,  1, 24,  0,  0,  1, 24,  0
    .4byte FontStyle_8068900
    .4byte Str_86FD638, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 56,  0,  0,  1, 56,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 72,  0,  0,  1, 72,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 80,  0,  0,  1, 72,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte  0,  1, 88,  0,  0,  1, 88,  0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte   0,   1, 100,   0,   0,   1, 100,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte   0,   1, 112,   0,   0,   1, 112,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0

    .byte   0,   1, 112,   0,   0,   1, 112,   0
    .4byte FontStyle_80688B8
    .4byte Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464, Str_86FD464
    .byte 240,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0


_80699B4:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E358
    .4byte 8
    .4byte _8069854
    .byte 0, 0, 0, 0, 0, 0, 0, 0
_80699D8:
    .4byte _806893C

.global _80699DC
_80699DC:

    .byte 0x04, 0x00, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x00
    .byte 0xEC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x4C, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x58, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x70, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x04, 0x00, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x00
    .byte 0xEC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x46, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x54, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x60, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x6C, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x04, 0x00, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x00
    .byte 0xEC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x46, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x54, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x60, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x6C, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x04, 0x00, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x00
    .byte 0xEC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x46, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x54, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x60, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x6C, 0x00, 0x00, 0x00
    .byte 0x40, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x04, 0x00, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x00
    .byte 0xEC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x5E, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x18, 0x00, 0x00, 0x00, 0x1A, 0x00, 0x00, 0x00
    .byte 0xEC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x58, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00
    .byte 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xF0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

    .size _80699DC, . - _80699DC

_8069CDC:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E384
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944
.endif

.if DEBUG
global _8069D04
    .4byte FontStyle_8068900, 2, 15360, 30720
    .4byte 5120, 0, 30720, _806E3B0 + 0x14
    .4byte 360
_8069D28:
    .4byte 8, 0, 0, 0
    .4byte _806E3B0 + 0x74, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
.else
global _8069D04
    .4byte FontStyle_8068900
    .4byte 2
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134669252
    .4byte 0x168

_8069D28:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E424
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944
.endif

.if DEBUG
global _8069D50
    .4byte FontStyle_8068900, 2, 15360, 30720
    .4byte 5120, 0, 30720, _806E3B0 + 0xcc
    .4byte 360
_8069D74:
    .4byte 8, 0, 0, 0
    .4byte _806E3B0 + 0xa0, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
.else
global _8069D50
    .4byte FontStyle_8068900
    .4byte 2
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134669436
    .4byte 0x168

_8069D74:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E450
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944
.endif

.if DEBUG
global _8069D9C
    .4byte FontStyle_8068900, 5, 15360, 30720
    .4byte 5120, 0, 30720, _806E3B0 + 0x158
    .4byte 360
_8069DC0:
    .4byte 8, 0, 0, 0
    .4byte _806E3B0 + 0x12c, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_8069DE8:
    .4byte 8, 0, 0, 0
    .4byte _806E3B0 + 0x248, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_8069E10:
    .4byte 8, 0, 0, 0
    .4byte _806E3B0 + 0x274, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x2c
_8069E38:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_86FD844
    .4byte Str_86FD830, Str_86FD81C, Str_86FD808, Str_86FD7F4
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_8069E64:
    .4byte 8, 0, 0, 0
    .4byte _8069D9C + 0x9c, 0, 0, 0
    .4byte 0, FontStyle_8068918 + 0x34
SubMenu_134651532:
    .4byte SpriteSheet_821AB38, Str_86FD87C, Str_86FD870, Str_86FD864
    .4byte Str_86FD858, Str_86FD84C, 8192, 8192
    .4byte 256, 310, 0, 0
    .4byte SpriteSheet_821AB38, Str_86FD87C, Str_86FD870, Str_86FD864
    .4byte Str_86FD858, Str_86FD84C, 8192, 8192
    .4byte 256, 310, 0, 0
    .4byte SpriteSheet_821AB38, Str_86FD87C, Str_86FD870, Str_86FD864
    .4byte Str_86FD858, Str_86FD84C, 8192, 8192
    .4byte 256, 310, 0, 0
    .4byte SpriteSheet_821AB38, Str_86FD87C, Str_86FD870, Str_86FD864
    .4byte Str_86FD858, Str_86FD84C, 8192, 8192
    .4byte 256, 310, 0, 0
    .4byte SpriteSheet_821AB38, Str_86FD87C, Str_86FD870, Str_86FD864
    .4byte Str_86FD858, Str_86FD84C, 8192, 8192
    .4byte 256, 310, 0, 0
.else
global _8069D9C
    .4byte FontStyle_8068900
    .4byte 5
    .4byte 0x3C00
    .4byte 0x7800
    .4byte 0x1400
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134669576
    .4byte 0x168

_8069DC0:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E4DC
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_8069DE8:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E5F8
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_8069E10:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _806E624
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

_8069E38:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_86FD844, Str_86FD830, Str_86FD81C, Str_86FD808, Str_86FD7F4
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_8069E64:
    .4byte 8
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte _8069E38
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _806894C

SubMenu_134651532:
    .4byte SpriteSheet_821AB38
    .4byte Str_86FD87C, Str_86FD870, Str_86FD864, Str_86FD858, Str_86FD84C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x0

    .4byte SpriteSheet_821AB38
    .4byte Str_86FD87C, Str_86FD870, Str_86FD864, Str_86FD858, Str_86FD84C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x0

    .4byte SpriteSheet_821AB38
    .4byte Str_86FD87C, Str_86FD870, Str_86FD864, Str_86FD858, Str_86FD84C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x0

    .4byte SpriteSheet_821AB38
    .4byte Str_86FD87C, Str_86FD870, Str_86FD864, Str_86FD858, Str_86FD84C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x0

    .4byte SpriteSheet_821AB38
    .4byte Str_86FD87C, Str_86FD870, Str_86FD864, Str_86FD858, Str_86FD84C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x0
.endif

global _8069F7C
    .4byte FontStyle_8068900
    .4byte 5
    .4byte 0x3200
    .4byte 0x7800
    .4byte 0x5A00
    .4byte 0x0
    .4byte 0x7000
    .4byte SubMenu_134651532
    .4byte 0x0

_8069FA0:
    .4byte -1
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0
    .4byte NULL
    .4byte 0
    .4byte NULL
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .4byte _8068944

.if DEBUG
global _8069FC8
global _LevelRowMusicTable
_LevelRowMusicTable:
    .4byte 0, _8069F7C + 0x24, sub_8043A0C + 0x1, Background_8049A84 + 0x1
    .4byte sub_8049CE8 + 0x1, sub_8049DE0 + 0x1, 17, _8069F7C + 0x24
    .4byte sub_8043A0C + 0x1, Background_8049AF8 + 0x1, sub_8049DE0 + 0x1, sub_8049DE0 + 0x1
    .4byte 18, _8069F7C + 0x24, sub_8043A0C + 0x1, Background_8049AF8 + 0x1
    .4byte sub_8049DE0 + 0x1, sub_8049DE0 + 0x1, 1, _8069F7C + 0x24
    .4byte sub_8043A0C + 0x1, Background_8049AF8 + 0x1, sub_8049DE0 + 0x1, sub_8049DE0 + 0x1
    .4byte 14, _8069F7C + 0x24, sub_8043A0C + 0x1, Background_8049AF8 + 0x1
    .4byte sub_8049DE0 + 0x1, sub_8049DE0 + 0x1, 19, _8069F7C + 0x24
    .4byte sub_8043A58 + 0x1, Background_8049AF8 + 0x1, sub_8049DE0 + 0x1, sub_8049DE0 + 0x1
    .4byte 16, _80689A4 + 0x24, sub_8043AA0 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049DE0 + 0x1, 15, _80692A4 + 0x74
    .4byte sub_804568C + 0x1, Background_8049AF8 + 0x1, sub_8049DE0 + 0x1, sub_8049DE0 + 0x1
    .4byte 20, _80692A4 + 0x24, sub_8045638 + 0x1, Background_8049B68 + 0x1
    .4byte sub_8049DE0 + 0x1, sub_8049F9C + 0x1, 20, _80692A4 + 0x4c
    .4byte sub_804566C + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049DE0 + 0x1
    .4byte 11, _80693DC + 0x24, sub_8045848 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 11, _8068C20 + 0x84
    .4byte sub_8043CF8 + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _8069428 + 0x24, sub_8045A7C + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 4, _8069494 + 0x58
    .4byte sub_8045CB4 + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _8069514 + 0x24, sub_80461D8 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 7, _8069830 + 0x184
    .4byte selectBladeFrontendHandler + 0x1, Background_8049A24 + 0x1, sub_8049FF8 + 0x1, sub_8049FF8 + 0x1
    .4byte 7, _80695C4 + 0x130, sub_8046500 + 0x1, Background_8049A24 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 9, _8068C20 + 0x2b8
    .4byte sub_8044054 + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _8068C20 + 0xd8, sub_8043D84 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 9, _8068C20 + 0x498
    .4byte sub_804444C + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _80691C4 + 0xb8, sub_80453D8 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 11, _80691C4 + 0xb8
    .4byte sub_804541C + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _80695C4 + 0x84, sub_8046424 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 11, _80695C4 + 0x158
    .4byte sub_8046814 + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 9, _8069794, sub_8046A0C + 0x1, Background_8049A24 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 11, _8069794 + 0x28
    .4byte sub_8046CC4 + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 9, LargeFontMeta + 0x12e, creditsFrontendHandler + 0x1, Background_8049A24 + 0x1
    .4byte sub_8049FF8 + 0x1, sub_8049FF8 + 0x1, 7, _80685E0 + 0x108
    .4byte debug_sub_08040740 + 0x1, Background_8049A24 + 0x1, sub_8049FF8 + 0x1, sub_8049FF8 + 0x1
    .4byte 10, _8068710 + 0x8c, sub_80420C4 + 0x1, Background_80499BC + 0x1
    .4byte sub_8049F58 + 0x1, sub_8049F58 + 0x1, 9, _80699DC + 0x300
    .4byte sub_8047E5C + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _8069D04 + 0x24, sub_80480EC + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 9, _8069D9C + 0x4c
    .4byte sub_8048AE8 + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _8069D50 + 0x24, sub_8048310 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 11, _8069D9C + 0x24
    .4byte sub_804868C + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 11, _8068C20 + 0x4c0, sub_80448F4 + 0x1, Background_80498F8 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 5, _8069108 + 0x24
    .4byte sub_8044C48 + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 5, _8069108 + 0x4c, sub_8044ED4 + 0x1, Background_8049A24 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 5, _8069108 + 0x74
    .4byte sub_8045160 + 0x1, Background_8049A24 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
    .4byte 9, _8069D9C + 0x74, sub_8048D8C + 0x1, Background_8049A24 + 0x1
    .4byte sub_8049F9C + 0x1, sub_8049F9C + 0x1, 3, _8068710 + 0xb8
    .4byte sub_804257C + 0x1, Background_80499BC + 0x1, sub_8049F58 + 0x1, sub_8049F58 + 0x1
    .4byte 2, _80687F0 + 0x30, collectionListFrontendHandler + 0x1, Background_8049A24 + 0x1
    .4byte sub_8049FF8 + 0x1, sub_8049FF8 + 0x1, 11, _8069D9C + 0xc8
    .4byte nullsub_33 + 0x1, Background_80498F8 + 0x1, sub_8049F9C + 0x1, sub_8049F9C + 0x1
_806A3D0:
    .4byte Str_86FD884, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0
_806A434:
    .4byte Str_86FE9B8, Str_86FE610, Str_86FE234, Str_86FDEB4
    .4byte Str_86FDB3C
_806A448:
    .4byte Str_86FFAF4, Str_86FF75C, Str_86FF3C0, Str_86FF068
    .4byte Str_86FED24
_806A45C:
    .4byte Str_870060C, Str_8700404, Str_87001F4, Str_8700028
    .4byte Str_86FFE50
_806A470:
    .4byte Str_87010D0, Str_8700EA0, Str_8700C44, Str_8700A30
    .4byte Str_87007EC
_806A484:
    .4byte Str_8701F7C, Str_8701C60, Str_8701904, Str_87015D0
    .4byte Str_87012DC
_806A498:
    .4byte Str_8703450, Str_8702FDC, Str_8702B1C, Str_87026E0
    .4byte Str_870228C
_806A4AC:
    .4byte Str_8703F2C, Str_8703D70, Str_8703B9C, Str_8703A18
    .4byte Str_8703874
_806A4C0:
    .4byte Str_8704BBC, Str_8704910, Str_8704620, Str_8704370
    .4byte Str_87040C8
_806A4D4:
    .4byte Str_870528C, Str_8705178, Str_8705058, Str_8704F4C
    .4byte Str_8704E4C
_806A4E8:
    .4byte Str_8705F7C, Str_8705C78, Str_8705964, Str_8705670
    .4byte Str_8705398
_806A4FC:
    .4byte Str_8706CA4, Str_8706A18, Str_870675C, Str_87064C8
    .4byte Str_8706244
_806A510:
    .4byte Str_8707F84, Str_8707B8C, Str_8707730, Str_8707340
    .4byte Str_8706F30
_806A524:
    .4byte Str_8708834, Str_8708704, Str_87085D4, Str_87084A4
    .4byte Str_8708368
_806A538:
    .4byte Str_8709934, Str_870953C, Str_8709118, Str_8708D30
    .4byte Str_8708950
_806A54C:
    .4byte Str_870A458, Str_870A29C, Str_870A0A4, Str_8709EE4
    .4byte Str_8709D18
_806A560:
    .4byte Str_870ADD0, Str_870ABF0, Str_870A9DC, Str_870A7F4
    .4byte Str_870A600
_806A574:
    .4byte Str_870B6F8, Str_870B520, Str_870B34C, Str_870B180
    .4byte Str_870AFB8
_806A588:
    .4byte Str_870BDE8, Str_870BC98, Str_870BB3C, Str_870B9EC
    .4byte Str_870B8A4
_806A59C:
    .4byte Str_870CC14, Str_870C8AC, Str_870C574, Str_870C268
    .4byte Str_870BF34
_806A5B0:
    .4byte Str_870DF00, Str_870DB20, Str_870D700, Str_870D30C
    .4byte Str_870CF4C
_806A5C4:
    .4byte Str_870EEA4, Str_870EB90, Str_870E89C, Str_870E598
    .4byte Str_870E2C0
_806A5D8:
    .4byte Str_870F73C, Str_870F5D4, Str_870F448, Str_870F2D8
    .4byte Str_870F17C
_806A5EC:
    .4byte Str_870FD54, Str_870FC24, Str_870FAEC, Str_870F9D8
    .4byte Str_870F8A0
_806A600:
    .4byte Str_8710BA8, Str_8710874, Str_87104D8, Str_871019C
    .4byte Str_870FE5C
_806A614:
    .4byte Str_87117A8, Str_8711560, Str_8711334, Str_8711100
    .4byte Str_8710ED4
_806A628:
    .4byte Str_8712C9C, Str_8712808, Str_8712328, Str_8711E54
    .4byte Str_87119C8
_806A63C:
    .4byte Str_87149A4, Str_871435C, Str_8713D38, Str_8713748
    .4byte Str_871311C
_806A650:
    .4byte Str_8715AE4, Str_87157E4, Str_8715508, Str_8715218
    .4byte Str_8714F4C
_806A664:
    .4byte Str_8716E84, Str_8716A80, Str_8716640, Str_87161D4
    .4byte Str_8715D98
_806A678:
    .4byte Str_8718438, Str_8717F8C, Str_8717B14, Str_87176C0
    .4byte Str_871723C
_806A68C:
    .4byte Str_87193D0, Str_87190DC, Str_8718E0C, Str_8718B58
    .4byte Str_871887C
_806A6A0:
    .4byte Str_871A5DC, Str_871A21C, Str_8719E48, Str_8719A50
    .4byte Str_8719688
_806A6B4:
    .4byte Str_871B108, Str_871AF14, Str_871AD0C, Str_871AB48
    .4byte Str_871A96C
_806A6C8:
    .4byte Str_871BC6C, Str_871BA10, Str_871B798, Str_871B548
    .4byte Str_871B2E8
_806A6DC:
    .4byte Str_871CAA8, Str_871C7AC, Str_871C494, Str_871C198
    .4byte Str_871BEAC
_806A6F0:
    .4byte Str_871D578, Str_871D388, Str_871D190, Str_871CF88
    .4byte Str_871CD70
_806A704:
    .4byte Str_871DFC8, Str_871DDA4, Str_871DB98, Str_871D968
    .4byte Str_871D750
_806A718:
    .4byte Str_871EB9C, Str_871E924, Str_871E6A8, Str_871E438
    .4byte Str_871E1C8
_806A72C:
    .4byte Str_871F3E8, Str_871F25C, Str_871F0F4, Str_871EF68
    .4byte Str_871EE0C
_806A740:
    .4byte Str_8720E04, Str_87207D4, Str_8720188, Str_871FB4C
    .4byte Str_871F544
_806A754:
    .4byte Str_8721CEC, Str_8721A84, Str_872184C, Str_8721604
    .4byte Str_87213E4
_806A768:
    .4byte Str_8722FDC, Str_8722B80, Str_8722764, Str_8722330
    .4byte Str_8721F14
.else
global _8069FC8
.global _LevelRowMusicTable
.type _LevelRowMusicTable, %object
_LevelRowMusicTable:
    .byte 0, 0, 0, 0
    .4byte _8069FA0
    .4byte sub_8043A0C + 1
    .4byte Background_8049A84 + 1
    .4byte sub_8049CE8 + 1
    .4byte sub_8049DE0 + 1

    .byte 17,  0,  0,  0
    .4byte _8069FA0
    .4byte sub_8043A0C + 1
    .4byte Background_8049AF8 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049DE0 + 1

    .byte 18,  0,  0,  0
    .4byte _8069FA0
    .4byte sub_8043A0C + 1
    .4byte Background_8049AF8 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049DE0 + 1

    .byte 1, 0, 0, 0
    .4byte _8069FA0
    .4byte sub_8043A0C + 1
    .4byte Background_8049AF8 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049DE0 + 1

    .byte 14,  0,  0,  0
    .4byte _8069FA0
    .4byte sub_8043A0C + 1
    .4byte Background_8049AF8 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049DE0 + 1

    .byte 19,  0,  0,  0
    .4byte _8069FA0
    .4byte sub_8043A58 + 1
    .4byte Background_8049AF8 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049DE0 + 1

    .byte 16,  0,  0,  0
    .4byte _80689C8
    .4byte sub_8043AA0 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049DE0 + 1

    .byte 15,  0,  0,  0
    .4byte _8069318
    .4byte sub_804568C + 1
    .4byte Background_8049AF8 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049DE0 + 1

    .byte 20,  0,  0,  0
    .4byte _80692C8
    .4byte sub_8045638 + 1
    .4byte Background_8049B68 + 1
    .4byte sub_8049DE0 + 1
    .4byte sub_8049F9C + 1

    .byte 20,  0,  0,  0
    .4byte _80692F0
    .4byte sub_804566C + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049DE0 + 1

    .byte 11,  0,  0,  0
    .4byte _8069400
    .4byte sub_8045848 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8068CA4
    .4byte sub_8043CF8 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _806944C
    .4byte sub_8045A7C + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 4, 0, 0, 0
    .4byte _80694EC
    .4byte sub_8045CB4 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8069538
    .4byte sub_80461D8 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 7, 0, 0, 0
    .4byte _80699B4
    .4byte selectBladeFrontendHandler + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049FF8 + 1
    .4byte sub_8049FF8 + 1

    .byte 7, 0, 0, 0
    .4byte _80696F4
    .4byte sub_8046500 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 9, 0, 0, 0
    .4byte _8068ED8
    .4byte sub_8044054 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8068CF8
    .4byte sub_8043D84 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 9, 0, 0, 0
    .4byte _80690B8
    .4byte sub_804444C + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _806927C
    .4byte sub_80453D8 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _806927C
    .4byte sub_804541C + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8069648
    .4byte sub_8046424 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _806971C
    .4byte sub_8046814 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 9, 0, 0, 0
    .4byte _8069794
    .4byte sub_8046A0C + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _80697E4
    .4byte sub_8046CC4 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 9, 0, 0, 0
    .4byte _8067D3C
    .4byte creditsFrontendHandler + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049FF8 + 1
    .4byte sub_8049FF8 + 1

    .byte 7, 0, 0, 0
    .4byte _80686E8
    .4byte sub_80413FC + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049FF8 + 1
    .4byte sub_8049FF8 + 1

    .byte 10,  0,  0,  0
    .4byte _806879C
    .4byte sub_80420C4 + 1
    .4byte Background_80499BC + 1
    .4byte sub_8049F58 + 1
    .4byte sub_8049F58 + 1

    .byte 9, 0, 0, 0
    .4byte _8069CDC
    .4byte sub_8047E5C + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8069D28
    .4byte sub_80480EC + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 9, 0, 0, 0
    .4byte _8069DE8
    .4byte sub_8048AE8 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8069D74
    .4byte sub_8048310 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _8069DC0
    .4byte sub_804868C + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 11,  0,  0,  0
    .4byte _80690E0
    .4byte sub_80448F4 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 5, 0, 0, 0
    .4byte _806912C
    .4byte sub_8044C48 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 5, 0, 0, 0
    .4byte _8069154
    .4byte sub_8044ED4 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 5, 0, 0, 0
    .4byte _806917C
    .4byte sub_8045160 + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 9, 0, 0, 0
    .4byte _8069E10
    .4byte sub_8048D8C + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .byte 3, 0, 0, 0
    .4byte _80687C8
    .4byte sub_804257C + 1
    .4byte Background_80499BC + 1
    .4byte sub_8049F58 + 1
    .4byte sub_8049F58 + 1

    .byte 2, 0, 0, 0
    .4byte _8068818
    .4byte collectionListFrontendHandler + 1
    .4byte Background_8049A24 + 1
    .4byte sub_8049FF8 + 1
    .4byte sub_8049FF8 + 1

    .byte 11,  0,  0,  0
    .4byte _8069E64
    .4byte nullsub_33 + 1
    .4byte Background_80498F8 + 1
    .4byte sub_8049F9C + 1
    .4byte sub_8049F9C + 1

    .size _LevelRowMusicTable, . - _LevelRowMusicTable
_806A3D0:
    .4byte Str_86FD884
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00

_806A434:
    .4byte Str_86FE9B8
    .4byte Str_86FE610
    .4byte Str_86FE234
    .4byte Str_86FDEB4
    .4byte Str_86FDB3C

_806A448:
    .4byte Str_86FFAF4
    .4byte Str_86FF75C
    .4byte Str_86FF3C0
    .4byte Str_86FF068
    .4byte Str_86FED24

_806A45C:
    .4byte Str_870060C
    .4byte Str_8700404
    .4byte Str_87001F4
    .4byte Str_8700028
    .4byte Str_86FFE50

_806A470:
    .4byte Str_87010D0
    .4byte Str_8700EA0
    .4byte Str_8700C44
    .4byte Str_8700A30
    .4byte Str_87007EC

_806A484:
    .4byte Str_8701F7C
    .4byte Str_8701C60
    .4byte Str_8701904
    .4byte Str_87015D0
    .4byte Str_87012DC

_806A498:
    .4byte Str_8703450
    .4byte Str_8702FDC
    .4byte Str_8702B1C
    .4byte Str_87026E0
    .4byte Str_870228C

_806A4AC:
    .4byte Str_8703F2C
    .4byte Str_8703D70
    .4byte Str_8703B9C
    .4byte Str_8703A18
    .4byte Str_8703874

_806A4C0:
    .4byte Str_8704BBC
    .4byte Str_8704910
    .4byte Str_8704620
    .4byte Str_8704370
    .4byte Str_87040C8

_806A4D4:
    .4byte Str_870528C
    .4byte Str_8705178
    .4byte Str_8705058
    .4byte Str_8704F4C
    .4byte Str_8704E4C

_806A4E8:
    .4byte Str_8705F7C
    .4byte Str_8705C78
    .4byte Str_8705964
    .4byte Str_8705670
    .4byte Str_8705398

_806A4FC:
    .4byte Str_8706CA4
    .4byte Str_8706A18
    .4byte Str_870675C
    .4byte Str_87064C8
    .4byte Str_8706244

_806A510:
    .4byte Str_8707F84
    .4byte Str_8707B8C
    .4byte Str_8707730
    .4byte Str_8707340
    .4byte Str_8706F30

_806A524:
    .4byte Str_8708834
    .4byte Str_8708704
    .4byte Str_87085D4
    .4byte Str_87084A4
    .4byte Str_8708368

_806A538:
    .4byte Str_8709934
    .4byte Str_870953C
    .4byte Str_8709118
    .4byte Str_8708D30
    .4byte Str_8708950

_806A54C:
    .4byte Str_870A458
    .4byte Str_870A29C
    .4byte Str_870A0A4
    .4byte Str_8709EE4
    .4byte Str_8709D18

_806A560:
    .4byte Str_870ADD0
    .4byte Str_870ABF0
    .4byte Str_870A9DC
    .4byte Str_870A7F4
    .4byte Str_870A600

_806A574:
    .4byte Str_870B6F8
    .4byte Str_870B520
    .4byte Str_870B34C
    .4byte Str_870B180
    .4byte Str_870AFB8

_806A588:
    .4byte Str_870BDE8
    .4byte Str_870BC98
    .4byte Str_870BB3C
    .4byte Str_870B9EC
    .4byte Str_870B8A4

_806A59C:
    .4byte Str_870CC14
    .4byte Str_870C8AC
    .4byte Str_870C574
    .4byte Str_870C268
    .4byte Str_870BF34

_806A5B0:
    .4byte Str_870DF00
    .4byte Str_870DB20
    .4byte Str_870D700
    .4byte Str_870D30C
    .4byte Str_870CF4C

_806A5C4:
    .4byte Str_870EEA4
    .4byte Str_870EB90
    .4byte Str_870E89C
    .4byte Str_870E598
    .4byte Str_870E2C0

_806A5D8:
    .4byte Str_870F73C
    .4byte Str_870F5D4
    .4byte Str_870F448
    .4byte Str_870F2D8
    .4byte Str_870F17C

_806A5EC:
    .4byte Str_870FD54
    .4byte Str_870FC24
    .4byte Str_870FAEC
    .4byte Str_870F9D8
    .4byte Str_870F8A0

_806A600:
    .4byte Str_8710BA8
    .4byte Str_8710874
    .4byte Str_87104D8
    .4byte Str_871019C
    .4byte Str_870FE5C

_806A614:
    .4byte Str_87117A8
    .4byte Str_8711560
    .4byte Str_8711334
    .4byte Str_8711100
    .4byte Str_8710ED4

_806A628:
    .4byte Str_8712C9C
    .4byte Str_8712808
    .4byte Str_8712328
    .4byte Str_8711E54
    .4byte Str_87119C8

_806A63C:
    .4byte Str_87149A4
    .4byte Str_871435C
    .4byte Str_8713D38
    .4byte Str_8713748
    .4byte Str_871311C

_806A650:
    .4byte Str_8715AE4
    .4byte Str_87157E4
    .4byte Str_8715508
    .4byte Str_8715218
    .4byte Str_8714F4C

_806A664:
    .4byte Str_8716E84
    .4byte Str_8716A80
    .4byte Str_8716640
    .4byte Str_87161D4
    .4byte Str_8715D98

_806A678:
    .4byte Str_8718438
    .4byte Str_8717F8C
    .4byte Str_8717B14
    .4byte Str_87176C0
    .4byte Str_871723C

_806A68C:
    .4byte Str_87193D0
    .4byte Str_87190DC
    .4byte Str_8718E0C
    .4byte Str_8718B58
    .4byte Str_871887C

_806A6A0:
    .4byte Str_871A5DC
    .4byte Str_871A21C
    .4byte Str_8719E48
    .4byte Str_8719A50
    .4byte Str_8719688

_806A6B4:
    .4byte Str_871B108
    .4byte Str_871AF14
    .4byte Str_871AD0C
    .4byte Str_871AB48
    .4byte Str_871A96C

_806A6C8:
    .4byte Str_871BC6C
    .4byte Str_871BA10
    .4byte Str_871B798
    .4byte Str_871B548
    .4byte Str_871B2E8

_806A6DC:
    .4byte Str_871CAA8
    .4byte Str_871C7AC
    .4byte Str_871C494
    .4byte Str_871C198
    .4byte Str_871BEAC

_806A6F0:
    .4byte Str_871D578
    .4byte Str_871D388
    .4byte Str_871D190
    .4byte Str_871CF88
    .4byte Str_871CD70

_806A704:
    .4byte Str_871DFC8
    .4byte Str_871DDA4
    .4byte Str_871DB98
    .4byte Str_871D968
    .4byte Str_871D750

_806A718:
    .4byte Str_871EB9C
    .4byte Str_871E924
    .4byte Str_871E6A8
    .4byte Str_871E438
    .4byte Str_871E1C8

_806A72C:
    .4byte Str_871F3E8
    .4byte Str_871F25C
    .4byte Str_871F0F4
    .4byte Str_871EF68
    .4byte Str_871EE0C

_806A740:
    .4byte Str_8720E04
    .4byte Str_87207D4
    .4byte Str_8720188
    .4byte Str_871FB4C
    .4byte Str_871F544

_806A754:
    .4byte Str_8721CEC
    .4byte Str_8721A84
    .4byte Str_872184C
    .4byte Str_8721604
    .4byte Str_87213E4

_806A768:
    .4byte Str_8722FDC
    .4byte Str_8722B80
    .4byte Str_8722764
    .4byte Str_8722330
    .4byte Str_8721F14
.endif

global _806A77C
    .4byte _806A434
    .4byte _806A448
    .4byte _806A45C
    .4byte _806A470
    .4byte _806A484
    .4byte _806A498
    .4byte _806A4AC
    .4byte _806A4C0
    .4byte _806A4D4
    .4byte _806A4E8
    .4byte _806A4FC
    .4byte _806A510
    .4byte _806A524
    .4byte _806A538
    .4byte _806A54C
    .4byte _806A560
    .4byte _806A574
    .4byte _806A588
    .4byte _806A59C
    .4byte _806A5B0
    .4byte _806A5C4
    .4byte _806A5D8
    .4byte _806A5EC
    .4byte _806A600
    .4byte _806A614
    .4byte _806A628
    .4byte _806A63C
    .4byte _806A650
    .4byte _806A664
    .4byte _806A678
    .4byte _806A68C
    .4byte _806A6A0
    .4byte _806A6B4
    .4byte _806A6C8
    .4byte _806A6DC
    .4byte _806A6F0
    .4byte _806A704
    .4byte _806A718
    .4byte _806A72C
    .4byte _806A740
    .4byte _806A754
    .4byte _806A768

    .byte 0x15, 0x00, 0x00, 0x00

.if DEBUG
global _806A828
    .4byte 35955, 0, 0, 0
    .4byte 0, Tilemap_Nintendo, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, Pal_82567C8, 0
    .4byte 0, 58321, 0, 0
    .4byte 0, 0, TileMap_Nelvana, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, Pal_825A44C
    .4byte 0, 0, 15360, 0
    .4byte 0, 0, 0, TileMap_825A64C
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte Pal_825ABBC, Pal_825ADBC, 0, 6160
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 23884, 0, 0, 0
    .4byte 0, TileMap_825AFBC, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, Pal_825ABBC, Pal_825B3C4
    .4byte 0, 36968, 0, 0
    .4byte 0, 0, TileMap_825AFBC, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, Pal_825ABBC
    .4byte Pal_825B5C4, 0, 35697, 0
    .4byte 0, 0, 0, TileMap_825B7C4
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte Pal_825ABBC, Pal_825B3C4, 0, 7816
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8258964, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, Pal_825ABBC, Pal_825B3C4, 0
    .4byte 16557, 0, 0, 0
    .4byte 0, Asset_debug_8258E44, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, Pal_825ABBC, Pal_825B3C4
    .4byte 0, 4272, 0, 0
    .4byte 0, 0, TileMap_825AFBC, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, Pal_825ABBC
    .4byte Pal_825B3C4, 0, 9768, 0
    .4byte 0, 0, 0, TileMap_82C92F8
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_82C9BC4, 0, 0
    .4byte 0, 0, 0, TileMap_82CA490
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_82CAD5C, 0, 0
    .4byte 0, 0, 0, 0
    .4byte Pal_82CB628, Asset_debug_82C3F94, 0, 25611
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, Pal_825ABBC, Pal_825B3C4, 0
    .4byte 48036, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, Pal_825ABBC, 0
    .4byte 0, 42644, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, Pal_825ABBC
    .4byte Pal_825B3C4, 0, 57793, 0
    .4byte 0, 0, 0, TileMap_DRights
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte Pal_825DBF0, 0, 0, 26059
    .4byte 0, 16, 0, 0
    .4byte TileMap_825DDF0, 0, 0, 12
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, Pal_8266460, Pal_825B3C4, 0
    .4byte 57476, 0, 16, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, Pal_825ABBC, Pal_8266660
    .4byte 0, 260, 0, 16
    .4byte 0, 0, TileMap_8266860, 0
    .4byte 0, 12, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, Pal_826EB50
    .4byte 0, 0, 17506, 0
    .4byte 16, 0, 0, TileMap_Atari
    .4byte 0, 0, 12, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte Pal_82725E8, 0, 0, 15878
    .4byte 0, 16, 0, 0
    .4byte TileMap_FullFat, 0, 0, 12
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, Pal_8274708, 0, 0
    .4byte 36733, 0, 0, 0
    .4byte 0, TileMap_8274908, 0, 0
    .4byte 0, 0, 0, TileMap_8282578
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_8282A60, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 27, Pal_825ABBC, Pal_825B3C4
    .4byte 0, 56
.else
global _806A828
    .byte 0x73, 0x8C, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Tilemap_Nintendo
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_82567C8
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0xD1, 0xE3, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_Nelvana
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825A44C
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x00, 0x3C, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_825A64C
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825ADBC
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x10, 0x18, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x4C, 0x5D, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_825AFBC
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x68, 0x90, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_825AFBC
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B5C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x71, 0x8B, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x88, 0x1E, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_825B7C4
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0xAD, 0x40, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0xB0, 0x10, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_825AFBC
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x28, 0x26, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_82C92F8
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_82C9BC4
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_82CA490
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_82CAD5C
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_82CB628
    .4byte Pal_82CB828
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x0B, 0x64, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0xA4, 0xBB, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x94, 0xA6, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0xC1, 0xE1, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_DRights
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825DBF0
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0xCB, 0x65, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_825DDF0
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_8266460
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x84, 0xE0, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_8266660
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x04, 0x01, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8266860
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_826EB50
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x62, 0x44, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_Atari
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_82725E8
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x06, 0x3E, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x10, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_FullFat
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte Pal_8274708
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00

    .byte 0x7D, 0x8F, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8274908
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8282578
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8282A60
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte NULL
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x1B, 0x00, 0x00, 0x00
    .4byte Pal_825ABBC
    .4byte Pal_825B3C4
    .byte 0x00, 0x00, 0x00, 0x00


    .byte 0x38, 0x00, 0x00, 0x00
.endif

.if DEBUG
global LevelDesigns
    .4byte 2262, 0, 0, 0
    .4byte 0, TileMap_84667A4, 0, 0
    .4byte 0, 0, 0, TileMap_84670C0
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8453C2C, 0, 0
    .4byte 0, 0, 0, Asset_debug_8457634
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_845BEA0, Pal_807DA80
    .4byte Geometry_E01S01, 2263, 0, 0
    .4byte 0, 0, TileMap_846E360, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_845D0CC, 0, 0, 0
    .4byte 0, 0, Asset_debug_845FA20, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8457634, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_845BEA0
    .4byte Pal_807DA80, Geometry_E01S02, 2264, 0
    .4byte 0, 0, 0, TileMap_8476AC4
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_84780F8, 0, 0
    .4byte 0, 0, 0, Asset_debug_8468700
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8457634, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_845BEA0, Pal_807DA80, Geometry_E01S03, 2265
    .4byte 0, 0, 0, 0
    .4byte TileMap_847FC10, 0, 0, 0
    .4byte 0, 0, TileMap_8480A90, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8470990, 0, 0, 0
    .4byte 0, 0, Asset_debug_8457634, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_845BEA0, Pal_807DA80, Geometry_E01S04
    .4byte 2266, 0, 0, 0
    .4byte 0, TileMap_8487038, 0, 0
    .4byte 0, 0, 0, TileMap_8488358
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8478AD0, 0, 0
    .4byte 0, 0, 0, Asset_debug_8457634
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 224, Asset_debug_845BEA0, Pal_807DA80
    .4byte Geometry_E01S05, 2267, 0, 0
    .4byte 0, 0, TileMap_848F8C0, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_8490F44, 0, 0, 0
    .4byte 0, 0, Asset_debug_84812E0, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8457634, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_845BEA0
    .4byte Pal_807DA80, Geometry_E01S06, 2268, 0
    .4byte 0, 0, 0, TileMap_8497278
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_84982C0, 0, 0
    .4byte 0, 0, 0, Asset_debug_8488260
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8457634, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_845BEA0, Pal_807DA80, Geometry_E01S07, 52064
    .4byte 0, 0, 0, 0
    .4byte TileMap_849ED80, 0, 0, 0
    .4byte 0, 0, TileMap_84A0204, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8491DF8, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E01S08
    .4byte 52915, 0, 0, 0
    .4byte 0, TileMap_84AC03C, 0, 0
    .4byte 0, 0, 0, TileMap_84ACFFC
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_849ED8C, 0, 0
    .4byte 0, 0, 0, Asset_debug_84A2B84
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_84A4FD8, Pal_807DA80
    .4byte Geometry_E02S01, 52916, 0, 0
    .4byte 0, 0, TileMap_84B4A40, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_84B6110, 0, 0, 0
    .4byte 0, 0, Asset_debug_84A9670, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_84A2B84, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_84A4FD8
    .4byte Pal_807DA80, Geometry_E02S02, 52917, 0
    .4byte 0, 0, 0, TileMap_84BED30
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_84C0418, 0, 0
    .4byte 0, 0, 0, TileMap_84C3960
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84A2B84, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_84A4FD8, Pal_807DA80, Geometry_E02S03, 52918
    .4byte 0, 0, 0, 0
    .4byte TileMap_84CA23C, 0, 0, 0
    .4byte 0, 0, TileMap_84CBAB4, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_84BED44, 0, 0, 0
    .4byte 0, 0, Asset_debug_84A2B84, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_84A4FD8, Pal_807DA80, Geometry_E02S04
    .4byte 52919, 0, 0, 0
    .4byte 0, Asset_debug_84C4DFC, 0, 0
    .4byte 0, 0, 0, Asset_debug_84C6020
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84C8558, 0, 0
    .4byte 0, 0, 0, Asset_debug_84A2B84
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_84A4FD8, Pal_807DA80
    .4byte Geometry_E02S05, 52920, 0, 0
    .4byte 0, 0, TileMap_84DC7C8, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_84DDB60, 0, 0, 0
    .4byte 0, 0, Asset_debug_84D0598, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_84A2B84, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_84A4FD8
    .4byte Pal_807DA80, Geometry_E02S06, 52921, 0
    .4byte 0, 0, 0, Asset_debug_84D5F04 + 0x168
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84D7A5C, 0, 0
    .4byte 0, 0, 0, Asset_debug_84D9F98
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84A2B84, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_84A4FD8, Pal_807DA80, Geometry_E02S07, 44073
    .4byte 0, 0, 0, 0
    .4byte TileMap_84EDF2C, 0, 0, 0
    .4byte 0, 0, TileMap_84EFBEC, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_84E3538, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E02S08
    .4byte 38032, 0, 0, 0
    .4byte 0, TileMap_84F79DC, 0, 0
    .4byte 0, 0, 0, TileMap_84F9668
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84EDB8C, 0, 0
    .4byte 0, 0, 0, Asset_debug_84F4A18
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_84F6E6C, Pal_807DA80
    .4byte Geometry_E03S01, 38033, 0, 0
    .4byte 0, 0, Asset_debug_84F706C, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_8506F34, 0, 0, 0
    .4byte 0, 0, Asset_debug_84F9E98, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_84F4A18, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_84F6E6C
    .4byte Pal_807DA80, Geometry_E03S02, 38034, 0
    .4byte 0, 0, 0, TileMap_850D610
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_850DE48, 0, 0
    .4byte 0, 0, 0, TileMap_850EC84
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84F4A18, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_84F6E6C, Pal_807DA80, Geometry_E03S03, 38035
    .4byte 0, 0, 0, 0
    .4byte TileMap_8511794, 0, 0, 0
    .4byte 0, 0, TileMap_8512AE0, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8506374, 0, 0, 0
    .4byte 0, 0, Asset_debug_84F4A18, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_84F6E6C, Pal_807DA80, Geometry_E03S04
    .4byte 38036, 0, 0, 0
    .4byte 0, TileMap_851A018, 0, 0
    .4byte 0, 0, 0, TileMap_851B9D0
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_850FAA0, 0, 0
    .4byte 0, 0, 0, Asset_debug_84F4A18
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_84F6E6C, Pal_807DA80
    .4byte Geometry_E03S05, 38037, 0, 0
    .4byte 0, 0, Asset_debug_85161F0 + 0x16c, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_8526640, 0, 0, 0
    .4byte 0, 0, TileMap_8528C28, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_84F4A18, 0, 0, 12
    .4byte 0, 0, 228, Asset_debug_84F6E6C
    .4byte Pal_807DA80, Geometry_E03S06, 38038, 0
    .4byte 0, 0, 0, Asset_debug_851FAA4
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_852F7F4, 0, 0
    .4byte 0, 0, 0, Asset_debug_8524770
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_84F4A18, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_84F6E6C, Pal_807DA80, Geometry_E03S07, 36082
    .4byte 0, 0, 0, 0
    .4byte TileMap_8539148, 0, 0, 0
    .4byte 0, 0, TileMap_853BD68, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8531FF4, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E03S08
    .4byte 23149, 0, 0, 0
    .4byte 0, TileMap_8548ADC, 0, 0
    .4byte 0, 0, 0, TileMap_854B20C
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8540748, 0, 0
    .4byte 0, 0, 0, Asset_debug_8547180
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_8549A58, Pal_807DA80
    .4byte Geometry_E04S01, 23150, 0, 0
    .4byte 0, 0, TileMap_8557B14, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_854BD3C, 0, 0, 0
    .4byte 0, 0, Asset_debug_854E970, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8547180, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_8549A58
    .4byte Pal_807DA80, Geometry_E04S02, 23151, 0
    .4byte 0, 0, 0, Asset_debug_8554B60 + 0x134
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8555760 + 0x90, 0, 0
    .4byte 0, 0, 0, TileMap_8564A4C
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8547180, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_8549A58, Pal_807DA80, Geometry_E04S03, 23152
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8559F10, 0, 0, 0
    .4byte 0, 0, Asset_debug_855C6E8, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_85612DC, 0, 0, 0
    .4byte 0, 0, Asset_debug_8547180, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_8549A58, Pal_807DA80, Geometry_E04S04
    .4byte 23153, 0, 0, 0
    .4byte 0, TileMap_8577DA4, 0, 0
    .4byte 0, 0, 0, TileMap_857A66C
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8572368, 0, 0
    .4byte 0, 0, 0, Asset_debug_8547180
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_8549A58, Pal_807DA80
    .4byte Geometry_E04S05, 23154, 0, 0
    .4byte 0, 0, TileMap_8588E78, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_858AE68, 0, 0, 0
    .4byte 0, 0, Asset_debug_85814FC, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8547180, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_8549A58
    .4byte Pal_807DA80, Geometry_E04S06, 23155, 0
    .4byte 0, 0, 0, Asset_debug_8588A38 + 0x10
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8589438 + 0xcc, 0, 0
    .4byte 0, 0, 0, Asset_debug_858A3D8 + 0x1d0
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8547180, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_8549A58, Pal_807DA80, Geometry_E04S07, 28091
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_858D7FC, 0, 0, 0
    .4byte 0, 0, Asset_debug_858FE3C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8592E0C, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 0
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E04S08
    .4byte 8266, 0, 0, 0
    .4byte 0, TileMap_85A809C, 0, 0
    .4byte 0, 0, 0, TileMap_85AB2B8
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_85AFEC4, 0, 0
    .4byte 0, 0, 0, Asset_debug_85AA694
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_85ACAE8, Pal_807DA80
    .4byte Geometry_E05S01, 8267, 0, 0
    .4byte 0, 0, TileMap_85BA75C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_85AFD98, 0, 0, 0
    .4byte 0, 0, Asset_debug_85B48F4, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_85AA694, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_85ACAE8
    .4byte Pal_807DA80, Geometry_E05S02, 8268, 0
    .4byte 0, 0, 0, TileMap_85CB268
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_85C0674, 0, 0
    .4byte 0, 0, 0, Asset_debug_85C4878
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_85AA694, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_85ACAE8, Pal_807DA80, Geometry_E05S03, 8269
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_85CBF00, 0, 0, 0
    .4byte 0, 0, Asset_debug_85CE840, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_85D3294, 0, 0, 0
    .4byte 0, 0, Asset_debug_85AA694, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_85ACAE8, Pal_807DA80, Geometry_E05S04
    .4byte 8270, 0, 0, 0
    .4byte 0, TileMap_85EA3C0, 0, 0
    .4byte 0, 0, 0, TileMap_85ED1A8
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_85E4810, 0, 0
    .4byte 0, 0, 0, Asset_debug_85AA694
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_85ACAE8, Pal_807DA80
    .4byte Geometry_E05S05, 8271, 0, 0
    .4byte 0, 0, TileMap_85FA53C, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_85FBAC4, 0, 0, 0
    .4byte 0, 0, Asset_debug_85F08CC, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_85AA694, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_85ACAE8
    .4byte Pal_807DA80, Geometry_E05S06, 8272, 0
    .4byte 0, 0, 0, TileMap_86023E4
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_8605850, 0, 0
    .4byte 0, 0, 0, Asset_debug_85FEA04
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_85AA694, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_85ACAE8, Pal_807DA80, Geometry_E05S07, 20100
    .4byte 0, 0, 0, 0
    .4byte TileMap_861551C, 0, 0, 0
    .4byte 0, 0, TileMap_861903C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_86126E0, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E05S08
    .4byte 58919, 0, 0, 0
    .4byte 0, TileMap_862B074, 0, 0
    .4byte 0, 0, 0, TileMap_862DA68
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8624A0C, 0, 0
    .4byte 0, 0, 0, Asset_debug_862CFE8
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_86350EC + 0x37c, Pal_807DA80
    .4byte Geometry_E06S01, 58920, 0, 0
    .4byte 0, 0, TileMap_863C1A4, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_863F160, 0, 0, 0
    .4byte 0, 0, Asset_debug_863D07C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_862CFE8, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_86350EC + 0x37c
    .4byte Pal_807DA80, Geometry_E06S02, 58921, 0
    .4byte 0, 0, 0, TileMap_864C6E8
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_864D594, 0, 0
    .4byte 0, 0, 0, TileMap_864F014
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_862CFE8, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_86350EC + 0x37c, Pal_807DA80, Geometry_E06S03, 58922
    .4byte 0, 0, 0, 0
    .4byte TileMap_8652700, 0, 0, 0
    .4byte 0, 0, TileMap_865592C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8653A50, 0, 0, 0
    .4byte 0, 0, Asset_debug_862CFE8, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_86350EC + 0x37c, Pal_807DA80, Geometry_E06S04
    .4byte 58923, 0, 0, 0
    .4byte 0, Asset_debug_865C9D8, 0, 0
    .4byte 0, 0, 0, Asset_debug_865F23C
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_8662E7C, 0, 0
    .4byte 0, 0, 0, Asset_debug_862CFE8
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_86350EC + 0x37c, Pal_807DA80
    .4byte Geometry_E06S05, 58924, 0, 0
    .4byte 0, 0, TileMap_8670C9C, 0
    .4byte 0, 0, 0, 0
    .4byte TileMap_8673880, 0, 0, 0
    .4byte 0, 0, Asset_debug_8671560, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_862CFE8, 0, 0, 12
    .4byte 0, 4294967268, 244, Asset_debug_86350EC + 0x37c
    .4byte Pal_807DA80, Geometry_E06S06, 58925, 0
    .4byte 0, 0, 0, TileMap_867F344
    .4byte 0, 0, 0, 0
    .4byte 0, TileMap_867FF38, 0, 0
    .4byte 0, 0, 0, TileMap_86817D8
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_862CFE8, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_86350EC + 0x37c, Pal_807DA80, Geometry_E06S07, 12109
    .4byte 0, 0, 0, 0
    .4byte TileMap_8684E74, 0, 0, 0
    .4byte 0, 0, TileMap_8686B3C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_8683C1C, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E06S08
    .4byte 44036, 0, 0, 0
    .4byte 0, TileMap_8691AD4, 0, 0
    .4byte 0, 0, 0, TileMap_8694694
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_86923A8, 0, 0
    .4byte 0, 0, 0, Asset_debug_869A0F0
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_869EC10, Pal_807DA80
    .4byte Geometry_E07S01, 44037, 0, 0
    .4byte 0, 0, TileMap_86A2694, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_86A1D20, 0, 0, 0
    .4byte 0, 0, Asset_debug_86A621C, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_869A0F0, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_869EC10
    .4byte Pal_807DA80, Geometry_E07S02, 44038, 0
    .4byte 0, 0, 0, Asset_debug_86AF428 + 0x190
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_86B0FB8 + 0xf4, 0, 0
    .4byte 0, 0, 0, Asset_debug_86B4094 + 0x174
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_869A0F0, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Asset_debug_869EC10, Pal_807DA80, Geometry_E07S03, 44039
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_86BA310 + 0x200, 0, 0, 0
    .4byte 0, 0, Asset_debug_86BC158 + 0x60, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_86BCA10 + 0x20f8, 0, 0, 0
    .4byte 0, 0, Asset_debug_869A0F0, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_869EC10, Pal_807DA80, Geometry_E07S04
    .4byte 44040, 0, 0, 0
    .4byte 0, Asset_debug_86C3E70 + 0x14c, 0, 0
    .4byte 0, 0, 0, TileMap_86C9944
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_86C9B94, 0, 0
    .4byte 0, 0, 0, Asset_debug_869A0F0
    .4byte 0, 0, 12, 0
    .4byte 4294967268, 228, Asset_debug_869EC10, Pal_807DA80
    .4byte Geometry_E07S05, 44041, 0, 0
    .4byte 0, 0, Asset_debug_86D0B38, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_86D2F0C, 0, 0, 0
    .4byte 0, 0, Asset_debug_86D64B4, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_869A0F0, 0, 0, 12
    .4byte 0, 4294967268, 228, Asset_debug_869EC10
    .4byte Pal_807DA80, Geometry_E07S06, 44042, 0
    .4byte 0, 0, 0, Asset_debug_86DDB84
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_86DF684, 0, 0
    .4byte 0, 0, 0, Asset_debug_86E21E0
    .4byte 0, 0, 0, 0
    .4byte 0, Asset_debug_869A0F0, 0, 0
    .4byte 12, 0, 4294967268, 228
    .4byte Pal_86EAFBC, Pal_807DA80, Geometry_E07S07, 4118
    .4byte 0, 0, 0, 0
    .4byte TileMap_86EB1BC, 0, 0, 0
    .4byte 0, 0, TileMap_86EDD90, 0
    .4byte 0, 0, 0, 0
    .4byte Asset_debug_86EF52C, 0, 0, 0
    .4byte 0, 0, Asset_debug_8497E8C, 0
    .4byte 0, 12, 0, 4294967268
    .4byte 228, Asset_debug_849C3E4, Pal_807DA80, Geometry_E07S08
.else
global LevelDesigns
    @ 1 - 1
    .byte 0xD6, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84667A4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84670C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84683E8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S01

    @ 1 - 2
    .byte 0xD7, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846E360
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846F38C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8471CD0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S02

    @ 1 - 3
    .byte 0xD8, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8476AC4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84780F8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_847A7C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S03

    @ 1 - 4
    .byte 0xD9, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_847FC10
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8480A90
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8482860
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S04

    @ 1 - 5
    .byte 0xDA, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8487038
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8488358
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_848A7B0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S05

    @ 1 - 6
    .byte 0xDB, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_848F8C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8490F44
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8492DD0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S06

    @ 1 - 7
    .byte 0xDC, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8497278
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84982C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8499B64
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_846BD0C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_846E160
    .4byte Pal_807DA80
    .4byte Geometry_E01S07

    @ 1 - 8
    .byte 0x60, 0xCB, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_849ED80
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A0204
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A36BC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E01S08

    @ 2 - 1
    .byte 0xB3, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84AC03C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84ACFFC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84AE7E4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S01

    @ 2 - 2
    .byte 0xB4, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B4A40
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B6110
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B8ED8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S02

    @ 2 - 3
    .byte 0xB5, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84BED30
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84C0418
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84C3960
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S03

    @ 2 - 4
    .byte 0xB6, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84CA23C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84CBAB4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84CE3BC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S04

    @ 2 - 5
    .byte 0xB7, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84D4284
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84D5498
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84D79D0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S05

    @ 2 - 6
    .byte 0xB8, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84DC7C8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84DDB60
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84DF7DC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S06

    @ 2 - 7
    .byte 0xB9, 0xCE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84E50C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84E6BC8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84E9210
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84B23EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84B4840
    .4byte Pal_807DA80
    .4byte Geometry_E02S07

    @ 2 - 8
    .byte 0x29, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84EDF2C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84EFBEC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84F25EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E02S08

    @ 3 - 1
    .byte 0x90, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84F79DC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84F9668
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84FCA50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S01

    @ 3 - 2
    .byte 0x91, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8505D40
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8506F34
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8508B60
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S02

    @ 3 - 3
    .byte 0x92, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_850D610
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_850DE48
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_850EC84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S03

    @ 3 - 4
    .byte 0x93, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8511794
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8512AE0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8514E4C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S04

    @ 3 - 5
    .byte 0x94, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_851A018
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_851B9D0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_851E388
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S05

    @ 3 - 6
    .byte 0x95, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8524A58
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8526640
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8528C28
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S06

    @ 3 - 7
    .byte 0x96, 0x94, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_852E1A0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_852F7F4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8532E6C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85036EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8505B40
    .4byte Pal_807DA80
    .4byte Geometry_E03S07

    @ 3 - 8
    .byte 0xF2, 0x8C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8539148
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_853BD68
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8540500
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E03S08

    @ 4 - 1
    .byte 0x6D, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8548ADC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_854B20C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_854EC74
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S01

    @ 4 - 2
    .byte 0x6E, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8557B14
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8559BF8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_855C83C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S02

    @ 4 - 3
    .byte 0x6F, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8562970
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85634CC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8564A4C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S03

    @ 4 - 4
    .byte 0x70, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8567BEC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_856A3C8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_856EFCC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S04

    @ 4 - 5
    .byte 0x71, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8577DA4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_857A66C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_857FDCC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S05

    @ 4 - 6
    .byte 0x72, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8588E78
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_858AE68
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_858ED70
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S06

    @ 4 - 7
    .byte 0x73, 0x5A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85960CC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8596B88
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8597C2C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85554C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_8557914
    .4byte Pal_807DA80
    .4byte Geometry_E04S07

    @ 4 - 8
    .byte 0xBB, 0x6D, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_859AC94
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_859D484
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85A0460
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E04S08

    @ 5 - 1
    .byte 0x4A, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85A809C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85AB2B8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85AFEC4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S01

    @ 5 - 2
    .byte 0x4B, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85BA75C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85BD80C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85C2384
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S02

    @ 5 - 3
    .byte 0x4C, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85CB268
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85CDF04
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85D210C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S03

    @ 5 - 4
    .byte 0x4D, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85D95A8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85DBEEC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85E0940
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S04

    @ 5 - 5
    .byte 0x4E, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85EA3C0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85ED1A8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85F1D30
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S05

    @ 5 - 6
    .byte 0x4F, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85FA53C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85FBAC4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85FDBFC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S06

    @ 5 - 7
    .byte 0x50, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86023E4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8605850
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_860BB44
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_85B7C84
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_85BA55C
    .4byte Pal_807DA80
    .4byte Geometry_E05S07

    @ 5 - 8
    .byte 0x84, 0x4E, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_861551C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_861903C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_861F634
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E05S08

    @ 6 - 1
    .byte 0x27, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_862B074
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_862DA68
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8631774
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S01

    @ 6 - 2
    .byte 0x28, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_863C1A4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_863F160
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8643BB8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S02

    @ 6 - 3
    .byte 0x29, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_864C6E8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_864D594
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_864F014
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S03

    @ 6 - 4
    .byte 0x2A, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8652700
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_865592C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_865A39C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S04

    @ 6 - 5
    .byte 0x2B, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8663134
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8665998
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86695D8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S05

    @ 6 - 6
    .byte 0x2C, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8670C9C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8673880
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8677AE0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S06

    @ 6 - 7
    .byte 0x2D, 0xE6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_867F344
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_867FF38
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86817D8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8639B50
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_863BFA4
    .4byte Pal_807DA80
    .4byte Geometry_E06S07

    @ 6 - 8
    .byte 0x4D, 0x2F, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8684E74
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8686B3C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8689FAC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E06S08

    @ 7 - 1
    .byte 0x04, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8691AD4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_8694694
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86984C8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86A2494
    .4byte Pal_807DA80
    .4byte Geometry_E07S01

    @ 7 - 2
    .byte 0x05, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A2694
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A55A4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A9AC4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86A2494
    .4byte Pal_807DA80
    .4byte Geometry_E07S02

    @ 7 - 3
    .byte 0x06, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86B2CF8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86B47EC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86B7974
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86A2494
    .4byte Pal_807DA80
    .4byte Geometry_E07S03

    @ 7 - 4
    .byte 0x07, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86BDC34
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86BF8DC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86C222C
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86A2494
    .4byte Pal_807DA80
    .4byte Geometry_E07S04

    @ 7 - 5
    .byte 0x08, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86C74F0
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86C9944
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86CD0C8
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86A2494
    .4byte Pal_807DA80
    .4byte Geometry_E07S05

    @ 7 - 6
    .byte 0x09, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86D3E80
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86D6200
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86D9794
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86A2494
    .4byte Pal_807DA80
    .4byte Geometry_E07S06

    @ 7 - 7
    .byte 0x0A, 0xAC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86E0C88
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86E27BC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86E5320
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86A0040
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_86EAFBC
    .4byte Pal_807DA80
    .4byte Geometry_E07S07

    @ 7 - 8
    .byte 0x16, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86EB1BC
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86EDD90
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_86F26A4
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
    .4byte TileMap_84A9564
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x0C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0xE4, 0xFF, 0xFF, 0xFF
    .byte 0xE4
    .byte 0, 0, 0
    .4byte Pal_84ABE3C
    .4byte Pal_807DA80
    .4byte Geometry_E07S08
.endif

.if DEBUG
global TutorialPages
TutorialPages:
    .4byte 3, 3, 3, 3
    .4byte 3, Str_87254B4, Str_8725498, Str_8725474
    .4byte Str_872544C, Str_8725428, Str_8725404, Str_87253DC
    .4byte Str_87253B4, Str_8725394, Str_8725368, Str_872534C
    .4byte Str_8725328, Str_8725304, Str_87252DC, Str_87252B4
    .4byte Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte Str_872529C, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 5, 5, 5
    .4byte 5, 5, Str_872527C, Str_8725258
    .4byte Str_8725224, Str_8725200, Str_87251D0, Str_87251AC
    .4byte Str_8725188, Str_872516C, Str_8725140, Str_872511C
    .4byte Str_8725100, Str_87250E4, Str_87250D0, Str_87250B4
    .4byte Str_8725098, Str_8725080, Str_872506C, Str_8725050
    .4byte Str_8725034, Str_8725018, Str_8724FF8, Str_8724FD8
    .4byte Str_8724FC0, Str_8724FA0, Str_8724F7C, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 1, 1
    .4byte 1, 1, 1, Str_8724F54
    .4byte Str_8724F20, Str_8724EF4, Str_8724ECC, Str_8724E9C
    .4byte Str_8724E94, Str_8724E7C, Str_8724E7C, Str_8724E7C
    .4byte Str_8724E7C, Str_8724E94, Str_8724E64, Str_8724E64
    .4byte Str_8724E64, Str_8724E64, Str_8724E94, Str_872529C
    .4byte Str_872529C, Str_872529C, Str_872529C, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 4
    .4byte 4, 4, 4, 4
    .4byte Str_8724E40, Str_8724E1C, Str_8724DF4, Str_8724DD4
    .4byte Str_8724DBC, Str_8724D9C, Str_8724D7C, Str_8724D58
    .4byte Str_8724D3C, Str_8724D20, Str_8724D00, Str_8724CE0
    .4byte Str_8724CBC, Str_8724C9C, Str_8724C7C, Str_8724C64
    .4byte Str_8724C48, Str_8724C2C, Str_8724C10, Str_8724BF4
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 3, 3, 3, 3
    .4byte 3, Str_8724BD0, Str_8724BA8, Str_8724B7C
    .4byte Str_8724B4C, Str_8724B20, Str_8724AF8, Str_8724AC8
    .4byte Str_8724A8C, Str_8724A64, Str_8724A3C, Str_8724A14
    .4byte Str_87249F8, Str_87249E4, Str_87249B8, Str_8724998
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C
    .4byte Str_872529C, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 2, 2, 2
    .4byte 2, 2, Str_8724978, Str_8724954
    .4byte Str_8724920, Str_87248FC, Str_87248D8, Str_87248C0
    .4byte Str_87248B0, Str_872489C, Str_8724884, Str_8724874
    .4byte Str_8724E94, Str_8724E64, Str_8724E64, Str_8724E64
    .4byte Str_8724E64, Str_8724E94, Str_872529C, Str_872529C
    .4byte Str_872529C, Str_872529C, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 5, 5
    .4byte 5, 5, 5, Str_8724854
    .4byte Str_8724824, Str_87247F8, Str_87247DC, Str_87247A4
    .4byte Str_8724780, Str_8724750, Str_8724730, Str_8724710
    .4byte Str_87246FC, Str_87246EC, Str_87246DC, Str_87246C8
    .4byte Str_87246B8, Str_87246A8, Str_8724688, Str_872465C
    .4byte Str_8724634, Str_8724610, Str_87245F4, Str_87245D8
    .4byte Str_87245B4, Str_872458C, Str_8724570, Str_872454C
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 4
    .4byte 4, 4, 4, 4
    .4byte Str_8724530, Str_8724504, Str_87244D4, Str_87244B4
    .4byte Str_8724488, Str_8724460, Str_8724444, Str_8724424
    .4byte Str_8724404, Str_87243E4, Str_87243C4, Str_872439C
    .4byte Str_8724378, Str_872435C, Str_872433C, Str_8724324
    .4byte Str_8724318, Str_872430C, Str_87242FC, Str_87242EC
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C
    .4byte Str_872529C, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 4, 4, 4, 4
    .4byte 4, Str_87242D4, Str_87242A8, Str_8724274
    .4byte Str_872424C, Str_8724220, Str_87241FC, Str_87241D4
    .4byte Str_87241B0, Str_872418C, Str_8724160, Str_8724138
    .4byte Str_8724110, Str_87240F4, Str_87240CC, Str_87240A4
    .4byte Str_872408C, Str_872407C, Str_8724070, Str_8724060
    .4byte Str_872404C, Str_8724E94, Str_872529C, Str_872529C
    .4byte Str_872529C, Str_872529C, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 2, 2, 2
    .4byte 2, 2, Str_8724030, Str_8724014
    .4byte Str_8723FE4, Str_8723FB8, Str_8723F98, Str_8723F78
    .4byte Str_8723F54, Str_8723F28, Str_8723F10, Str_8723EEC
    .4byte Str_8724E94, Str_8724E64, Str_8724E64, Str_8724E64
    .4byte Str_8724E64, Str_8724E94, Str_872529C, Str_872529C
    .4byte Str_872529C, Str_872529C, Str_8724E94, Str_872529C
    .4byte Str_872529C, Str_872529C, Str_872529C, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 3, 3
    .4byte 3, 3, 3, Str_8723ECC
    .4byte Str_8723E9C, Str_8723E70, Str_8723E44, Str_8723E1C
    .4byte Str_8723DFC, Str_8723DE0, Str_8723DC4, Str_8723DA4
    .4byte Str_8723D84, Str_8723D64, Str_8723D54, Str_8723D40
    .4byte Str_8723D34, Str_8723D28, Str_8724E94, Str_872529C
    .4byte Str_872529C, Str_872529C, Str_872529C, Str_8724E94
    .4byte Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 4
    .4byte 4, 4, 4, 4
    .4byte Str_8723D08, Str_8723CE4, Str_8723CBC, Str_8723C98
    .4byte Str_8723C78, Str_8723C54, Str_8723C2C, Str_8723C00
    .4byte Str_8723BD8, Str_8723BB4, Str_8723B94, Str_8723B74
    .4byte Str_8723B50, Str_8723B2C, Str_8723B08, Str_8723AE0
    .4byte Str_8723AC0, Str_8723AA4, Str_8723A80, Str_8723A64
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C
    .4byte Str_872529C, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 5, 5, 5, 5
    .4byte 5, Str_8723A3C, Str_8723A14, Str_87239E4
    .4byte Str_87239C4, Str_8723994, Str_8723970, Str_872393C
    .4byte Str_8723910, Str_87238F0, Str_87238C8, Str_87238A0
    .4byte Str_8723870, Str_8723850, Str_8723834, Str_8723810
    .4byte Str_87237E8, Str_87237CC, Str_87237A8, Str_8723784
    .4byte Str_8723760, Str_872374C, Str_8723734, Str_872370C
    .4byte Str_87236EC, Str_87236D4, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 4, 4, 4
    .4byte 4, 4, Str_87236BC, Str_87236A0
    .4byte Str_872367C, Str_8723660, Str_8723648, Str_8723624
    .4byte Str_87235FC, Str_87235D4, Str_87235AC, Str_8723584
    .4byte Str_8723564, Str_872353C, Str_8723510, Str_87234F8
    .4byte Str_87234CC, Str_87234A8, Str_8723488, Str_8723464
    .4byte Str_8723444, Str_8723428, Str_8724E94, Str_872529C
    .4byte Str_872529C, Str_872529C, Str_872529C, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0, 0, 0
    .4byte 0, 0
_806D9B8:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8725524
    .4byte Str_8725510, Str_87254FC, Str_87254E8, Str_87254D4
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134666724:
    .4byte SpriteSheet_8282D3C, Str_872555C, Str_872555C, Str_872555C
    .4byte Str_872555C, Str_872555C, 8192, 8192
    .4byte 256, 310, 0, 5
    .4byte SpriteSheet_8282D3C, Str_8725554, Str_8725554, Str_8725554
    .4byte Str_8725554, Str_8725554, 8192, 8192
    .4byte 256, 310, 2, 5
    .4byte SpriteSheet_8282D3C, Str_872554C, Str_872554C, Str_872554C
    .4byte Str_872554C, Str_872554C, 8192, 8192
    .4byte 256, 310, 4, 5
    .4byte SpriteSheet_8282D3C, Str_8725540, Str_8725540, Str_8725540
    .4byte Str_8725540, Str_8725540, 8192, 8192
    .4byte 256, 310, 1, 5
    .4byte SpriteSheet_8282D3C, Str_8725534, Str_8725534, Str_8725534
    .4byte Str_8725534, Str_8725534, 8192, 8192
    .4byte 256, 310, 3, 5
_806DAD4:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_872559C
    .4byte Str_8725590, Str_8725584, Str_8725578, Str_8725564
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134667008:
    .4byte SpriteSheet_82875D4, Str_87255C8, Str_87255C4, Str_87255C0
    .4byte Str_87255BC, Str_87255B8, 8192, 8192
    .4byte 256, 310, 9, 32
    .4byte SpriteSheet_82875D4, Str_87255B4, Str_87255B4, Str_87255AC
    .4byte Str_87255A8, Str_87255B4, 8192, 8192
    .4byte 256, 310, 10, 33
_806DB60:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8725610
    .4byte Str_8725604, Str_87255EC, Str_87255DC, Str_87255CC
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global TutorialPages
TutorialPages:
    .4byte 3, 3, 3, 3, 3
    .4byte Str_87254B4, Str_8725498, Str_8725474, Str_872544C, Str_8725428
    .4byte Str_8725404, Str_87253DC, Str_87253B4, Str_8725394, Str_8725368
    .4byte Str_872534C, Str_8725328, Str_8725304, Str_87252DC, Str_87252B4
    .4byte Str_872529C, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 5, 5, 5, 5, 5
    .4byte Str_872527C, Str_8725258, Str_8725224, Str_8725200, Str_87251D0
    .4byte Str_87251AC, Str_8725188, Str_872516C, Str_8725140, Str_872511C
    .4byte Str_8725100, Str_87250E4, Str_87250D0, Str_87250B4, Str_8725098
    .4byte Str_8725080, Str_872506C, Str_8725050, Str_8725034, Str_8725018
    .4byte Str_8724FF8, Str_8724FD8, Str_8724FC0, Str_8724FA0, Str_8724F7C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 1, 1, 1, 1, 1
    .4byte Str_8724F54, Str_8724F20, Str_8724EF4, Str_8724ECC, Str_8724E9C
    .4byte Str_8724E94, Str_8724E7C, Str_8724E7C, Str_8724E7C, Str_8724E7C
    .4byte Str_8724E94, Str_8724E64, Str_8724E64, Str_8724E64, Str_8724E64
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 4, 4, 4, 4, 4
    .4byte Str_8724E40, Str_8724E1C, Str_8724DF4, Str_8724DD4, Str_8724DBC
    .4byte Str_8724D9C, Str_8724D7C, Str_8724D58, Str_8724D3C, Str_8724D20
    .4byte Str_8724D00, Str_8724CE0, Str_8724CBC, Str_8724C9C, Str_8724C7C
    .4byte Str_8724C64, Str_8724C48, Str_8724C2C, Str_8724C10, Str_8724BF4
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 3, 3, 3, 3, 3
    .4byte Str_8724BD0, Str_8724BA8, Str_8724B7C, Str_8724B4C, Str_8724B20
    .4byte Str_8724AF8, Str_8724AC8, Str_8724A8C, Str_8724A64, Str_8724A3C
    .4byte Str_8724A14, Str_87249F8, Str_87249E4, Str_87249B8, Str_8724998
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 2, 2, 2, 2, 2
    .4byte Str_8724978, Str_8724954, Str_8724920, Str_87248FC, Str_87248D8
    .4byte Str_87248C0, Str_87248B0, Str_872489C, Str_8724884, Str_8724874
    .4byte Str_8724E94, Str_8724E64, Str_8724E64, Str_8724E64, Str_8724E64
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 5, 5, 5, 5, 5
    .4byte Str_8724854, Str_8724824, Str_87247F8, Str_87247DC, Str_87247A4
    .4byte Str_8724780, Str_8724750, Str_8724730, Str_8724710, Str_87246FC
    .4byte Str_87246EC, Str_87246DC, Str_87246C8, Str_87246B8, Str_87246A8
    .4byte Str_8724688, Str_872465C, Str_8724634, Str_8724610, Str_87245F4
    .4byte Str_87245D8, Str_87245B4, Str_872458C, Str_8724570, Str_872454C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 4, 4, 4, 4, 4
    .4byte Str_8724530, Str_8724504, Str_87244D4, Str_87244B4, Str_8724488
    .4byte Str_8724460, Str_8724444, Str_8724424, Str_8724404, Str_87243E4
    .4byte Str_87243C4, Str_872439C, Str_8724378, Str_872435C, Str_872433C
    .4byte Str_8724324, Str_8724318, Str_872430C, Str_87242FC, Str_87242EC
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 4, 4, 4, 4, 4
    .4byte Str_87242D4, Str_87242A8, Str_8724274, Str_872424C, Str_8724220
    .4byte Str_87241FC, Str_87241D4, Str_87241B0, Str_872418C, Str_8724160
    .4byte Str_8724138, Str_8724110, Str_87240F4, Str_87240CC, Str_87240A4
    .4byte Str_872408C, Str_872407C, Str_8724070, Str_8724060, Str_872404C
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 2, 2, 2, 2, 2
    .4byte Str_8724030, Str_8724014, Str_8723FE4, Str_8723FB8, Str_8723F98
    .4byte Str_8723F78, Str_8723F54, Str_8723F28, Str_8723F10, Str_8723EEC
    .4byte Str_8724E94, Str_8724E64, Str_8724E64, Str_8724E64, Str_8724E64
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 3, 3, 3, 3, 3
    .4byte Str_8723ECC, Str_8723E9C, Str_8723E70, Str_8723E44, Str_8723E1C
    .4byte Str_8723DFC, Str_8723DE0, Str_8723DC4, Str_8723DA4, Str_8723D84
    .4byte Str_8723D64, Str_8723D54, Str_8723D40, Str_8723D34, Str_8723D28
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 4, 4, 4, 4, 4
    .4byte Str_8723D08, Str_8723CE4, Str_8723CBC, Str_8723C98, Str_8723C78
    .4byte Str_8723C54, Str_8723C2C, Str_8723C00, Str_8723BD8, Str_8723BB4
    .4byte Str_8723B94, Str_8723B74, Str_8723B50, Str_8723B2C, Str_8723B08
    .4byte Str_8723AE0, Str_8723AC0, Str_8723AA4, Str_8723A80, Str_8723A64
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 5, 5, 5, 5, 5
    .4byte Str_8723A3C, Str_8723A14, Str_87239E4, Str_87239C4, Str_8723994
    .4byte Str_8723970, Str_872393C, Str_8723910, Str_87238F0, Str_87238C8
    .4byte Str_87238A0, Str_8723870, Str_8723850, Str_8723834, Str_8723810
    .4byte Str_87237E8, Str_87237CC, Str_87237A8, Str_8723784, Str_8723760
    .4byte Str_872374C, Str_8723734, Str_872370C, Str_87236EC, Str_87236D4
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL

    .4byte 4, 4, 4, 4, 4
    .4byte Str_87236BC, Str_87236A0, Str_872367C, Str_8723660, Str_8723648
    .4byte Str_8723624, Str_87235FC, Str_87235D4, Str_87235AC, Str_8723584
    .4byte Str_8723564, Str_872353C, Str_8723510, Str_87234F8, Str_87234CC
    .4byte Str_87234A8, Str_8723488, Str_8723464, Str_8723444, Str_8723428
    .4byte Str_8724E94, Str_872529C, Str_872529C, Str_872529C, Str_872529C
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL
    .4byte NULL, NULL, NULL, NULL, NULL


_806D9B8:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725524, Str_8725510, Str_87254FC, Str_87254E8, Str_87254D4
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134666724:
    .4byte SpriteSheet_8282D3C
    .4byte Str_872555C, Str_872555C, Str_872555C, Str_872555C, Str_872555C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x5

    .4byte SpriteSheet_8282D3C
    .4byte Str_8725554, Str_8725554, Str_8725554, Str_8725554, Str_8725554
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x2
    .4byte 0x5

    .4byte SpriteSheet_8282D3C
    .4byte Str_872554C, Str_872554C, Str_872554C, Str_872554C, Str_872554C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x4
    .4byte 0x5

    .4byte SpriteSheet_8282D3C
    .4byte Str_8725540, Str_8725540, Str_8725540, Str_8725540, Str_8725540
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x1
    .4byte 0x5

    .4byte SpriteSheet_8282D3C
    .4byte Str_8725534, Str_8725534, Str_8725534, Str_8725534, Str_8725534
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x3
    .4byte 0x5


_806DAD4:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_872559C, Str_8725590, Str_8725584, Str_8725578, Str_8725564
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134667008:
    .4byte SpriteSheet_82875D4
    .4byte Str_87255C8, Str_87255C4, Str_87255C0, Str_87255BC, Str_87255B8
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x9
    .4byte 0x20

    .4byte SpriteSheet_82875D4
    .4byte Str_87255B4, Str_87255B4, Str_87255AC, Str_87255A8, Str_87255B4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xA
    .4byte 0x21


_806DB60:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725610, Str_8725604, Str_87255EC, Str_87255DC, Str_87255CC
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

.if DEBUG
global _806DB8C
    .4byte Str_8725754, Str_8725748, Str_872573C, Str_8725730
    .4byte Str_8725724, Str_8725700, Str_87256F4, Str_87256E0
    .4byte Str_87256D0, Str_87256C4, Str_87256AC, Str_872569C
    .4byte Str_8725688, Str_8725678, Str_872566C, Str_872565C
    .4byte Str_872564C, Str_872563C, Str_8725630, Str_8725620
_806DBDC:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_872576C
    .4byte Str_872569C, Str_8725688, Str_8725678, Str_872566C
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806DC08:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_87257A4
    .4byte Str_872579C, Str_872578C, Str_8725784, Str_8725778
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806DC34:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_872559C
    .4byte Str_8725590, Str_8725584, Str_8725578, Str_8725564
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134667360:
    .4byte SpriteSheet_82875D4, Str_87255C8, Str_87255C4, Str_87255C0
    .4byte Str_87255BC, Str_87255B8, 8192, 8192
    .4byte 256, 310, 9, 32
    .4byte SpriteSheet_82875D4, Str_87255B4, Str_87255B4, Str_87255AC
    .4byte Str_87255A8, Str_87255B4, 8192, 8192
    .4byte 256, 310, 10, 33
    .4byte SpriteSheet_82875D4, Str_8725818, Str_8725808, Str_87257FC
    .4byte Str_8725818, Str_87257F0, 8192, 8192
    .4byte 256, 310, 1, 24
    .4byte SpriteSheet_82875D4, Str_87257E8, Str_87257D8, Str_87257C8
    .4byte Str_87257BC, Str_87257AC, 8192, 8192
    .4byte 256, 310, 13, 36
_806DD20:
    .4byte 0, 64, 0, 4294967292
    .4byte 0, 1280, 0, 4294967280
    .4byte 32768, 10485766
_806DD48:
    .4byte 0, 128, 0, 32
    .4byte 0, 0, 0, 0
    .4byte 0, 0
_806DD70:
    .4byte 4292870144, 524288, FontStyle_8068900, Str_8725864
    .4byte Str_8725858, Str_8725848, Str_8725834, Str_8725828
    .4byte 240, _806DB8C + 0x194, _806DB8C + 0x1bc
_806DD9C:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_87258AC
    .4byte Str_872589C, Str_8725890, Str_8725880, Str_8725870
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134667720:
    .4byte SpriteSheet_82875D4, Str_87259BC, Str_87259AC, Str_8725998
    .4byte Str_8725988, Str_87259AC, 8192, 8192
    .4byte 256, 310, 0, 23
    .4byte SpriteSheet_82875D4, Str_8725964, Str_8725950, Str_8725940
    .4byte Str_872592C, Str_8725918, 8192, 8192
    .4byte 256, 310, 2, 25
    .4byte SpriteSheet_82875D4, Str_872590C, Str_8725900, Str_87258F0
    .4byte Str_87258E4, Str_87258DC, 8192, 8192
    .4byte 256, 310, 3, 26
    .4byte SpriteSheet_82875D4, Str_87258D4, Str_87258C8, Str_87258BC
    .4byte Str_87258D4, Str_87258B4, 8192, 8192
    .4byte 256, 310, 4, 27
    .4byte SpriteSheet_82875D4, Str_8725818, Str_8725808, Str_87257FC
    .4byte Str_8725818, Str_87257F0, 8192, 8192
    .4byte 256, 310, 1, 24
SubMenu_134667960:
    .4byte SpriteSheet_82875D4, Str_8725A6C, Str_8725A64, Str_8725A6C
    .4byte Str_8725A6C, Str_8725A6C, 8192, 8192
    .4byte 256, 310, 5, 28
    .4byte SpriteSheet_82875D4, Str_8725A58, Str_87257D8, Str_87257C8
    .4byte Str_8725A40, Str_87257AC, 8192, 8192
    .4byte 256, 310, 13, 36
    .4byte SpriteSheet_82875D4, Str_8725A38, Str_8725A2C, Str_8725A20
    .4byte Str_8725A18, Str_8725A08, 8192, 8192
    .4byte 256, 310, 17, 40
    .4byte SpriteSheet_82875D4, Str_87259FC, Str_87259F0, Str_87259E4
    .4byte Str_87259D8, Str_87259D0, 8192, 8192
    .4byte 256, 310, 6, 29
.else
global _806DB8C
    .4byte Str_8725754, Str_8725748, Str_872573C, Str_8725730, Str_8725724
    .4byte Str_8725700, Str_87256F4, Str_87256E0, Str_87256D0, Str_87256C4
    .4byte Str_87256AC, Str_872569C, Str_8725688, Str_8725678, Str_872566C
    .4byte Str_872565C, Str_872564C, Str_872563C, Str_8725630, Str_8725620

_806DBDC:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_872576C, Str_872569C, Str_8725688, Str_872575C, Str_872566C
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806DC08:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_87257A4, Str_872579C, Str_872578C, Str_8725784, Str_8725778
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806DC34:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_872559C, Str_8725590, Str_8725584, Str_8725578, Str_8725564
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134667360:
    .4byte SpriteSheet_82875D4
    .4byte Str_87255C8, Str_87255C4, Str_87255C0, Str_87255BC, Str_87255B8
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x9
    .4byte 0x20

    .4byte SpriteSheet_82875D4
    .4byte Str_87255B4, Str_87255B4, Str_87255AC, Str_87255A8, Str_87255B4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xA
    .4byte 0x21

    .4byte SpriteSheet_82875D4
    .4byte Str_8725818, Str_8725808, Str_87257FC, Str_8725818, Str_87257F0
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x1
    .4byte 0x18

    .4byte SpriteSheet_82875D4
    .4byte Str_87257E8, Str_87257D8, Str_87257C8, Str_87257BC, Str_87257AC
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xD
    .4byte 0x24


_806DD20:
    .byte   0,   0,   0,   0,  64,   0,   0,   0
    .byte   0,   0,   0,   0, 252, 255, 255, 255
    .byte   0,   0,   0,   0,   0,   5,   0,   0
    .byte   0,   0,   0,   0, 240, 255, 255, 255
    .byte   0, 108,   0,   0,   2,   0, 100,   0

_806DD48:
    .byte   0,   0,   0,   0, 128,   0,   0,   0
    .byte   0,   0,   0,   0,  32,   0,   0,   0
    .byte   0,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0,   0,   0,   0,   0
    .byte   0,   0,   0,   0,   0,   0,   0,   0

_806DD70:
    .2byte 0, -32, 0, 8
    .4byte FontStyle_8068900
    .4byte Str_8725864, Str_8725858, Str_8725848, Str_8725834, Str_8725828
    .byte 240,   0,   0,   0
    .4byte _806DD20
    .4byte _806DD48

_806DD9C:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_87258AC, Str_872589C, Str_8725890, Str_8725880, Str_8725870
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134667720:
    .4byte SpriteSheet_82875D4
    .4byte Str_87259BC, Str_87259AC, Str_8725998, Str_8725988, Str_8725974
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x0
    .4byte 0x17

    .4byte SpriteSheet_82875D4
    .4byte Str_8725964, Str_8725950, Str_8725940, Str_872592C, Str_8725918
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x2
    .4byte 0x19

    .4byte SpriteSheet_82875D4
    .4byte Str_872590C, Str_8725900, Str_87258F0, Str_87258E4, Str_87258DC
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x3
    .4byte 0x1A

    .4byte SpriteSheet_82875D4
    .4byte Str_87258D4, Str_87258C8, Str_87258BC, Str_87258D4, Str_87258B4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x4
    .4byte 0x1B

    .4byte SpriteSheet_82875D4
    .4byte Str_8725818, Str_8725808, Str_87257FC, Str_8725818, Str_87257F0
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x1
    .4byte 0x18


SubMenu_134667960:
    .4byte SpriteSheet_82875D4
    .4byte Str_8725A6C, Str_8725A64, Str_8725A6C, Str_8725A6C, Str_8725A6C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x5
    .4byte 0x1C

    .4byte SpriteSheet_82875D4
    .4byte Str_8725A58, Str_87257D8, Str_87257C8, Str_8725A40, Str_87257AC
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xD
    .4byte 0x24

    .4byte SpriteSheet_82875D4
    .4byte Str_8725A38, Str_8725A2C, Str_8725A20, Str_8725A18, Str_8725A08
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x11
    .4byte 0x28

    .4byte SpriteSheet_82875D4
    .4byte Str_87259FC, Str_87259F0, Str_87259E4, Str_87259D8, Str_87259D0
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x6
    .4byte 0x1D
.endif

global _806DF78
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_87258D4, Str_87258C8, Str_87258BC, Str_87258D4, Str_87258B4
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

global _806DFA4
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725A6C, Str_8725A64, Str_8725A6C, Str_8725A6C, Str_8725A6C
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

.if DEBUG
global _806DFD0
    .4byte Str_8725AAC, Str_8725AAC, Str_8725AAC, Str_8725AAC
    .4byte Str_8725AAC, Str_8725A94, Str_8725A8C, Str_8725A84
    .4byte Str_8725A94, Str_8725A74
_806DFF8:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8725AD4
    .4byte Str_8725AC8, Str_8725ABC, Str_8725AD4, Str_8725AB0
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806E024:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8725B28
    .4byte Str_8725B18, Str_8725B08, Str_8725AF0, Str_8725AE0
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134668368:
    .4byte SpriteSheet_82875D4, Str_87255C8, Str_87255C4, Str_87255C0
    .4byte Str_87255BC, Str_87255B8, 8192, 8192
    .4byte 256, 310, 9, 32
    .4byte SpriteSheet_82875D4, Str_87255B4, Str_87255B4, Str_87255AC
    .4byte Str_87255A8, Str_87255B4, 8192, 8192
    .4byte 256, 310, 10, 33
_806E0B0:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8725B68
    .4byte Str_8725B5C, Str_8725B4C, Str_8725B40, Str_8725B34
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global _806DFD0
    .4byte Str_8725AAC, Str_8725AA4, Str_8725AAC, Str_8725A9C, Str_8725AAC
    .4byte Str_8725A94, Str_8725A8C, Str_8725A84, Str_8725A7C, Str_8725A74

_806DFF8:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725AD4, Str_8725AC8, Str_8725ABC, Str_8725AD4, Str_8725AB0
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806E024:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725B28, Str_8725B18, Str_8725B08, Str_8725AF0, Str_8725AE0
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134668368:
    .4byte SpriteSheet_82875D4
    .4byte Str_87255C8, Str_87255C4, Str_87255C0, Str_87255BC, Str_87255B8
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x9
    .4byte 0x20

    .4byte SpriteSheet_82875D4
    .4byte Str_87255B4, Str_87255B4, Str_87255AC, Str_87255A8, Str_87255B4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xA
    .4byte 0x21


_806E0B0:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725B68, Str_8725B5C, Str_8725B4C, Str_8725B40, Str_8725B34
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

.if DEBUG
global _806E0DC
    .4byte Str_8725EF0, Str_8725ECC, Str_8725EA8, Str_8725E8C
    .4byte Str_8725E64, Str_8725E30, Str_8725DF8, Str_8725DC8
    .4byte Str_8725D8C, Str_8725D50, Str_8725D40, Str_8725D2C
    .4byte Str_8725D10, Str_8725CF8, Str_8725CE0
.else
global _806E0DC
    .4byte Str_8725EF0, Str_8725ECC, Str_8725EA8, Str_8725E8C, Str_8725E64
    .4byte Str_8725E30, Str_8725DF8, Str_8725DC8, Str_8725D8C, Str_8725D50
    .4byte Str_8725D40, Str_8725D2C, Str_8725D10, Str_8725CF8, Str_8725CE0
.endif

global _806E12C


global _806E158


global _806E184
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725F70, Str_8725F68, Str_8725F60, Str_8725F58, Str_8725F50
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

.if DEBUG
global SubMenu_134668720
    .4byte SpriteSheet_82875D4, Str_872605C, Str_8726048, Str_8726034
    .4byte Str_8726020, Str_872600C, 8192, 8192
    .4byte 256, 310, 12, 35
    .4byte SpriteSheet_82875D4, Str_8726000, Str_8725FF0, Str_8725FE4
    .4byte Str_8725FD4, Str_8725FC4, 8192, 8192
    .4byte 256, 310, 11, 34
    .4byte SpriteSheet_82875D4, Str_8725FB8, Str_8725FA8, Str_8725F98
    .4byte Str_8725F88, Str_8725F78, 8192, 8192
    .4byte 256, 310, 14, 37
.else
global SubMenu_134668720
    .4byte SpriteSheet_82875D4
    .4byte Str_872605C, Str_8726048, Str_8726034, Str_8726020, Str_872600C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xC
    .4byte 0x23

    .4byte SpriteSheet_82875D4
    .4byte Str_8726000, Str_8725FF0, Str_8725FE4, Str_8725FD4, Str_8725FC4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xB
    .4byte 0x22

    .4byte SpriteSheet_82875D4
    .4byte Str_8725FB8, Str_8725FA8, Str_8725F98, Str_8725F88, Str_8725F78
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xE
    .4byte 0x25
.endif

.if DEBUG
global _806E240
    .4byte Str_87262E0, Str_87262E0, Str_87262E0, Str_87262E0
    .4byte Str_87262E0, Str_87262D4, Str_87262C0, Str_87262B4
    .4byte Str_87262A0, Str_8726290, Str_8726284, Str_8726274
    .4byte Str_8726264, Str_8726254, Str_872624C, Str_8726240
    .4byte Str_8726230, Str_8726224, Str_8726210, Str_87261FC
    .4byte Str_87261F0, Str_87261DC, Str_87261CC, Str_87261C0
    .4byte Str_87261A8, Str_87261A0, Str_8726198, Str_8726190
    .4byte Str_8726188, Str_8726180, Str_8726178, Str_8726170
    .4byte Str_8726160, Str_8726158, Str_8726150, Str_8726144
    .4byte Str_8726138, Str_872612C, Str_8726144, Str_8726120
    .4byte Str_8726114, Str_8726100, Str_87260EC, Str_87260E0
    .4byte Str_87260D0, Str_87260C4, Str_87260B4, Str_872609C
    .4byte Str_8726090, Str_8726080, Str_8726078, Str_872606C
    .4byte Str_8726078, Str_8726078, Str_8726078
.else
global _806E240
    .4byte Str_87262E0, Str_87262E0, Str_87262E0, Str_87262E0, Str_87262E0
    .4byte Str_87262D4, Str_87262C0, Str_87262B4, Str_87262A0, Str_8726290
    .4byte Str_8726284, Str_8726274, Str_8726264, Str_8726254, Str_872624C
    .4byte Str_8726240, Str_8726230, Str_8726224, Str_8726210, Str_87261FC
    .4byte Str_87261F0, Str_87261DC, Str_87261CC, Str_87261C0, Str_87261A8
    .4byte Str_87261A0, Str_8726198, Str_8726190, Str_8726188, Str_8726180
    .4byte Str_8726178, Str_8726170, Str_8726160, Str_8726158, Str_8726150
    .4byte Str_8726144, Str_8726138, Str_872612C, Str_8726144, Str_8726120
    .4byte Str_8726114, Str_8726100, Str_87260EC, Str_87260E0, Str_87260D0
    .4byte Str_87260C4, Str_87260B4, Str_872609C, Str_8726090, Str_8726080
    .4byte Str_8726078, Str_872606C, Str_8726078, Str_8726078, Str_8726078
.endif

.if DEBUG
global _806E31C
    .4byte Str_872632C, Str_8726320, Str_872632C, Str_8726318
    .4byte Str_8726310, Str_8726308, Str_8726300, Str_87262F8
    .4byte Str_8726308, Str_8726300, Str_87262EC, Str_87262EC
    .4byte Str_87262EC, Str_87262EC, Str_87262EC
_806E358:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726360
    .4byte Str_8726354, Str_8726348, Str_872633C, Str_8726334
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806E384:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726394
    .4byte Str_872638C, Str_872637C, Str_8726374, Str_8726368
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global _806E31C
    .4byte Str_872632C, Str_8726320, Str_872632C, Str_8726318, Str_8726310
    .4byte Str_8726308, Str_8726300, Str_87262F8, Str_8726308, Str_8726300
    .4byte Str_87262EC, Str_87262EC, Str_87262EC, Str_87262EC, Str_87262EC

_806E358:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726360, Str_8726354, Str_8726348, Str_872633C, Str_8726334
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806E384:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726394, Str_872638C, Str_872637C, Str_8726374, Str_8726368
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

.if DEBUG
global _806E3B0
    .4byte Str_87264B8, Str_8726470, Str_8726428, Str_87263E4
    .4byte Str_87263A0
SubMenu_134669252:
    .4byte SpriteSheet_82875D4, Str_8726550, Str_8726544, Str_872653C
    .4byte Str_8726530, Str_8726528, 8192, 8192
    .4byte 256, 310, 9, 32
    .4byte SpriteSheet_82875D4, Str_8726520, Str_8726514, Str_8726508
    .4byte Str_8726500, Str_87264F8, 8192, 8192
    .4byte 256, 310, 10, 33
_806E424:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726598
    .4byte Str_8726588, Str_8726574, Str_8726568, Str_8726558
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806E450:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_87265DC
    .4byte Str_87265CC, Str_87265C0, Str_87265B4, Str_87265A0
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134669436:
    .4byte SpriteSheet_82875D4, Str_8726634, Str_872662C, Str_8726624
    .4byte Str_872661C, Str_8726614, 8192, 8192
    .4byte 256, 310, 16, 39
    .4byte SpriteSheet_82875D4, Str_872660C, Str_8726604, Str_87265FC
    .4byte Str_87265F4, Str_87265E8, 8192, 8192
    .4byte 256, 310, 15, 38
_806E4DC:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726654
    .4byte Str_872664C, Str_8726644, Str_8726654, Str_872663C
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
SubMenu_134669576:
    .4byte SpriteSheet_82875D4, Str_872671C, Str_8726714, Str_872670C
    .4byte Str_872671C, Str_872671C, 8192, 8192
    .4byte 256, 310, 18, 41
    .4byte SpriteSheet_82875D4, Str_8726700, Str_87266F4, Str_87266E8
    .4byte Str_8726700, Str_87266E0, 8192, 8192
    .4byte 256, 310, 19, 42
    .4byte SpriteSheet_82875D4, Str_87266D4, Str_87266C8, Str_87266BC
    .4byte Str_87266D4, Str_87266B4, 8192, 8192
    .4byte 256, 310, 20, 43
    .4byte SpriteSheet_82875D4, Str_87266A8, Str_872669C, Str_8726690
    .4byte Str_87266A8, Str_8726688, 8192, 8192
    .4byte 256, 310, 21, 44
    .4byte SpriteSheet_82875D4, Str_872667C, Str_8726670, Str_8726664
    .4byte Str_872667C, Str_872665C, 8192, 8192
    .4byte 256, 310, 22, 45
_806E5F8:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726768
    .4byte Str_8726750, Str_8726740, Str_8726730, Str_8726724
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806E624:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_87267B0
    .4byte Str_87267A0, Str_8726790, Str_8726784, Str_8726778
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global _806E3B0
    .4byte Str_87264B8, Str_8726470, Str_8726428, Str_87263E4, Str_87263A0

SubMenu_134669252:
    .4byte SpriteSheet_82875D4
    .4byte Str_8726550, Str_8726544, Str_872653C, Str_8726530, Str_8726528
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x9
    .4byte 0x20

    .4byte SpriteSheet_82875D4
    .4byte Str_8726520, Str_8726514, Str_8726508, Str_8726500, Str_87264F8
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xA
    .4byte 0x21


_806E424:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726598, Str_8726588, Str_8726574, Str_8726568, Str_8726558
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806E450:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_87265DC, Str_87265CC, Str_87265C0, Str_87265B4, Str_87265A0
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134669436:
    .4byte SpriteSheet_82875D4
    .4byte Str_8726634, Str_872662C, Str_8726624, Str_872661C, Str_8726614
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x10
    .4byte 0x27

    .4byte SpriteSheet_82875D4
    .4byte Str_872660C, Str_8726604, Str_87265FC, Str_87265F4, Str_87265E8
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0xF
    .4byte 0x26


_806E4DC:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726654, Str_872664C, Str_8726644, Str_8726654, Str_872663C
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134669576:
    .4byte SpriteSheet_82875D4
    .4byte Str_872671C, Str_8726714, Str_872670C, Str_872671C, Str_872671C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x12
    .4byte 0x29

    .4byte SpriteSheet_82875D4
    .4byte Str_8726700, Str_87266F4, Str_87266E8, Str_8726700, Str_87266E0
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x13
    .4byte 0x2A

    .4byte SpriteSheet_82875D4
    .4byte Str_87266D4, Str_87266C8, Str_87266BC, Str_87266D4, Str_87266B4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x14
    .4byte 0x2B

    .4byte SpriteSheet_82875D4
    .4byte Str_87266A8, Str_872669C, Str_8726690, Str_87266A8, Str_8726688
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x15
    .4byte 0x2C

    .4byte SpriteSheet_82875D4
    .4byte Str_872667C, Str_8726670, Str_8726664, Str_872667C, Str_872665C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x16
    .4byte 0x2D


_806E5F8:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726768, Str_8726750, Str_8726740, Str_8726730, Str_8726724
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806E624:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_87267B0, Str_87267A0, Str_8726790, Str_8726784, Str_8726778
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

.if DEBUG
global _806E650
    .4byte Str_8726840, Str_8726820, Str_87267FC, Str_87267DC
    .4byte Str_87267BC
_806E664:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8725A38
    .4byte Str_8725A2C, Str_8725A20, Str_8725A18, Str_8725A08
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
_806E690:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726884
    .4byte Str_872687C, Str_8726874, Str_872686C, Str_8726864
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64, 4292870148
    .4byte 262148, FontStyle_806890C, Str_8725AD4, Str_8725AC8
    .4byte Str_8725ABC, Str_8725AD4, Str_8725AB0, 240
    .4byte FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global _806E650
    .4byte Str_8726840, Str_8726820, Str_87267FC, Str_87267DC, Str_87267BC

_806E664:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8725A38, Str_8725A2C, Str_8725A20, Str_8725A18, Str_8725A08
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

_806E690:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726884, Str_872687C, Str_8726874, Str_872686C, Str_8726864
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

    .byte 0x04, 0x00, 0xE0, 0xFF, 0x04, 0x00, 0x04, 0x00
    .4byte FontStyle_806890C
    .4byte Str_8725AD4, Str_8725AC8, Str_8725ABC, Str_8725AD4, Str_8725AB0
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

global _806E6E8
    .4byte Str_87268B8, Str_87268AC, Str_87268B8, Str_872689C, Str_8726888

.if DEBUG
global _806E6FC
    .4byte Str_872690C, Str_87268F8, Str_87268E4, Str_87268D4
    .4byte Str_87268C4
.else
global _806E6FC
    .4byte Str_872690C, Str_87268F8, Str_87268E4, Str_87268D4, Str_87268C4
.endif

.if DEBUG
global _806E710
    .4byte Str_8726954, Str_8726948, Str_8726934, Str_872692C
    .4byte Str_872691C
.else
global _806E710
    .4byte Str_8726954, Str_8726948, Str_8726934, Str_872692C, Str_872691C
.endif

.if DEBUG
global _806E724
    .4byte Str_8726A4C, Str_8726A30, Str_8726A4C, Str_8726A4C
    .4byte Str_8726A10, Str_8726A04, Str_87269F4, Str_8726A04
    .4byte Str_8726A04, Str_87269E0, Str_87269CC, Str_87269B8
    .4byte Str_87269CC, Str_87269CC, Str_87269A8, Str_872699C
    .4byte Str_8726988, Str_872699C, Str_8726974, Str_8726960
    .4byte Str_8726A94, Str_8726A84, Str_8726A78, Str_8726A70
    .4byte Str_8726A60, Str_8726AB4, Str_8726AAC, Str_8726AB4
    .4byte Str_8726AA0, Str_8726AAC, Str_8726598, Str_debug_87231A4
    .4byte Str_8726AC8, Str_debug_872318C, Str_8726ABC
.else
global _806E724
    .4byte Str_8726A4C, Str_8726A30, Str_8726A4C, Str_8726A4C, Str_8726A10
    .4byte Str_8726A04, Str_87269F4, Str_8726A04, Str_8726A04, Str_87269E0
    .4byte Str_87269CC, Str_87269B8, Str_87269CC, Str_87269CC, Str_87269A8
    .4byte Str_872699C, Str_8726988, Str_872699C, Str_8726974, Str_8726960
    .4byte Str_8726A94, Str_8726A84, Str_8726A78, Str_8726A70, Str_8726A60
    .4byte Str_8726AB4, Str_8726AAC, Str_8726AB4, Str_8726AA0, Str_8726AAC
    .4byte Str_8726598, Str_8726588, Str_8726AC8, Str_8726568, Str_8726ABC
.endif

global _806E7B0
    .4byte Str_8726B28, Str_8726B1C, Str_8726B14, Str_8726B08, Str_8726AFC

global _806E7C4
    .4byte NULL, NULL, NULL
    .4byte Str_8726AF4, Str_8726AEC, Str_8726AE4, Str_8726ADC, Str_8726AD4
    .byte 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

.if DEBUG
global _806E810
    .4byte Str_8726550, Str_8726544, Str_872653C, Str_8726530
    .4byte Str_8726528, 0, 0, 0
.else
global _806E810
    .4byte Str_8726550, Str_8726544, Str_872653C, Str_8726530, Str_8726528

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
.endif

global _806E830
    .4byte Str_8726AF4, Str_8726AEC, Str_8726AE4, Str_8726ADC, Str_8726AD4

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00

global _806E870
    .4byte Str_8726768, Str_8726750, Str_8726740, Str_8726730, Str_8726724

    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00

.if DEBUG
global _806E8B0
    .4byte Str_872632C, Str_8726320, Str_872632C, Str_8726318
    .4byte Str_8726310
.else
global _806E8B0
    .4byte Str_872632C, Str_8726320, Str_872632C, Str_8726318, Str_8726310
.endif

global _806E8C4
    .4byte Str_8726B60, Str_8726B54, Str_8726B48, Str_8726B3C, Str_8726B30

global _806E8D8
    .4byte Str_8726C1C, Str_8726C10, Str_8726C04, Str_8726BF8, Str_8726BEC
    .4byte Str_8726BE4, Str_8726BD8, Str_8726BC8, Str_8726BB8, Str_8726BAC
    .4byte Str_8726BA0, Str_8726B94, Str_8726B84, Str_8726B78, Str_8726B6C

.if DEBUG
global _806E914
    .4byte Str_872565C, Str_872564C, Str_872563C, Str_8725630
    .4byte Str_8725620, Str_8726C44, Str_87256F4, Str_87256E0
    .4byte Str_87256D0, Str_87256C4, Str_8726C28, Str_872569C
    .4byte Str_8725688, Str_8725678, Str_872566C
_806E950:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726C8C
    .4byte Str_8726C80, Str_8726C74, Str_8726C68, Str_8726C5C
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global _806E914
    .4byte Str_872565C, Str_872564C, Str_872563C, Str_8726C50, Str_8725620
    .4byte Str_8726C44, Str_87256F4, Str_87256E0, Str_8726C34, Str_87256C4
    .4byte Str_8726C28, Str_872569C, Str_8725688, Str_872575C, Str_872566C

_806E950:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726C8C, Str_8726C80, Str_8726C74, Str_8726C68, Str_8726C5C
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

.if DEBUG
global _806E97C
    .4byte Str_8726EEC, Str_8726EE4, Str_8726EDC, Str_8726ED4
    .4byte Str_8726ECC, Str_8726EC0, Str_8726EB0, Str_8726EA4
    .4byte Str_8726E94, Str_8726E80, Str_8726E74, Str_8726E68
    .4byte Str_8726E5C, Str_8726E50, Str_8726E44, Str_8726E30
    .4byte Str_8726E1C, Str_8726E04, Str_8726DF0, Str_8726DDC
    .4byte Str_8726DCC, Str_8726DB4, Str_8726DA4, Str_8726D90
    .4byte Str_8726D78, Str_872690C, Str_87268F8, Str_87268E4
    .4byte Str_87268D4, Str_87268C4, Str_8726D68, Str_8726D54
    .4byte Str_8726D3C, Str_8726D2C, Str_8726D1C, Str_8726D10
    .4byte Str_8726CFC, Str_8726CF0, Str_8726CE0, Str_8726CD0
    .4byte Str_8726CC8, Str_8726CBC, Str_8726CAC, Str_8726CA0
    .4byte Str_8726C94
_806EA30:
    .4byte 4292870148, 262148, FontStyle_806890C, Str_8726C8C
    .4byte Str_8726C80, Str_8726C74, Str_8726C68, Str_8726C5C
    .4byte 240, FontStyle_8068918 + 0x3c, FontStyle_8068918 + 0x64
.else
global _806E97C
    .4byte Str_8726EEC, Str_8726EE4, Str_8726EDC, Str_8726ED4, Str_8726ECC
    .4byte Str_8726EC0, Str_8726EB0, Str_8726EA4, Str_8726E94, Str_8726E80
    .4byte Str_8726E74, Str_8726E68, Str_8726E5C, Str_8726E50, Str_8726E44
    .4byte Str_8726E30, Str_8726E1C, Str_8726E04, Str_8726DF0, Str_8726DDC
    .4byte Str_8726DCC, Str_8726DB4, Str_8726DA4, Str_8726D90, Str_8726D78
    .4byte Str_872690C, Str_87268F8, Str_87268E4, Str_87268D4, Str_87268C4
    .4byte Str_8726D68, Str_8726D54, Str_8726D3C, Str_8726D2C, Str_8726D1C
    .4byte Str_8726D10, Str_8726CFC, Str_8726CF0, Str_8726CE0, Str_8726CD0
    .4byte Str_8726CC8, Str_8726CBC, Str_8726CAC, Str_8726CA0, Str_8726C94

_806EA30:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_8726C8C, Str_8726C80, Str_8726C74, Str_8726C68, Str_8726C5C
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C
.endif

global _806EA5C
    .4byte Str_8726634, Str_872662C, Str_8726624, Str_872661C, Str_8726614

global _806EA70
    .4byte Str_872660C, Str_8726604, Str_87265FC, Str_87265F4, Str_87265E8

_806EA84:
    .2byte 4, -32, 4, 4
    .4byte FontStyle_806890C
    .4byte Str_87259FC, Str_87259F0, Str_87259E4, Str_87259D8, Str_87259D0
    .byte 240,   0,   0,   0
    .4byte _8068954
    .4byte _806897C

SubMenu_134671024:
    .4byte SpriteSheet_82875D4
    .4byte Str_8726F78, Str_8726F68, Str_8726F58, Str_8726F48, Str_8726F3C
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x8
    .4byte 0x1F

    .4byte SpriteSheet_82875D4
    .4byte Str_8726F30, Str_8726F20, Str_8726F10, Str_8726F00, Str_8726EF4
    .4byte 0x2000
    .4byte 0x2000
    .4byte 0x100
    .4byte 0x136
    .4byte 0x7
    .4byte 0x1E


_806EB10:
    .incbin "data/unk-806eb10.bin"

    .byte 0x00, 0x00

global Unk_806F934
    .4byte _806EB10
    .4byte 1809
    .byte 0x04, 0x00, 0x05, 0x00, 0x02, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_806F95C:
    .incbin "data/unk-806f95c.bin"

    .byte 0x00, 0x00

global Unk_806FFE8
    .4byte _806F95C
    .4byte 837
    .byte 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_8070010:
    .incbin "data/unk-8070010.bin"

    .byte 0x00, 0x00

global Unk_80708D4
    .4byte _8070010
    .4byte 1121
    .byte 0x01, 0x00, 0x01, 0x00, 0x02, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_80708FC:
    .incbin "data/unk-80708fc.bin"

global Unk_8071134
    .4byte _80708FC
    .4byte 1052
    .byte 0x02, 0x00, 0x04, 0x00, 0x03, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_807115C:
    .incbin "data/unk-807115c.bin"

global Unk_8071B54
    .4byte _807115C
    .4byte 1276
    .byte 0x03, 0x00, 0x06, 0x00, 0x03, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_8071B7C:
    .incbin "data/unk-8071b7c.bin"

    .byte 0x00, 0x00

global Unk_8072950
    .4byte _8071B7C
    .4byte 1769
    .byte 0x06, 0x00, 0x05, 0x00, 0x02, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_8072978:
    .incbin "data/unk-8072978.bin"

    .byte 0x00, 0x00

global Unk_8073720
    .4byte _8072978
    .4byte 1747
    .byte 0x05, 0x00, 0x03, 0x00, 0x03, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_8073748:
    .incbin "data/unk-8073748.bin"

    .byte 0x00, 0x00

global Unk_8074184
    .4byte _8073748
    .4byte 1309
    .byte 0x07, 0x00, 0x02, 0x00, 0x03, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

_80741AC:
    .incbin "data/unk-80741ac.bin"

global Unk_8074D14
    .4byte _80741AC
    .4byte 1460
    .byte 0x08, 0x00, 0x03, 0x00, 0x03, 0x00, 0x02, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

