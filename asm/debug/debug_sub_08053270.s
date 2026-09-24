.syntax divided
.text
.thumb
.global debug_sub_08053270
.type debug_sub_08053270, %function
.thumb_func
debug_sub_08053270:
	ldr r1, .L_0805327C @ 0x08053270
	ldr r1, [r1, #0x00] @ 0x08053272
	ldr r2, .L_08053280 @ 0x08053274
	add r1, r1, r2 @ 0x08053276
	str r0, [r1, #0x00] @ 0x08053278
	bx lr @ 0x0805327a
.L_0805327C:
	.4byte 0x03001000
.L_08053280:
	.4byte 0x00000654
.size debug_sub_08053270, . - debug_sub_08053270
