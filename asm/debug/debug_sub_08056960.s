.syntax divided
.text
.thumb
.global debug_sub_08056960
.type debug_sub_08056960, %function
	.align 2, 0
.thumb_func
debug_sub_08056960:
	push {r4, r5, r6, r7, lr} @ 0x08056960
	mov r7, r9 @ 0x08056962
	mov r6, r8 @ 0x08056964
	push {r6, r7} @ 0x08056966
	add sp, #-0x004 @ 0x08056968
	add r7, r0, #0x0 @ 0x0805696a
	ldr r0, .L_08056A00 @ 0x0805696c
	ldr r6, [r0, #0x00] @ 0x0805696e
	ldr r1, .L_08056A04 @ 0x08056970
	add r0, r6, r1 @ 0x08056972
	ldr r2, .L_08056A08 @ 0x08056974
	add r3, r6, r2 @ 0x08056976
	add r1, #0x04 @ 0x08056978
	add r1, r1, r6 @ 0x0805697a
	mov r9, r1 @ 0x0805697c
	ldr r5, [r7, #0x00] @ 0x0805697e
	ldr r0, [r0, #0x00] @ 0x08056980
	cmp r0, #0x00 @ 0x08056982
	beq .L_080569F0 @ 0x08056984
	ldr r1, [r5, #0x04] @ 0x08056986
	asr r1, r1, #0x05 @ 0x08056988
	ldr r2, [r5, #0x08] @ 0x0805698a
	asr r2, r2, #0x05 @ 0x0805698c
	add r0, r3, #0x0 @ 0x0805698e
	bl GetQuadTreeNodeForPos @ 0x08056990
	add r1, r0, #0x0 @ 0x08056994
	add r4, r5, #0x0 @ 0x08056996
	add r4, #0x94 @ 0x08056998
	ldr r2, [r4, #0x00] @ 0x0805699a
	mov r8, r2 @ 0x0805699c
	mov r2, #0xEB @ 0x0805699e
	lsl r2, r2, #0x04 @ 0x080569a0
	add r0, r6, r2 @ 0x080569a2
	str r0, [r4, #0x00] @ 0x080569a4
	cmp r1, #0x00 @ 0x080569a6
	beq .L_080569B8 @ 0x080569a8
	str r1, [sp, #0x000] @ 0x080569aa
	add r0, r5, #0x0 @ 0x080569ac
	mov r1, r9 @ 0x080569ae
	mov r2, #0x00 @ 0x080569b0
	mov r3, #0x00 @ 0x080569b2
	bl sub_805C9A4 @ 0x080569b4
.L_080569B8:
	mov r0, r8 @ 0x080569b8
	str r0, [r4, #0x00] @ 0x080569ba
	mov r1, #0x80 @ 0x080569bc
	lsl r1, r1, #0x12 @ 0x080569be
	add r0, r7, #0x0 @ 0x080569c0
	bl RiderHasFlag @ 0x080569c2
	lsl r0, r0, #0x18 @ 0x080569c6
	cmp r0, #0x00 @ 0x080569c8
	bne .L_080569F0 @ 0x080569ca
	mov r1, #0xE1 @ 0x080569cc
	lsl r1, r1, #0x01 @ 0x080569ce
	add r0, r7, r1 @ 0x080569d0
	ldrb r0, [r0, #0x00] @ 0x080569d2
	lsl r1, r0, #0x02 @ 0x080569d4
	mov r2, #0xE3 @ 0x080569d6
	lsl r2, r2, #0x04 @ 0x080569d8
	add r0, r6, r2 @ 0x080569da
	add r0, r0, r1 @ 0x080569dc
	ldr r2, [r0, #0x00] @ 0x080569de
	add r0, r5, #0x0 @ 0x080569e0
	mov r1, r9 @ 0x080569e2
	bl sub_80577D8 @ 0x080569e4
	add r0, #0x40 @ 0x080569e8
	ldr r2, .L_08056A0C @ 0x080569ea
	add r1, r7, r2 @ 0x080569ec
	strb r0, [r1, #0x00] @ 0x080569ee
.L_080569F0:
	add sp, #0x004 @ 0x080569f0
	pop {r3, r4} @ 0x080569f2
	mov r8, r3 @ 0x080569f4
	mov r9, r4 @ 0x080569f6
	pop {r4, r5, r6, r7} @ 0x080569f8
	pop {r0} @ 0x080569fa
	bx r0 @ 0x080569fc
	.align 2, 0
.L_08056A00:
	.4byte 0x03001000
.L_08056A04:
	.4byte 0x00000cb8
.L_08056A08:
	.4byte 0x00000dd8
.L_08056A0C:
	.4byte 0x000001c3
.size debug_sub_08056960, . - debug_sub_08056960
