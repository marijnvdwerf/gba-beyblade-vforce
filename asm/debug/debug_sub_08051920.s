.syntax divided
.text
.thumb
.global debug_sub_08051920
.type debug_sub_08051920, %function
.thumb_func
debug_sub_08051920:
	push {lr} @ 0x08051920
	ldr r0, .L_08051954 @ 0x08051922
	ldr r1, [r0, #0x00] @ 0x08051924
	ldr r2, .L_08051958 @ 0x08051926
	add r0, r1, r2 @ 0x08051928
	mov r2, #0x00 @ 0x0805192a
	str r2, [r0, #0x00] @ 0x0805192c
	ldr r3, .L_0805195C @ 0x0805192e
	add r0, r1, r3 @ 0x08051930
	str r2, [r0, #0x00] @ 0x08051932
	add r3, #0x04 @ 0x08051934
	add r0, r1, r3 @ 0x08051936
	str r2, [r0, #0x00] @ 0x08051938
	ldr r0, .L_08051960 @ 0x0805193a
	add r1, r1, r0 @ 0x0805193c
	str r2, [r1, #0x00] @ 0x0805193e
	ldr r0, .L_08051964 @ 0x08051940
	ldr r1, .L_08051968 @ 0x08051942
	mov r2, #0x80 @ 0x08051944
	lsl r2, r2, #0x04 @ 0x08051946
	ldr r3, [r0, #0x00] @ 0x08051948
	mov r0, #0x00 @ 0x0805194a
	bl _call_via_r3 @ 0x0805194c
	pop {r0} @ 0x08051950
	bx r0 @ 0x08051952
.L_08051954:
	.4byte 0x03001000
.L_08051958:
	.4byte 0x00001538
.L_0805195C:
	.4byte 0x0000153c
.L_08051960:
	.4byte 0x00001544
.L_08051964:
	.4byte 0x0807c140
.L_08051968:
	.4byte 0x06012000
.size debug_sub_08051920, . - debug_sub_08051920
