.syntax divided
.text
.thumb
.global debug_sub_0805196C
.type debug_sub_0805196C, %function
.thumb_func
debug_sub_0805196C:
	push {r4, r5, r6, r7, lr} @ 0x0805196c
	mov r7, r10 @ 0x0805196e
	mov r6, r9 @ 0x08051970
	mov r5, r8 @ 0x08051972
	push {r5, r6, r7} @ 0x08051974
	add sp, #-0x018 @ 0x08051976
	ldr r4, [sp, #0x038] @ 0x08051978
	mov r9, r4 @ 0x0805197a
	ldr r4, [r1, #0x08] @ 0x0805197c
	ldr r5, [r2, #0x0C] @ 0x0805197e
	mov r8, r5 @ 0x08051980
	add r4, r8 @ 0x08051982
	asr r4, r4, #0x0B @ 0x08051984
	mov r10, r4 @ 0x08051986
	ldr r4, [r1, #0x0C] @ 0x08051988
	ldr r6, [r2, #0x10] @ 0x0805198a
	add r1, r4, r6 @ 0x0805198c
	asr r1, r1, #0x0B @ 0x0805198e
	mov r12, r1 @ 0x08051990
	asr r5, r5, #0x0B @ 0x08051992
	mov r1, r10 @ 0x08051994
	sub r5, r1, r5 @ 0x08051996
	asr r2, r6, #0x0B @ 0x08051998
	mov r1, r12 @ 0x0805199a
	sub r1, r1, r2 @ 0x0805199c
	str r1, [sp, #0x010] @ 0x0805199e
	mov r2, #0xE0 @ 0x080519a0
	lsl r2, r2, #0x01 @ 0x080519a2
	add r3, r3, r2 @ 0x080519a4
	ldrb r3, [r3, #0x00] @ 0x080519a6
	str r3, [sp, #0x00C] @ 0x080519a8
	ldr r1, .L_08051A2C @ 0x080519aa
	ldr r3, [r1, #0x00] @ 0x080519ac
	ldr r1, .L_08051A30 @ 0x080519ae
	add r7, r3, r1 @ 0x080519b0
	lsl r5, r5, #0x0B @ 0x080519b2
	mov r1, #0xE0 @ 0x080519b4
	lsl r1, r1, #0x03 @ 0x080519b6
	mov r2, r8 @ 0x080519b8
	and r2, r1 @ 0x080519ba
	sub r5, r5, r2 @ 0x080519bc
	mov r8, r5 @ 0x080519be
	ldr r5, [sp, #0x010] @ 0x080519c0
	lsl r2, r5, #0x0B @ 0x080519c2
	and r6, r1 @ 0x080519c4
	sub r2, r2, r6 @ 0x080519c6
	sub r4, r4, r2 @ 0x080519c8
	asr r4, r4, #0x08 @ 0x080519ca
	add r4, #0x08 @ 0x080519cc
	add r4, r9 @ 0x080519ce
	asr r4, r4, #0x03 @ 0x080519d0
	mov r9, r4 @ 0x080519d2
	mov r1, r8 @ 0x080519d4
	str r1, [r0, #0x08] @ 0x080519d6
	str r2, [r0, #0x0C] @ 0x080519d8
	ldr r0, [r7, #0x00] @ 0x080519da
	cmp r10, r0 @ 0x080519dc
	bne .L_080519E6 @ 0x080519de
	ldr r0, [r7, #0x04] @ 0x080519e0
	cmp r12, r0 @ 0x080519e2
	beq .L_08051A3C @ 0x080519e4
.L_080519E6:
	ldr r0, [r7, #0x0C] @ 0x080519e6
	mov r2, r9 @ 0x080519e8
	sub r4, r0, r2 @ 0x080519ea
	mov r5, r10 @ 0x080519ec
	str r5, [r7, #0x00] @ 0x080519ee
	mov r0, r12 @ 0x080519f0
	str r0, [r7, #0x04] @ 0x080519f2
	str r2, [r7, #0x0C] @ 0x080519f4
	mov r1, #0x86 @ 0x080519f6
	lsl r1, r1, #0x03 @ 0x080519f8
	add r0, r3, r1 @ 0x080519fa
	str r2, [sp, #0x000] @ 0x080519fc
	ldr r1, [sp, #0x00C] @ 0x080519fe
	sub r1, #0x01 @ 0x08051a00
	str r1, [sp, #0x004] @ 0x08051a02
	ldr r1, .L_08051A34 @ 0x08051a04
	str r1, [sp, #0x008] @ 0x08051a06
	mov r1, r10 @ 0x08051a08
	mov r2, r12 @ 0x08051a0a
	mov r3, #0x08 @ 0x08051a0c
	bl sub_805EF18 @ 0x08051a0e
	cmp r4, #0x00 @ 0x08051a12
	ble .L_08051A8A @ 0x08051a14
	ldr r0, .L_08051A38 @ 0x08051a16
	mov r2, r9 @ 0x08051a18
	lsl r1, r2, #0x08 @ 0x08051a1a
	ldr r3, .L_08051A34 @ 0x08051a1c
	add r1, r1, r3 @ 0x08051a1e
	lsl r2, r4, #0x08 @ 0x08051a20
	ldr r3, [r0, #0x00] @ 0x08051a22
	mov r0, #0x00 @ 0x08051a24
	bl _call_via_r3 @ 0x08051a26
	b .L_08051A8A @ 0x08051a2a
.L_08051A2C:
	.4byte 0x03001000
.L_08051A30:
	.4byte 0x00001538
.L_08051A34:
	.4byte 0x06012000
.L_08051A38:
	.4byte 0x0807c140
.L_08051A3C:
	ldr r2, [r7, #0x0C] @ 0x08051a3c
	cmp r9, r2 @ 0x08051a3e
	ble .L_08051A70 @ 0x08051a40
	mov r4, r9 @ 0x08051a42
	sub r1, r4, r2 @ 0x08051a44
	mov r5, #0x86 @ 0x08051a46
	lsl r5, r5, #0x03 @ 0x08051a48
	add r0, r3, r5 @ 0x08051a4a
	add r2, r12 @ 0x08051a4c
	str r1, [sp, #0x000] @ 0x08051a4e
	ldr r1, [sp, #0x00C] @ 0x08051a50
	sub r1, #0x01 @ 0x08051a52
	str r1, [sp, #0x004] @ 0x08051a54
	ldr r1, [r7, #0x0C] @ 0x08051a56
	lsl r1, r1, #0x08 @ 0x08051a58
	ldr r3, .L_08051A6C @ 0x08051a5a
	add r1, r1, r3 @ 0x08051a5c
	str r1, [sp, #0x008] @ 0x08051a5e
	mov r1, r10 @ 0x08051a60
	mov r3, #0x08 @ 0x08051a62
	bl sub_805EF18 @ 0x08051a64
	str r4, [r7, #0x0C] @ 0x08051a68
	b .L_08051A8A @ 0x08051a6a
.L_08051A6C:
	.4byte 0x06012000
.L_08051A70:
	cmp r9, r2 @ 0x08051a70
	bge .L_08051A8A @ 0x08051a72
	ldr r0, .L_08051A9C @ 0x08051a74
	mov r4, r9 @ 0x08051a76
	lsl r1, r4, #0x08 @ 0x08051a78
	ldr r5, .L_08051AA0 @ 0x08051a7a
	add r1, r1, r5 @ 0x08051a7c
	sub r2, r2, r4 @ 0x08051a7e
	lsl r2, r2, #0x08 @ 0x08051a80
	ldr r3, [r0, #0x00] @ 0x08051a82
	mov r0, #0x00 @ 0x08051a84
	bl _call_via_r3 @ 0x08051a86
.L_08051A8A:
	add sp, #0x018 @ 0x08051a8a
	pop {r3, r4, r5} @ 0x08051a8c
	mov r8, r3 @ 0x08051a8e
	mov r9, r4 @ 0x08051a90
	mov r10, r5 @ 0x08051a92
	pop {r4, r5, r6, r7} @ 0x08051a94
	pop {r0} @ 0x08051a96
	bx r0 @ 0x08051a98
	.align 2, 0
.L_08051A9C:
	.4byte 0x0807c140
.L_08051AA0:
	.4byte 0x06012000
.size debug_sub_0805196C, . - debug_sub_0805196C
