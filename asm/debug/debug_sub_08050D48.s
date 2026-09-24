.syntax divided
.text
.thumb
.global debug_sub_08050D48
.type debug_sub_08050D48, %function
	.align 2, 0
.thumb_func
debug_sub_08050D48:
	push {r4, r5, r6, r7, lr} @ 0x08050d48
	mov r7, r10 @ 0x08050d4a
	mov r6, r9 @ 0x08050d4c
	mov r5, r8 @ 0x08050d4e
	push {r5, r6, r7} @ 0x08050d50
	add sp, #-0x028 @ 0x08050d52
	mov r0, #0x00 @ 0x08050d54
	mov r10, r0 @ 0x08050d56
	mov r1, #0x00 @ 0x08050d58
	str r1, [sp, #0x010] @ 0x08050d5a
	ldr r4, .L_08050EF8 @ 0x08050d5c
	ldr r0, [r4, #0x00] @ 0x08050d5e
	mov r2, #0xAE @ 0x08050d60
	lsl r2, r2, #0x05 @ 0x08050d62
	add r2, r0, r2 @ 0x08050d64
	str r2, [sp, #0x014] @ 0x08050d66
	mov r3, #0x0F @ 0x08050d68
	str r3, [sp, #0x018] @ 0x08050d6a
	mov r5, #0xFF @ 0x08050d6c
	str r5, [sp, #0x01C] @ 0x08050d6e
	mov r5, #0x86 @ 0x08050d70
	lsl r5, r5, #0x03 @ 0x08050d72
	add r0, r0, r5 @ 0x08050d74
	bl nullsub_12 @ 0x08050d76
	ldr r0, [r4, #0x00] @ 0x08050d7a
	mov r8, r0 @ 0x08050d7c
	ldr r1, [r0, #0x00] @ 0x08050d7e
	str r1, [sp, #0x020] @ 0x08050d80
	mov r0, #0x8D @ 0x08050d82
	lsl r0, r0, #0x02 @ 0x08050d84
	add r0, r8 @ 0x08050d86
	bl sub_80539E8 @ 0x08050d88
	ldr r0, [r4, #0x00] @ 0x08050d8c
	add r0, r0, r5 @ 0x08050d8e
	bl sub_805EEE0 @ 0x08050d90
	str r0, [sp, #0x024] @ 0x08050d94
	ldr r0, .L_08050EFC @ 0x08050d96
	mov r1, #0x96 @ 0x08050d98
	lsl r1, r1, #0x01 @ 0x08050d9a
	bl sub_8052140 @ 0x08050d9c
	mov r0, #0x02 @ 0x08050da0
	bl sub_8051780 @ 0x08050da2
	cmp r0, #0x00 @ 0x08050da6
	beq .L_08050DE8 @ 0x08050da8
	mov r0, #0x08 @ 0x08050daa
	bl sub_8051780 @ 0x08050dac
	cmp r0, #0x00 @ 0x08050db0
	bne .L_08050DE8 @ 0x08050db2
	mov r0, #0x00 @ 0x08050db4
	bl allocSprite @ 0x08050db6
	mov r10, r0 @ 0x08050dba
	ldr r1, .L_08050F00 @ 0x08050dbc
	mov r2, #0x80 @ 0x08050dbe
	lsl r2, r2, #0x03 @ 0x08050dc0
	mov r3, #0x8C @ 0x08050dc2
	lsl r3, r3, #0x08 @ 0x08050dc4
	mov r0, #0x01 @ 0x08050dc6
	str r0, [sp, #0x000] @ 0x08050dc8
	ldr r4, [sp, #0x010] @ 0x08050dca
	str r4, [sp, #0x004] @ 0x08050dcc
	str r4, [sp, #0x008] @ 0x08050dce
	str r4, [sp, #0x00C] @ 0x08050dd0
	mov r0, r10 @ 0x08050dd2
	bl LoadSpriteSheet @ 0x08050dd4
	mov r0, #0x20 @ 0x08050dd8
	bl sub_8051780 @ 0x08050dda
	cmp r0, #0x00 @ 0x08050dde
	beq .L_08050DE8 @ 0x08050de0
	mov r0, #0x02 @ 0x08050de2
	mov r5, r10 @ 0x08050de4
	strh r0, [r5, #0x18] @ 0x08050de6
.L_08050DE8:
	mov r0, #0x04 @ 0x08050de8
	bl sub_8051780 @ 0x08050dea
	cmp r0, #0x00 @ 0x08050dee
	beq .L_08050E0A @ 0x08050df0
	ldr r0, .L_08050EF8 @ 0x08050df2
	ldr r0, [r0, #0x00] @ 0x08050df4
	ldr r1, .L_08050F04 @ 0x08050df6
	add r0, r0, r1 @ 0x08050df8
	ldrb r0, [r0, #0x00] @ 0x08050dfa
	cmp r0, #0x00 @ 0x08050dfc
	beq .L_08050E0A @ 0x08050dfe
	ldr r0, [sp, #0x014] @ 0x08050e00
	bl sub_804FF5C @ 0x08050e02
	bl sub_804FFD4 @ 0x08050e06
.L_08050E0A:
	bl allocateBeybladeObjectPalettes @ 0x08050e0a
	bl initProjectileSystem @ 0x08050e0e
	bl sub_8056FAC @ 0x08050e12
	bl VBlankIntrWait @ 0x08050e16
	bl sub_80627F0 @ 0x08050e1a
	mov r0, #0x00 @ 0x08050e1e
	mov r1, #0x00 @ 0x08050e20
	ldr r2, .L_08050F08 @ 0x08050e22
	bl _call_via_r2 @ 0x08050e24
	mov r0, #0x03 @ 0x08050e28
	mov r1, #0x00 @ 0x08050e2a
	ldr r3, .L_08050F08 @ 0x08050e2c
	bl _call_via_r3 @ 0x08050e2e
	ldr r4, .L_08050EF8 @ 0x08050e32
	ldr r0, [r4, #0x00] @ 0x08050e34
	mov r5, #0x86 @ 0x08050e36
	lsl r5, r5, #0x03 @ 0x08050e38
	add r0, r0, r5 @ 0x08050e3a
	bl sub_805EADC @ 0x08050e3c
	bl getLevelDescription2 @ 0x08050e40
	add r0, #0xB8 @ 0x08050e44
	ldrb r0, [r0, #0x00] @ 0x08050e46
	bl sub_804AF04 @ 0x08050e48
	bl sub_804F878 @ 0x08050e4c
	bl sub_804F9B4 @ 0x08050e50
	ldr r0, [r4, #0x00] @ 0x08050e54
	ldr r1, .L_08050F0C @ 0x08050e56
	add r0, r0, r1 @ 0x08050e58
	mov r2, #0x00 @ 0x08050e5a
	ldsh r0, [r0, r2] @ 0x08050e5c
	cmp r0, #0x00 @ 0x08050e5e
	bne .L_08050E64 @ 0x08050e60
	b .L_0805149C @ 0x08050e62
.L_08050E64:
	mov r9, r4 @ 0x08050e64
.L_08050E66:
	bl VBlankIntrWait @ 0x08050e66
	bl sub_80627F0 @ 0x08050e6a
	mov r3, r9 @ 0x08050e6e
	ldr r2, [r3, #0x00] @ 0x08050e70
	ldr r6, .L_08050F04 @ 0x08050e72
	add r0, r2, r6 @ 0x08050e74
	ldrb r0, [r0, #0x00] @ 0x08050e76
	cmp r0, #0x00 @ 0x08050e78
	beq .L_08050F1C @ 0x08050e7a
	ldr r0, .L_08050F10 @ 0x08050e7c
	ldrh r0, [r0, #0x00] @ 0x08050e7e
	bl isMultiplayer @ 0x08050e80
	lsl r0, r0, #0x10 @ 0x08050e84
	lsr r0, r0, #0x10 @ 0x08050e86
	mov r5, #0x01 @ 0x08050e88
	sub r0, r5, r0 @ 0x08050e8a
	lsl r0, r0, #0x04 @ 0x08050e8c
	ldr r2, .L_08050F14 @ 0x08050e8e
	add r0, r0, r2 @ 0x08050e90
	mov r4, r9 @ 0x08050e92
	ldr r1, [r4, #0x00] @ 0x08050e94
	add r0, r1, r0 @ 0x08050e96
	str r0, [sp, #0x010] @ 0x08050e98
	add r2, r1, r2 @ 0x08050e9a
	mov r0, #0xAE @ 0x08050e9c
	lsl r0, r0, #0x05 @ 0x08050e9e
	add r1, r1, r0 @ 0x08050ea0
	add r0, r2, #0x0 @ 0x08050ea2
	mov r2, #0x01 @ 0x08050ea4
	bl debug_sub_0805F384 @ 0x08050ea6
	lsl r0, r0, #0x18 @ 0x08050eaa
	lsr r4, r0, #0x18 @ 0x08050eac
	cmp r4, #0x00 @ 0x08050eae
	bne .L_08050EDE @ 0x08050eb0
	bl sub_806008C @ 0x08050eb2
	lsl r0, r0, #0x18 @ 0x08050eb6
	cmp r0, #0x00 @ 0x08050eb8
	beq .L_08050EDE @ 0x08050eba
	mov r1, r9 @ 0x08050ebc
	ldr r0, [r1, #0x00] @ 0x08050ebe
	add r0, r0, r6 @ 0x08050ec0
	strb r4, [r0, #0x00] @ 0x08050ec2
	ldr r0, [r1, #0x00] @ 0x08050ec4
	ldr r2, .L_08050F18 @ 0x08050ec6
	add r0, r0, r2 @ 0x08050ec8
	strb r5, [r0, #0x00] @ 0x08050eca
	mov r0, #0x08 @ 0x08050ecc
	bl sub_8049234 @ 0x08050ece
	mov r0, #0x1D @ 0x08050ed2
	bl sub_804924C @ 0x08050ed4
	mov r0, #0x01 @ 0x08050ed8
	bl debug_sub_080531A4 @ 0x08050eda
.L_08050EDE:
	ldr r0, [sp, #0x014] @ 0x08050ede
	mov r1, r8 @ 0x08050ee0
	bl sub_805000C @ 0x08050ee2
	ldr r0, [sp, #0x010] @ 0x08050ee6
	bl sub_8050114 @ 0x08050ee8
	lsl r0, r0, #0x18 @ 0x08050eec
	cmp r0, #0x00 @ 0x08050eee
	bne .L_08050F38 @ 0x08050ef0
	bl sub_80603E8 @ 0x08050ef2
	b .L_08050F38 @ 0x08050ef6
.L_08050EF8:
	.4byte 0x03001000
.L_08050EFC:
	.4byte 0x03000fa0
.L_08050F00:
	.4byte 0x086f8ce0
.L_08050F04:
	.4byte 0x00001614
.L_08050F08:
	.4byte 0x08051d51
.L_08050F0C:
	.4byte 0x00000c68
.L_08050F10:
	.4byte 0x04000006
.L_08050F14:
	.4byte 0x000015d0
.L_08050F18:
	.4byte 0x00001615
.L_08050F1C:
	ldr r3, .L_08050F94 @ 0x08050f1c
	add r0, r2, r3 @ 0x08050f1e
	ldrb r0, [r0, #0x00] @ 0x08050f20
	cmp r0, #0x00 @ 0x08050f22
	beq .L_08050F38 @ 0x08050f24
	ldr r4, .L_08050F98 @ 0x08050f26
	add r0, r2, r4 @ 0x08050f28
	ldrb r0, [r0, #0x00] @ 0x08050f2a
	cmp r0, #0x00 @ 0x08050f2c
	bne .L_08050F38 @ 0x08050f2e
	mov r1, #0x00 @ 0x08050f30
	ldr r5, .L_08050F9C @ 0x08050f32
	add r0, r2, r5 @ 0x08050f34
	str r1, [r0, #0x00] @ 0x08050f36
.L_08050F38:
	ldr r4, .L_08050FA0 @ 0x08050f38
	ldr r0, [r4, #0x00] @ 0x08050f3a
	mov r1, #0x86 @ 0x08050f3c
	lsl r1, r1, #0x03 @ 0x08050f3e
	add r0, r0, r1 @ 0x08050f40
	bl sub_805EB00 @ 0x08050f42
	mov r0, #0x02 @ 0x08050f46
	mov r1, #0x00 @ 0x08050f48
	ldr r2, .L_08050FA4 @ 0x08050f4a
	bl _call_via_r2 @ 0x08050f4c
	bl sub_805529C @ 0x08050f50
	bl renderEnvironmentActors @ 0x08050f54
	ldr r0, [sp, #0x020] @ 0x08050f58
	add r0, #0xB8 @ 0x08050f5a
	ldr r1, [r0, #0x00] @ 0x08050f5c
	cmp r1, #0x00 @ 0x08050f5e
	beq .L_08050F6E @ 0x08050f60
	ldr r0, [r4, #0x00] @ 0x08050f62
	mov r3, #0xBE @ 0x08050f64
	lsl r3, r3, #0x02 @ 0x08050f66
	add r2, r0, r3 @ 0x08050f68
	bl sub_80526C8 @ 0x08050f6a
.L_08050F6E:
	mov r5, #0x00 @ 0x08050f6e
	ldr r0, [r4, #0x00] @ 0x08050f70
	ldr r1, .L_08050F9C @ 0x08050f72
	add r0, r0, r1 @ 0x08050f74
	ldr r0, [r0, #0x00] @ 0x08050f76
	add r0, #0x01 @ 0x08050f78
	cmp r5, r0 @ 0x08050f7a
	bge .L_08050FD4 @ 0x08050f7c
	add r6, r4, #0x0 @ 0x08050f7e
	ldr r7, .L_08050FA8 @ 0x08050f80
.L_08050F82:
	cmp r5, #0x00 @ 0x08050f82
	beq .L_08050FAC @ 0x08050f84
	ldr r0, [r6, #0x00] @ 0x08050f86
	mov r2, #0x85 @ 0x08050f88
	lsl r2, r2, #0x03 @ 0x08050f8a
	add r0, r0, r2 @ 0x08050f8c
	ldr r0, [r0, #0x00] @ 0x08050f8e
	add r4, r0, r7 @ 0x08050f90
	b .L_08050FAE @ 0x08050f92
.L_08050F94:
	.4byte 0x00001615
.L_08050F98:
	.4byte 0x00001617
.L_08050F9C:
	.4byte 0x0000042c
.L_08050FA0:
	.4byte 0x03001000
.L_08050FA4:
	.4byte 0x08051d51
.L_08050FA8:
	.4byte 0xfffffbdc
.L_08050FAC:
	ldr r4, [r6, #0x00] @ 0x08050fac
.L_08050FAE:
	add r0, r4, #0x0 @ 0x08050fae
	bl renderRider @ 0x08050fb0
	mov r3, #0xF1 @ 0x08050fb4
	lsl r3, r3, #0x02 @ 0x08050fb6
	add r1, r4, r3 @ 0x08050fb8
	mov r0, #0x02 @ 0x08050fba
	ldrh r1, [r1, #0x00] @ 0x08050fbc
	and r0, r1 @ 0x08050fbe
	ldr r4, .L_08051038 @ 0x08050fc0
	add r7, r7, r4 @ 0x08050fc2
	add r5, #0x01 @ 0x08050fc4
	ldr r0, [r6, #0x00] @ 0x08050fc6
	ldr r1, .L_0805103C @ 0x08050fc8
	add r0, r0, r1 @ 0x08050fca
	ldr r0, [r0, #0x00] @ 0x08050fcc
	add r0, #0x01 @ 0x08050fce
	cmp r5, r0 @ 0x08050fd0
	blt .L_08050F82 @ 0x08050fd2
.L_08050FD4:
	ldr r0, .L_08051040 @ 0x08050fd4
	ldr r0, [r0, #0x00] @ 0x08050fd6
	bl _call_via_r0 @ 0x08050fd8
	bl updateKeyState @ 0x08050fdc
	bl sub_8055340 @ 0x08050fe0
	ldr r0, [sp, #0x024] @ 0x08050fe4
	ldr r1, [sp, #0x010] @ 0x08050fe6
	bl sub_804B4FC @ 0x08050fe8
	bl nullsub_1 @ 0x08050fec
	ldr r4, .L_08051044 @ 0x08050ff0
	ldr r0, [r4, #0x00] @ 0x08050ff2
	ldr r2, .L_08051048 @ 0x08050ff4
	add r0, r0, r2 @ 0x08050ff6
	ldrb r0, [r0, #0x00] @ 0x08050ff8
	cmp r0, #0x00 @ 0x08050ffa
	beq .L_08051006 @ 0x08050ffc
	ldr r0, [sp, #0x014] @ 0x08050ffe
	ldr r1, [sp, #0x010] @ 0x08051000
	bl sub_8050050 @ 0x08051002
.L_08051006:
	ldr r0, [r4, #0x00] @ 0x08051006
	ldr r5, .L_0805104C @ 0x08051008
	add r1, r0, r5 @ 0x0805100a
	ldr r0, [r1, #0x00] @ 0x0805100c
	cmp r0, #0x00 @ 0x0805100e
	bne .L_08051054 @ 0x08051010
	mov r0, r8 @ 0x08051012
	mov r1, #0x02 @ 0x08051014
	bl RiderHasFlag @ 0x08051016
	lsl r0, r0, #0x18 @ 0x0805101a
	lsr r3, r0, #0x18 @ 0x0805101c
	cmp r3, #0x00 @ 0x0805101e
	bne .L_08051062 @ 0x08051020
	ldr r0, [r4, #0x00] @ 0x08051022
	add r2, r0, r5 @ 0x08051024
	mov r4, #0x8D @ 0x08051026
	lsl r4, r4, #0x02 @ 0x08051028
	add r1, r0, r4 @ 0x0805102a
	str r1, [r2, #0x00] @ 0x0805102c
	ldr r5, .L_08051050 @ 0x0805102e
	add r0, r0, r5 @ 0x08051030
	strb r3, [r0, #0x00] @ 0x08051032
	b .L_08051062 @ 0x08051034
	.align 2, 0
.L_08051038:
	.4byte 0x00000424
.L_0805103C:
	.4byte 0x0000042c
.L_08051040:
	.4byte 0x0807c10c
.L_08051044:
	.4byte 0x03001000
.L_08051048:
	.4byte 0x00001614
.L_0805104C:
	.4byte 0x00000654
.L_08051050:
	.4byte 0x00000b4f
.L_08051054:
	mov r2, r8 @ 0x08051054
	ldr r0, [r2, #0x00] @ 0x08051056
	ldr r0, [r0, #0x0C] @ 0x08051058
	cmp r0, #0x00 @ 0x0805105a
	bge .L_08051062 @ 0x0805105c
	mov r0, #0x00 @ 0x0805105e
	str r0, [r1, #0x00] @ 0x08051060
.L_08051062:
	ldr r6, .L_0805126C @ 0x08051062
	ldr r2, [r6, #0x00] @ 0x08051064
	ldr r4, .L_08051270 @ 0x08051066
	add r1, r2, r4 @ 0x08051068
	ldrh r3, [r1, #0x00] @ 0x0805106a
	mov r5, #0x00 @ 0x0805106c
	ldsh r0, [r1, r5] @ 0x0805106e
	cmp r0, #0x00 @ 0x08051070
	beq .L_080510CE @ 0x08051072
	ldr r5, .L_08051274 @ 0x08051074
	add r0, r2, r5 @ 0x08051076
	ldrb r0, [r0, #0x00] @ 0x08051078
	cmp r0, #0x00 @ 0x0805107a
	bne .L_08051082 @ 0x0805107c
	sub r0, r3, #0x1 @ 0x0805107e
	strh r0, [r1, #0x00] @ 0x08051080
.L_08051082:
	ldr r0, [r6, #0x00] @ 0x08051082
	add r0, r0, r4 @ 0x08051084
	mov r1, #0x00 @ 0x08051086
	ldsh r0, [r0, r1] @ 0x08051088
	cmp r0, #0x00 @ 0x0805108a
	bne .L_080510CE @ 0x0805108c
	bl sub_804EE2C @ 0x0805108e
	mov r0, #0x04 @ 0x08051092
	bl sub_8051780 @ 0x08051094
	cmp r0, #0x00 @ 0x08051098
	bne .L_080510BA @ 0x0805109a
	ldr r1, [r6, #0x00] @ 0x0805109c
	ldr r2, .L_08051278 @ 0x0805109e
	add r0, r1, r2 @ 0x080510a0
	ldrb r5, [r0, #0x00] @ 0x080510a2
	cmp r5, #0x00 @ 0x080510a4
	bne .L_080510CE @ 0x080510a6
	ldr r4, .L_0805127C @ 0x080510a8
	add r1, r1, r4 @ 0x080510aa
	mov r0, #0x01 @ 0x080510ac
	strb r0, [r1, #0x00] @ 0x080510ae
	bl sub_8052B24 @ 0x080510b0
	ldr r0, [r6, #0x00] @ 0x080510b4
	add r0, r0, r4 @ 0x080510b6
	strb r5, [r0, #0x00] @ 0x080510b8
.L_080510BA:
	ldr r0, [r6, #0x00] @ 0x080510ba
	ldr r3, .L_08051278 @ 0x080510bc
	add r0, r0, r3 @ 0x080510be
	ldrb r0, [r0, #0x00] @ 0x080510c0
	cmp r0, #0x00 @ 0x080510c2
	bne .L_080510CE @ 0x080510c4
	bl sub_804F9B4 @ 0x080510c6
	bl sub_804F878 @ 0x080510ca
.L_080510CE:
	bl nullsub_3 @ 0x080510ce
	bl updateEnvirenmentActors @ 0x080510d2
	mov r0, #0x02 @ 0x080510d6
	bl sub_8051780 @ 0x080510d8
	cmp r0, #0x00 @ 0x080510dc
	bne .L_080510E8 @ 0x080510de
	bl debug_sub_0804E214 @ 0x080510e0
	bl sub_804A51C @ 0x080510e4
.L_080510E8:
	mov r4, r9 @ 0x080510e8
	ldr r0, [r4, #0x00] @ 0x080510ea
	ldr r5, .L_08051280 @ 0x080510ec
	add r0, r0, r5 @ 0x080510ee
	ldrh r0, [r0, #0x00] @ 0x080510f0
	sub r0, #0x01 @ 0x080510f2
	lsl r0, r0, #0x10 @ 0x080510f4
	lsr r0, r0, #0x10 @ 0x080510f6
	cmp r0, #0x1E @ 0x080510f8
	bhi .L_08051110 @ 0x080510fa
	ldr r0, [sp, #0x01C] @ 0x080510fc
	cmp r0, #0x00 @ 0x080510fe
	bne .L_08051110 @ 0x08051100
	mov r0, #0x04 @ 0x08051102
	mov r1, #0x00 @ 0x08051104
	ldr r2, .L_08051284 @ 0x08051106
	bl _call_via_r2 @ 0x08051108
	mov r3, #0x01 @ 0x0805110c
	str r3, [sp, #0x01C] @ 0x0805110e
.L_08051110:
	ldr r4, [sp, #0x018] @ 0x08051110
	lsl r1, r4, #0x18 @ 0x08051112
	asr r1, r1, #0x18 @ 0x08051114
	ldr r5, [sp, #0x01C] @ 0x08051116
	lsl r0, r5, #0x18 @ 0x08051118
	asr r0, r0, #0x18 @ 0x0805111a
	add r1, r1, r0 @ 0x0805111c
	lsl r1, r1, #0x18 @ 0x0805111e
	lsr r0, r1, #0x18 @ 0x08051120
	str r0, [sp, #0x018] @ 0x08051122
	cmp r1, #0x00 @ 0x08051124
	bge .L_08051130 @ 0x08051126
	mov r1, #0x00 @ 0x08051128
	str r1, [sp, #0x018] @ 0x0805112a
	mov r2, #0x00 @ 0x0805112c
	str r2, [sp, #0x01C] @ 0x0805112e
.L_08051130:
	ldr r3, [sp, #0x018] @ 0x08051130
	lsl r0, r3, #0x18 @ 0x08051132
	add r6, r0, #0x0 @ 0x08051134
	cmp r6, #0x00 @ 0x08051136
	bne .L_080511B8 @ 0x08051138
	ldr r1, .L_08051288 @ 0x0805113a
	mov r0, #0x08 @ 0x0805113c
	ldrh r1, [r1, #0x00] @ 0x0805113e
	and r0, r1 @ 0x08051140
	cmp r0, #0x00 @ 0x08051142
	beq .L_08051180 @ 0x08051144
	mov r0, r8 @ 0x08051146
	mov r1, #0x80 @ 0x08051148
	lsl r1, r1, #0x0A @ 0x0805114a
	bl RiderHasFlag @ 0x0805114c
	lsl r0, r0, #0x18 @ 0x08051150
	cmp r0, #0x00 @ 0x08051152
	bne .L_08051180 @ 0x08051154
	ldr r4, .L_0805126C @ 0x08051156
	ldr r0, [r4, #0x00] @ 0x08051158
	ldr r5, .L_0805128C @ 0x0805115a
	add r0, r0, r5 @ 0x0805115c
	ldrb r0, [r0, #0x00] @ 0x0805115e
	cmp r0, #0x00 @ 0x08051160
	beq .L_08051180 @ 0x08051162
	bl sub_8060040 @ 0x08051164
	lsl r0, r0, #0x18 @ 0x08051168
	cmp r0, #0x00 @ 0x0805116a
	beq .L_08051180 @ 0x0805116c
	ldr r0, [sp, #0x014] @ 0x0805116e
	mov r1, #0x01 @ 0x08051170
	bl sub_8050184 @ 0x08051172
	ldr r0, [r4, #0x00] @ 0x08051176
	ldr r1, .L_08051290 @ 0x08051178
	add r0, r0, r1 @ 0x0805117a
	mov r1, #0x01 @ 0x0805117c
	strb r1, [r0, #0x00] @ 0x0805117e
.L_08051180:
	cmp r6, #0x00 @ 0x08051180
	bne .L_080511B8 @ 0x08051182
	ldr r1, .L_08051288 @ 0x08051184
	mov r0, #0x08 @ 0x08051186
	ldrh r1, [r1, #0x00] @ 0x08051188
	and r0, r1 @ 0x0805118a
	cmp r0, #0x00 @ 0x0805118c
	beq .L_080511B8 @ 0x0805118e
	mov r0, r8 @ 0x08051190
	mov r1, #0x80 @ 0x08051192
	lsl r1, r1, #0x0A @ 0x08051194
	bl RiderHasFlag @ 0x08051196
	lsl r0, r0, #0x18 @ 0x0805119a
	cmp r0, #0x00 @ 0x0805119c
	bne .L_080511B8 @ 0x0805119e
	mov r2, r9 @ 0x080511a0
	ldr r0, [r2, #0x00] @ 0x080511a2
	ldr r3, .L_0805128C @ 0x080511a4
	add r0, r0, r3 @ 0x080511a6
	ldrb r0, [r0, #0x00] @ 0x080511a8
	cmp r0, #0x00 @ 0x080511aa
	beq .L_080511EE @ 0x080511ac
	bl sub_8060040 @ 0x080511ae
	lsl r0, r0, #0x18 @ 0x080511b2
	cmp r0, #0x00 @ 0x080511b4
	bne .L_080511EE @ 0x080511b6
.L_080511B8:
	mov r4, r9 @ 0x080511b8
	ldr r0, [r4, #0x00] @ 0x080511ba
	ldr r5, .L_0805128C @ 0x080511bc
	add r0, r0, r5 @ 0x080511be
	ldrb r0, [r0, #0x00] @ 0x080511c0
	cmp r0, #0x00 @ 0x080511c2
	beq .L_0805122A @ 0x080511c4
	bl sub_8060040 @ 0x080511c6
	lsl r0, r0, #0x18 @ 0x080511ca
	cmp r0, #0x00 @ 0x080511cc
	bne .L_0805122A @ 0x080511ce
	mov r0, r8 @ 0x080511d0
	mov r1, #0x80 @ 0x080511d2
	lsl r1, r1, #0x0A @ 0x080511d4
	bl RiderHasFlag @ 0x080511d6
	lsl r0, r0, #0x18 @ 0x080511da
	cmp r0, #0x00 @ 0x080511dc
	bne .L_0805122A @ 0x080511de
	ldr r0, [sp, #0x010] @ 0x080511e0
	mov r1, #0x01 @ 0x080511e2
	bl sub_80501C8 @ 0x080511e4
	lsl r0, r0, #0x18 @ 0x080511e8
	cmp r0, #0x00 @ 0x080511ea
	beq .L_0805122A @ 0x080511ec
.L_080511EE:
	mov r0, #0x02 @ 0x080511ee
	bl sub_8051780 @ 0x080511f0
	add r4, r0, #0x0 @ 0x080511f4
	cmp r4, #0x00 @ 0x080511f6
	bne .L_0805122A @ 0x080511f8
	mov r0, #0x06 @ 0x080511fa
	mov r1, #0x00 @ 0x080511fc
	ldr r2, .L_08051284 @ 0x080511fe
	bl _call_via_r2 @ 0x08051200
	bl sub_804B5C0 @ 0x08051204
	bl sub_805AAE0 @ 0x08051208
	bl sub_8052B24 @ 0x0805120c
	ldr r5, .L_0805126C @ 0x08051210
	ldr r0, [r5, #0x00] @ 0x08051212
	ldr r3, .L_08051278 @ 0x08051214
	add r0, r0, r3 @ 0x08051216
	ldrb r0, [r0, #0x00] @ 0x08051218
	cmp r0, #0x00 @ 0x0805121a
	bne .L_08051222 @ 0x0805121c
	bl sub_805AAD4 @ 0x0805121e
.L_08051222:
	ldr r0, [r5, #0x00] @ 0x08051222
	ldr r5, .L_08051290 @ 0x08051224
	add r0, r0, r5 @ 0x08051226
	strb r4, [r0, #0x00] @ 0x08051228
.L_0805122A:
	mov r0, #0x02 @ 0x0805122a
	bl sub_8051780 @ 0x0805122c
	cmp r0, #0x00 @ 0x08051230
	bne .L_08051236 @ 0x08051232
	b .L_08051368 @ 0x08051234
.L_08051236:
	mov r0, #0x08 @ 0x08051236
	bl sub_8051780 @ 0x08051238
	cmp r0, #0x00 @ 0x0805123c
	bne .L_080512A8 @ 0x0805123e
	ldr r0, .L_08051294 @ 0x08051240
	ldr r0, [r0, #0x00] @ 0x08051242
	lsr r0, r0, #0x03 @ 0x08051244
	mov r1, #0x3F @ 0x08051246
	and r0, r1 @ 0x08051248
	cmp r0, #0x00 @ 0x0805124a
	bne .L_080512A8 @ 0x0805124c
	mov r0, #0x20 @ 0x0805124e
	bl sub_8051780 @ 0x08051250
	cmp r0, #0x00 @ 0x08051254
	beq .L_08051298 @ 0x08051256
	mov r0, #0x02 @ 0x08051258
	mov r1, r10 @ 0x0805125a
	ldrh r1, [r1, #0x18] @ 0x0805125c
	cmp r1, #0x02 @ 0x0805125e
	bne .L_08051264 @ 0x08051260
	mov r0, #0x03 @ 0x08051262
.L_08051264:
	mov r2, r10 @ 0x08051264
	strh r0, [r2, #0x18] @ 0x08051266
	b .L_080512A8 @ 0x08051268
	.align 2, 0
.L_0805126C:
	.4byte 0x03001000
.L_08051270:
	.4byte 0x00000c6a
.L_08051274:
	.4byte 0x00000b4f
.L_08051278:
	.4byte 0x00001617
.L_0805127C:
	.4byte 0x0000163c
.L_08051280:
	.4byte 0x00000c68
.L_08051284:
	.4byte 0x08051d51
.L_08051288:
	.4byte 0x03005df0
.L_0805128C:
	.4byte 0x00001614
.L_08051290:
	.4byte 0x00001616
.L_08051294:
	.4byte 0x03000e80
.L_08051298:
	mov r1, #0x00 @ 0x08051298
	mov r3, r10 @ 0x0805129a
	ldrh r0, [r3, #0x18] @ 0x0805129c
	cmp r0, #0x00 @ 0x0805129e
	bne .L_080512A4 @ 0x080512a0
	mov r1, #0x01 @ 0x080512a2
.L_080512A4:
	mov r4, r10 @ 0x080512a4
	strh r1, [r4, #0x18] @ 0x080512a6
.L_080512A8:
	bl sub_805AB58 @ 0x080512a8
	lsl r0, r0, #0x18 @ 0x080512ac
	cmp r0, #0x00 @ 0x080512ae
	beq .L_080512BE @ 0x080512b0
	ldr r0, .L_08051320 @ 0x080512b2
	ldrh r1, [r0, #0x00] @ 0x080512b4
	mov r0, #0x09 @ 0x080512b6
	bic r0, r1 @ 0x080512b8
	cmp r0, #0x00 @ 0x080512ba
	beq .L_080512C4 @ 0x080512bc
.L_080512BE:
	mov r0, #0x01 @ 0x080512be
	bl debug_sub_080531A4 @ 0x080512c0
.L_080512C4:
	bl sub_805AB58 @ 0x080512c4
	lsl r0, r0, #0x18 @ 0x080512c8
	cmp r0, #0x00 @ 0x080512ca
	beq .L_080512F2 @ 0x080512cc
	cmp r6, #0x00 @ 0x080512ce
	bne .L_080512F2 @ 0x080512d0
	mov r0, #0x20 @ 0x080512d2
	bl sub_8051780 @ 0x080512d4
	cmp r0, #0x00 @ 0x080512d8
	bne .L_080512F2 @ 0x080512da
	ldr r0, .L_08051320 @ 0x080512dc
	ldrh r0, [r0, #0x00] @ 0x080512de
	mvn r0, r0 @ 0x080512e0
	mov r5, #0x80 @ 0x080512e2
	lsl r5, r5, #0x01 @ 0x080512e4
	add r1, r5, #0x0 @ 0x080512e6
	and r0, r1 @ 0x080512e8
	cmp r0, #0x00 @ 0x080512ea
	beq .L_080512F2 @ 0x080512ec
	bl sub_805295C @ 0x080512ee
.L_080512F2:
	bl sub_805AB58 @ 0x080512f2
	lsl r0, r0, #0x18 @ 0x080512f6
	cmp r0, #0x00 @ 0x080512f8
	beq .L_08051368 @ 0x080512fa
	cmp r6, #0x00 @ 0x080512fc
	bne .L_08051368 @ 0x080512fe
	mov r0, #0x20 @ 0x08051300
	bl sub_8051780 @ 0x08051302
	cmp r0, #0x00 @ 0x08051306
	bne .L_08051368 @ 0x08051308
	ldr r2, .L_08051320 @ 0x0805130a
	ldrh r0, [r2, #0x00] @ 0x0805130c
	mvn r0, r0 @ 0x0805130e
	mov r1, #0x02 @ 0x08051310
	and r0, r1 @ 0x08051312
	cmp r0, #0x00 @ 0x08051314
	beq .L_08051368 @ 0x08051316
	ldrh r0, [r2, #0x00] @ 0x08051318
	mvn r0, r0 @ 0x0805131a
	b .L_08051342 @ 0x0805131c
	.align 2, 0
.L_08051320:
	.4byte 0x04000130
.L_08051324:
	bl VBlankIntrWait @ 0x08051324
	bl sub_80627F0 @ 0x08051328
	mov r0, #0x04 @ 0x0805132c
	mov r1, r10 @ 0x0805132e
	strh r0, [r1, #0x18] @ 0x08051330
	ldr r0, .L_0805135C @ 0x08051332
	ldr r0, [r0, #0x00] @ 0x08051334
	bl _call_via_r0 @ 0x08051336
	ldr r0, .L_08051360 @ 0x0805133a
	ldrh r0, [r0, #0x00] @ 0x0805133c
	mvn r0, r0 @ 0x0805133e
	mov r1, #0x02 @ 0x08051340
.L_08051342:
	and r0, r1 @ 0x08051342
	cmp r0, #0x00 @ 0x08051344
	bne .L_08051324 @ 0x08051346
	mov r0, #0x20 @ 0x08051348
	bl sub_8051780 @ 0x0805134a
	cmp r0, #0x00 @ 0x0805134e
	beq .L_08051364 @ 0x08051350
	mov r0, #0x02 @ 0x08051352
	mov r2, r10 @ 0x08051354
	strh r0, [r2, #0x18] @ 0x08051356
	b .L_08051368 @ 0x08051358
	.align 2, 0
.L_0805135C:
	.4byte 0x0807c10c
.L_08051360:
	.4byte 0x04000130
.L_08051364:
	mov r3, r10 @ 0x08051364
	strh r0, [r3, #0x18] @ 0x08051366
.L_08051368:
	mov r0, r8 @ 0x08051368
	mov r1, #0x80 @ 0x0805136a
	lsl r1, r1, #0x0A @ 0x0805136c
	bl sub_804E440 @ 0x0805136e
	lsl r0, r0, #0x18 @ 0x08051372
	cmp r0, #0x00 @ 0x08051374
	beq .L_080513A4 @ 0x08051376
	mov r0, r8 @ 0x08051378
	mov r1, #0x80 @ 0x0805137a
	lsl r1, r1, #0x0A @ 0x0805137c
	bl RiderHasFlag @ 0x0805137e
	lsl r0, r0, #0x18 @ 0x08051382
	cmp r0, #0x00 @ 0x08051384
	beq .L_080513A4 @ 0x08051386
	mov r0, #0x00 @ 0x08051388
	bl debug_sub_080531A4 @ 0x0805138a
	mov r4, r9 @ 0x0805138e
	ldr r0, [r4, #0x00] @ 0x08051390
	ldr r5, .L_0805143C @ 0x08051392
	add r0, r0, r5 @ 0x08051394
	ldrb r0, [r0, #0x00] @ 0x08051396
	cmp r0, #0x00 @ 0x08051398
	beq .L_080513D8 @ 0x0805139a
	ldr r0, [sp, #0x014] @ 0x0805139c
	mov r1, #0x04 @ 0x0805139e
	bl sub_8050184 @ 0x080513a0
.L_080513A4:
	ldr r4, .L_08051440 @ 0x080513a4
	ldr r0, [r4, #0x00] @ 0x080513a6
	ldr r1, .L_0805143C @ 0x080513a8
	add r0, r0, r1 @ 0x080513aa
	ldrb r0, [r0, #0x00] @ 0x080513ac
	cmp r0, #0x00 @ 0x080513ae
	beq .L_080513D8 @ 0x080513b0
	ldr r0, [sp, #0x010] @ 0x080513b2
	mov r1, #0x04 @ 0x080513b4
	bl sub_80501C8 @ 0x080513b6
	lsl r0, r0, #0x18 @ 0x080513ba
	cmp r0, #0x00 @ 0x080513bc
	beq .L_080513D8 @ 0x080513be
	ldr r0, [r4, #0x00] @ 0x080513c0
	ldr r2, .L_08051444 @ 0x080513c2
	add r0, r0, r2 @ 0x080513c4
	mov r3, #0x00 @ 0x080513c6
	ldsh r1, [r0, r3] @ 0x080513c8
	mov r0, #0x01 @ 0x080513ca
	neg r0, r0 @ 0x080513cc
	cmp r1, r0 @ 0x080513ce
	bne .L_080513D8 @ 0x080513d0
	mov r0, #0x00 @ 0x080513d2
	bl debug_sub_080531A4 @ 0x080513d4
.L_080513D8:
	asr r0, r6, #0x18 @ 0x080513d8
	ldr r2, .L_08051440 @ 0x080513da
	cmp r0, #0x20 @ 0x080513dc
	ble .L_080513EC @ 0x080513de
	mov r4, r9 @ 0x080513e0
	ldr r0, [r4, #0x00] @ 0x080513e2
	ldr r5, .L_08051444 @ 0x080513e4
	add r0, r0, r5 @ 0x080513e6
	mov r1, #0x00 @ 0x080513e8
	strh r1, [r0, #0x00] @ 0x080513ea
.L_080513EC:
	ldr r0, [r2, #0x00] @ 0x080513ec
	ldr r1, .L_08051444 @ 0x080513ee
	add r0, r0, r1 @ 0x080513f0
	mov r2, #0x00 @ 0x080513f2
	ldsh r0, [r0, r2] @ 0x080513f4
	cmp r0, #0x00 @ 0x080513f6
	ble .L_08051486 @ 0x080513f8
	mov r0, r8 @ 0x080513fa
	mov r1, #0x80 @ 0x080513fc
	lsl r1, r1, #0x03 @ 0x080513fe
	bl RiderHasFlag @ 0x08051400
	lsl r0, r0, #0x18 @ 0x08051404
	cmp r0, #0x00 @ 0x08051406
	bne .L_08051422 @ 0x08051408
	mov r0, r8 @ 0x0805140a
	add r0, #0xB8 @ 0x0805140c
	ldr r0, [r0, #0x00] @ 0x0805140e
	cmp r0, #0x00 @ 0x08051410
	bne .L_08051422 @ 0x08051412
	mov r0, r8 @ 0x08051414
	mov r1, #0x02 @ 0x08051416
	bl RiderHasFlag @ 0x08051418
	lsl r0, r0, #0x18 @ 0x0805141c
	cmp r0, #0x00 @ 0x0805141e
	beq .L_08051430 @ 0x08051420
.L_08051422:
	mov r3, r9 @ 0x08051422
	ldr r1, [r3, #0x00] @ 0x08051424
	ldr r4, .L_0805143C @ 0x08051426
	add r0, r1, r4 @ 0x08051428
	ldrb r0, [r0, #0x00] @ 0x0805142a
	cmp r0, #0x00 @ 0x0805142c
	beq .L_08051448 @ 0x0805142e
.L_08051430:
	mov r0, r8 @ 0x08051430
	mov r1, #0x80 @ 0x08051432
	lsl r1, r1, #0x03 @ 0x08051434
	bl SetRiderFlag @ 0x08051436
	b .L_0805145C @ 0x0805143a
.L_0805143C:
	.4byte 0x00001614
.L_08051440:
	.4byte 0x03001000
.L_08051444:
	.4byte 0x00000c68
.L_08051448:
	ldr r5, .L_080514C4 @ 0x08051448
	add r0, r1, r5 @ 0x0805144a
	ldrb r0, [r0, #0x00] @ 0x0805144c
	cmp r0, #0x00 @ 0x0805144e
	beq .L_0805145C @ 0x08051450
	mov r0, r8 @ 0x08051452
	mov r1, #0x80 @ 0x08051454
	lsl r1, r1, #0x03 @ 0x08051456
	bl SetRiderFlag @ 0x08051458
.L_0805145C:
	ldr r5, .L_080514C8 @ 0x0805145c
	ldr r0, [r5, #0x00] @ 0x0805145e
	ldr r4, .L_080514CC @ 0x08051460
	add r0, r0, r4 @ 0x08051462
	mov r1, #0x00 @ 0x08051464
	ldsh r0, [r0, r1] @ 0x08051466
	cmp r0, #0x00 @ 0x08051468
	ble .L_08051486 @ 0x0805146a
	mov r0, r8 @ 0x0805146c
	mov r1, #0x80 @ 0x0805146e
	lsl r1, r1, #0x03 @ 0x08051470
	bl RiderHasFlag @ 0x08051472
	lsl r0, r0, #0x18 @ 0x08051476
	cmp r0, #0x00 @ 0x08051478
	beq .L_08051486 @ 0x0805147a
	ldr r0, [r5, #0x00] @ 0x0805147c
	add r0, r0, r4 @ 0x0805147e
	ldrh r1, [r0, #0x00] @ 0x08051480
	sub r1, #0x01 @ 0x08051482
	strh r1, [r0, #0x00] @ 0x08051484
.L_08051486:
	bl sub_8057930 @ 0x08051486
	mov r2, r9 @ 0x0805148a
	ldr r0, [r2, #0x00] @ 0x0805148c
	ldr r3, .L_080514CC @ 0x0805148e
	add r0, r0, r3 @ 0x08051490
	mov r4, #0x00 @ 0x08051492
	ldsh r0, [r0, r4] @ 0x08051494
	cmp r0, #0x00 @ 0x08051496
	beq .L_0805149C @ 0x08051498
	b .L_08050E66 @ 0x0805149a
.L_0805149C:
	bl sub_804AF5C @ 0x0805149c
	bl sub_804AE8C @ 0x080514a0
	mov r0, #0x01 @ 0x080514a4
	mov r1, #0x00 @ 0x080514a6
	ldr r5, .L_080514D0 @ 0x080514a8
	bl _call_via_r5 @ 0x080514aa
	bl sub_80556F4 @ 0x080514ae
	add sp, #0x028 @ 0x080514b2
	pop {r3, r4, r5} @ 0x080514b4
	mov r8, r3 @ 0x080514b6
	mov r9, r4 @ 0x080514b8
	mov r10, r5 @ 0x080514ba
	pop {r4, r5, r6, r7} @ 0x080514bc
	pop {r0} @ 0x080514be
	bx r0 @ 0x080514c0
	.align 2, 0
.L_080514C4:
	.4byte 0x00001617
.L_080514C8:
	.4byte 0x03001000
.L_080514CC:
	.4byte 0x00000c68
.L_080514D0:
	.4byte 0x08051d51
.size debug_sub_08050D48, . - debug_sub_08050D48
