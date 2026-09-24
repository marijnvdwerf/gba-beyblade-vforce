.syntax divided
.text
.thumb
.global debug_sub_0805686C
.type debug_sub_0805686C, %function
.thumb_func
debug_sub_0805686C:
	push {r4, r5, r6, r7, lr} @ 0x0805686c
	add sp, #-0x008 @ 0x0805686e
	ldr r0, .L_08056894 @ 0x08056870
	ldr r6, [r0, #0x00] @ 0x08056872
	ldr r0, .L_08056898 @ 0x08056874
	add r7, r6, r0 @ 0x08056876
	bl getSomeLevelID @ 0x08056878
	mov r1, #0xCC @ 0x0805687c
	mul r1, r0 @ 0x0805687e
	ldr r0, .L_0805689C @ 0x08056880
	add r5, r1, r0 @ 0x08056882
	ldr r1, [r5, #0x34] @ 0x08056884
	str r1, [r7, #0x00] @ 0x08056886
	cmp r1, #0x00 @ 0x08056888
	bne .L_080568A4 @ 0x0805688a
	ldr r0, .L_080568A0 @ 0x0805688c
	bl printf @ 0x0805688e
	b .L_08056956 @ 0x08056892
.L_08056894:
	.4byte 0x03001000
.L_08056898:
	.4byte 0x00000cb8
.L_0805689C:
	.4byte 0x080744e4
.L_080568A0:
	.4byte 0x08729118
.L_080568A4:
	ldr r2, .L_080568FC @ 0x080568a4
	add r4, r6, r2 @ 0x080568a6
	add r0, r4, #0x0 @ 0x080568a8
	bl getLevelGeometryAddresses @ 0x080568aa
	ldr r1, [r5, #0x38] @ 0x080568ae
	cmp r1, #0x00 @ 0x080568b0
	beq .L_080568BA @ 0x080568b2
	add r0, r4, #0x0 @ 0x080568b4
	bl StoreMetadataAddr @ 0x080568b6
.L_080568BA:
	ldr r3, .L_08056900 @ 0x080568ba
	add r0, r6, r3 @ 0x080568bc
	mov r3, #0xA0 @ 0x080568be
	lsl r3, r3, #0x04 @ 0x080568c0
	mov r1, #0x80 @ 0x080568c2
	lsl r1, r1, #0x02 @ 0x080568c4
	str r1, [sp, #0x000] @ 0x080568c6
	mov r1, #0x20 @ 0x080568c8
	str r1, [sp, #0x004] @ 0x080568ca
	add r1, r4, #0x0 @ 0x080568cc
	mov r2, #0x05 @ 0x080568ce
	bl initQuadTree @ 0x080568d0
	mov r1, #0xEB @ 0x080568d4
	lsl r1, r1, #0x04 @ 0x080568d6
	add r0, r6, r1 @ 0x080568d8
	ldr r2, .L_08056904 @ 0x080568da
	mov r1, #0x00 @ 0x080568dc
	mov r3, #0x00 @ 0x080568de
	bl sub_805E50C @ 0x080568e0
	ldr r0, .L_08056908 @ 0x080568e4
	mov r2, #0xE3 @ 0x080568e6
	lsl r2, r2, #0x04 @ 0x080568e8
	add r1, r6, r2 @ 0x080568ea
	ldr r3, [r0, #0x00] @ 0x080568ec
	mov r0, #0x00 @ 0x080568ee
	mov r2, #0x80 @ 0x080568f0
	bl _call_via_r3 @ 0x080568f2
	ldr r4, [r7, #0x10] @ 0x080568f6
	mov r5, #0x00 @ 0x080568f8
	b .L_0805694E @ 0x080568fa
.L_080568FC:
	.4byte 0x00000cbc
.L_08056900:
	.4byte 0x00000dd8
.L_08056904:
	.4byte 0x08056a45
.L_08056908:
	.4byte 0x0807c140
.L_0805690C:
	ldrb r3, [r4, #0x0F] @ 0x0805690c
	cmp r3, #0x93 @ 0x0805690e
	bne .L_0805694A @ 0x08056910
	ldrh r0, [r4, #0x16] @ 0x08056912
	cmp r0, #0x1F @ 0x08056914
	bls .L_08056928 @ 0x08056916
	ldrh r1, [r4, #0x16] @ 0x08056918
	ldr r0, .L_08056924 @ 0x0805691a
	mov r2, #0x20 @ 0x0805691c
	bl printf @ 0x0805691e
	b .L_0805694A @ 0x08056922
.L_08056924:
	.4byte 0x08729160
.L_08056928:
	ldrh r2, [r4, #0x16] @ 0x08056928
	lsl r0, r2, #0x02 @ 0x0805692a
	mov r3, #0xBC @ 0x0805692c
	lsl r3, r3, #0x01 @ 0x0805692e
	add r1, r7, r3 @ 0x08056930
	add r1, r1, r0 @ 0x08056932
	ldr r0, [r1, #0x00] @ 0x08056934
	cmp r0, #0x00 @ 0x08056936
	beq .L_08056948 @ 0x08056938
	ldr r0, .L_08056944 @ 0x0805693a
	add r1, r2, #0x0 @ 0x0805693c
	bl printf @ 0x0805693e
	b .L_0805694A @ 0x08056942
.L_08056944:
	.4byte 0x087291c4
.L_08056948:
	str r4, [r1, #0x00] @ 0x08056948
.L_0805694A:
	add r4, #0x20 @ 0x0805694a
	add r5, #0x01 @ 0x0805694c
.L_0805694E:
	ldr r0, [r7, #0x04] @ 0x0805694e
	ldr r0, [r0, #0x08] @ 0x08056950
	cmp r5, r0 @ 0x08056952
	blt .L_0805690C @ 0x08056954
.L_08056956:
	add sp, #0x008 @ 0x08056956
	pop {r4, r5, r6, r7} @ 0x08056958
	pop {r0} @ 0x0805695a
	bx r0 @ 0x0805695c
.size debug_sub_0805686C, . - debug_sub_0805686C
