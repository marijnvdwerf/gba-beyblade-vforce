.syntax divided
.text
.thumb
.global debug_sub_08047E38
.type debug_sub_08047E38, %function
	.align 2, 0
.thumb_func
debug_sub_08047E38:
	push {r4, r5, r6, r7, lr} @ 0x08047e38
	mov r7, r10 @ 0x08047e3a
	mov r6, r9 @ 0x08047e3c
	mov r5, r8 @ 0x08047e3e
	push {r5, r6, r7} @ 0x08047e40
	add sp, #-0x01C @ 0x08047e42
	str r0, [sp, #0x014] @ 0x08047e44
	add r4, r1, #0x0 @ 0x08047e46
	bl getLanguage @ 0x08047e48
	add r5, r0, #0x0 @ 0x08047e4c
	mov r0, #0x00 @ 0x08047e4e
	mov r10, r0 @ 0x08047e50
	ldr r7, [sp, #0x014] @ 0x08047e52
	add r7, #0x94 @ 0x08047e54
	bl sub_804A0E0 @ 0x08047e56
	str r0, [sp, #0x018] @ 0x08047e5a
	ldr r2, [sp, #0x014] @ 0x08047e5c
	mov r0, #0xE4 @ 0x08047e5e
	lsl r0, r0, #0x01 @ 0x08047e60
	add r1, r2, r0 @ 0x08047e62
	cmp r4, #0x01 @ 0x08047e64
	bne .L_08047E6A @ 0x08047e66
	b .L_08047FDC @ 0x08047e68
.L_08047E6A:
	cmp r4, #0x01 @ 0x08047e6a
	bcc .L_08047E7C @ 0x08047e6c
	cmp r4, #0x02 @ 0x08047e6e
	bne .L_08047E74 @ 0x08047e70
	b .L_080480A0 @ 0x08047e72
.L_08047E74:
	cmp r4, #0x07 @ 0x08047e74
	bne .L_08047E7A @ 0x08047e76
	b .L_08047FA8 @ 0x08047e78
.L_08047E7A:
	b .L_080485CA @ 0x08047e7a
.L_08047E7C:
	mov r2, r10 @ 0x08047e7c
	str r2, [r1, #0x24] @ 0x08047e7e
	mov r0, #0x80 @ 0x08047e80
	lsl r0, r0, #0x06 @ 0x08047e82
	str r0, [r1, #0x44] @ 0x08047e84
	ldr r0, [sp, #0x014] @ 0x08047e86
	mov r2, #0x91 @ 0x08047e88
	lsl r2, r2, #0x02 @ 0x08047e8a
	add r1, r0, r2 @ 0x08047e8c
	mov r0, #0x03 @ 0x08047e8e
	ldrb r2, [r1, #0x00] @ 0x08047e90
	orr r0, r2 @ 0x08047e92
	strb r0, [r1, #0x00] @ 0x08047e94
	mov r0, #0x00 @ 0x08047e96
	bl GetTalkingHead @ 0x08047e98
	add r6, r0, #0x0 @ 0x08047e9c
	mov r0, #0x00 @ 0x08047e9e
	bl allocSprite @ 0x08047ea0
	ldr r1, .L_08047F84 @ 0x08047ea4
	mov r9, r1 @ 0x08047ea6
	str r0, [r1, #0x00] @ 0x08047ea8
	ldr r1, [r6, #0x18] @ 0x08047eaa
	mov r4, #0x80 @ 0x08047eac
	lsl r4, r4, #0x05 @ 0x08047eae
	mov r2, r10 @ 0x08047eb0
	str r2, [sp, #0x000] @ 0x08047eb2
	str r2, [sp, #0x004] @ 0x08047eb4
	str r2, [sp, #0x008] @ 0x08047eb6
	str r2, [sp, #0x00C] @ 0x08047eb8
	ldr r2, .L_08047F88 @ 0x08047eba
	add r3, r4, #0x0 @ 0x08047ebc
	bl LoadSpriteSheet @ 0x08047ebe
	mov r0, #0x00 @ 0x08047ec2
	bl allocSprite @ 0x08047ec4
	ldr r5, .L_08047F8C @ 0x08047ec8
	str r0, [r5, #0x00] @ 0x08047eca
	ldr r1, [r6, #0x18] @ 0x08047ecc
	mov r2, r10 @ 0x08047ece
	str r2, [sp, #0x000] @ 0x08047ed0
	str r2, [sp, #0x004] @ 0x08047ed2
	mov r2, #0x01 @ 0x08047ed4
	str r2, [sp, #0x008] @ 0x08047ed6
	mov r2, r10 @ 0x08047ed8
	str r2, [sp, #0x00C] @ 0x08047eda
	mov r2, #0xA8 @ 0x08047edc
	lsl r2, r2, #0x09 @ 0x08047ede
	add r3, r4, #0x0 @ 0x08047ee0
	bl LoadSpriteSheet @ 0x08047ee2
	mov r0, #0x00 @ 0x08047ee6
	bl allocSprite @ 0x08047ee8
	ldr r4, .L_08047F90 @ 0x08047eec
	str r0, [r4, #0x00] @ 0x08047eee
	ldr r1, .L_08047F94 @ 0x08047ef0
	ldr r1, [r1, #0x00] @ 0x08047ef2
	mov r6, #0xDC @ 0x08047ef4
	lsl r6, r6, #0x08 @ 0x08047ef6
	mov r2, #0xB0 @ 0x08047ef8
	lsl r2, r2, #0x08 @ 0x08047efa
	mov r8, r2 @ 0x08047efc
	mov r2, r10 @ 0x08047efe
	str r2, [sp, #0x000] @ 0x08047f00
	str r2, [sp, #0x004] @ 0x08047f02
	str r2, [sp, #0x008] @ 0x08047f04
	mov r2, #0x5F @ 0x08047f06
	str r2, [sp, #0x00C] @ 0x08047f08
	add r2, r6, #0x0 @ 0x08047f0a
	mov r3, r8 @ 0x08047f0c
	bl LoadSpriteSheet @ 0x08047f0e
	mov r2, #0x80 @ 0x08047f12
	neg r2, r2 @ 0x08047f14
	ldr r0, [sp, #0x018] @ 0x08047f16
	mov r1, #0x00 @ 0x08047f18
	bl sub_8061844 @ 0x08047f1a
	ldr r0, [sp, #0x018] @ 0x08047f1e
	bl sub_8061228 @ 0x08047f20
	ldr r0, [sp, #0x018] @ 0x08047f24
	mov r1, #0x02 @ 0x08047f26
	bl sub_80611FC @ 0x08047f28
	ldr r0, .L_08047F88 @ 0x08047f2c
	mov r1, r9 @ 0x08047f2e
	str r0, [r1, #0x0C] @ 0x08047f30
	str r0, [r1, #0x04] @ 0x08047f32
	mov r0, #0xC0 @ 0x08047f34
	lsl r0, r0, #0x05 @ 0x08047f36
	str r0, [r1, #0x10] @ 0x08047f38
	str r0, [r1, #0x08] @ 0x08047f3a
	mov r2, r10 @ 0x08047f3c
	str r2, [r1, #0x14] @ 0x08047f3e
	mov r1, #0xA8 @ 0x08047f40
	lsl r1, r1, #0x09 @ 0x08047f42
	str r1, [r5, #0x0C] @ 0x08047f44
	str r1, [r5, #0x04] @ 0x08047f46
	str r0, [r5, #0x10] @ 0x08047f48
	str r0, [r5, #0x08] @ 0x08047f4a
	str r2, [r5, #0x14] @ 0x08047f4c
	str r6, [r4, #0x0C] @ 0x08047f4e
	str r6, [r4, #0x04] @ 0x08047f50
	mov r2, r8 @ 0x08047f52
	str r2, [r4, #0x10] @ 0x08047f54
	str r2, [r4, #0x08] @ 0x08047f56
	mov r0, r10 @ 0x08047f58
	str r0, [r4, #0x14] @ 0x08047f5a
	str r0, [r7, #0x08] @ 0x08047f5c
	str r0, [r7, #0x00] @ 0x08047f5e
	ldr r0, .L_08047F98 @ 0x08047f60
	str r0, [r7, #0x0C] @ 0x08047f62
	str r0, [r7, #0x04] @ 0x08047f64
	ldr r2, .L_08047F9C @ 0x08047f66
	ldr r1, .L_08047FA0 @ 0x08047f68
	mov r0, #0x0F @ 0x08047f6a
	strb r0, [r1, #0x00] @ 0x08047f6c
	strb r0, [r2, #0x00] @ 0x08047f6e
	ldr r0, .L_08047FA4 @ 0x08047f70
	mov r1, #0x01 @ 0x08047f72
	strh r1, [r0, #0x00] @ 0x08047f74
	ldr r1, [sp, #0x014] @ 0x08047f76
	add r1, #0x80 @ 0x08047f78
	mov r0, #0x30 @ 0x08047f7a
	ldrb r2, [r1, #0x00] @ 0x08047f7c
	orr r0, r2 @ 0x08047f7e
	strb r0, [r1, #0x00] @ 0x08047f80
	b .L_080485CA @ 0x08047f82
.L_08047F84:
	.4byte 0x03000640
.L_08047F88:
	.4byte 0xffffa000
.L_08047F8C:
	.4byte 0x03000660
.L_08047F90:
	.4byte 0x03000680
.L_08047F94:
	.4byte 0x08067344
.L_08047F98:
	.4byte 0xffff8000
.L_08047F9C:
	.4byte 0x0300063b
.L_08047FA0:
	.4byte 0x0300063a
.L_08047FA4:
	.4byte 0x03000638
.L_08047FA8:
	ldr r0, .L_08047FD0 @ 0x08047fa8
	ldr r0, [r0, #0x00] @ 0x08047faa
	bl sub_8060A94 @ 0x08047fac
	ldr r0, .L_08047FD4 @ 0x08047fb0
	ldr r0, [r0, #0x00] @ 0x08047fb2
	bl sub_8060A94 @ 0x08047fb4
	ldr r0, .L_08047FD8 @ 0x08047fb8
	ldr r0, [r0, #0x00] @ 0x08047fba
	bl sub_8060A94 @ 0x08047fbc
	ldr r1, [sp, #0x014] @ 0x08047fc0
	add r1, #0x80 @ 0x08047fc2
	mov r0, #0xCF @ 0x08047fc4
	ldrb r2, [r1, #0x00] @ 0x08047fc6
	and r0, r2 @ 0x08047fc8
	strb r0, [r1, #0x00] @ 0x08047fca
	b .L_080485CA @ 0x08047fcc
	.align 2, 0
.L_08047FD0:
	.4byte 0x03000680
.L_08047FD4:
	.4byte 0x03000660
.L_08047FD8:
	.4byte 0x03000640
.L_08047FDC:
	mov r0, #0xC0 @ 0x08047fdc
	lsl r0, r0, #0x03 @ 0x08047fde
	str r0, [r1, #0x14] @ 0x08047fe0
	ldr r3, [r7, #0x00] @ 0x08047fe2
	ldr r2, [r7, #0x08] @ 0x08047fe4
	cmp r3, r2 @ 0x08047fe6
	bne .L_08047FF2 @ 0x08047fe8
	ldr r1, [r7, #0x04] @ 0x08047fea
	ldr r0, [r7, #0x0C] @ 0x08047fec
	cmp r1, r0 @ 0x08047fee
	beq .L_08048026 @ 0x08047ff0
.L_08047FF2:
	sub r0, r2, r3 @ 0x08047ff2
	mov r1, #0x10 @ 0x08047ff4
	bl sub_80491E0 @ 0x08047ff6
	lsl r0, r0, #0x08 @ 0x08047ffa
	ldr r1, [r7, #0x00] @ 0x08047ffc
	add r1, r1, r0 @ 0x08047ffe
	str r1, [r7, #0x00] @ 0x08048000
	ldr r0, [r7, #0x0C] @ 0x08048002
	ldr r1, [r7, #0x04] @ 0x08048004
	sub r0, r0, r1 @ 0x08048006
	mov r1, #0x10 @ 0x08048008
	bl sub_80491E0 @ 0x0804800a
	lsl r0, r0, #0x08 @ 0x0804800e
	ldr r2, [r7, #0x04] @ 0x08048010
	add r2, r2, r0 @ 0x08048012
	str r2, [r7, #0x04] @ 0x08048014
	ldr r1, [r7, #0x00] @ 0x08048016
	lsl r1, r1, #0x08 @ 0x08048018
	asr r1, r1, #0x10 @ 0x0804801a
	lsl r2, r2, #0x08 @ 0x0804801c
	asr r2, r2, #0x10 @ 0x0804801e
	ldr r0, [sp, #0x018] @ 0x08048020
	bl sub_8061844 @ 0x08048022
.L_08048026:
	ldr r4, .L_08048094 @ 0x08048026
	ldr r1, [r4, #0x08] @ 0x08048028
	ldr r0, [r4, #0x10] @ 0x0804802a
	cmp r1, r0 @ 0x0804802c
	beq .L_0804804A @ 0x0804802e
	sub r0, r0, r1 @ 0x08048030
	mov r1, #0x10 @ 0x08048032
	bl sub_80491E0 @ 0x08048034
	lsl r0, r0, #0x08 @ 0x08048038
	ldr r1, [r4, #0x08] @ 0x0804803a
	add r1, r1, r0 @ 0x0804803c
	str r1, [r4, #0x08] @ 0x0804803e
	ldr r1, [r4, #0x00] @ 0x08048040
	ldr r0, [r4, #0x04] @ 0x08048042
	str r0, [r1, #0x08] @ 0x08048044
	ldr r0, [r4, #0x08] @ 0x08048046
	str r0, [r1, #0x0C] @ 0x08048048
.L_0804804A:
	ldr r4, .L_08048098 @ 0x0804804a
	ldr r1, [r4, #0x04] @ 0x0804804c
	ldr r0, [r4, #0x0C] @ 0x0804804e
	cmp r1, r0 @ 0x08048050
	beq .L_0804806C @ 0x08048052
	sub r0, r0, r1 @ 0x08048054
	mov r1, #0x10 @ 0x08048056
	bl sub_80491E0 @ 0x08048058
	lsl r0, r0, #0x08 @ 0x0804805c
	ldr r1, [r4, #0x04] @ 0x0804805e
	add r1, r1, r0 @ 0x08048060
	str r1, [r4, #0x04] @ 0x08048062
	ldr r2, [r4, #0x00] @ 0x08048064
	str r1, [r2, #0x08] @ 0x08048066
	ldr r0, [r4, #0x08] @ 0x08048068
	str r0, [r2, #0x0C] @ 0x0804806a
.L_0804806C:
	ldr r4, .L_0804809C @ 0x0804806c
	ldr r1, [r4, #0x04] @ 0x0804806e
	ldr r0, [r4, #0x0C] @ 0x08048070
	cmp r1, r0 @ 0x08048072
	bne .L_08048078 @ 0x08048074
	b .L_080485CA @ 0x08048076
.L_08048078:
	sub r0, r0, r1 @ 0x08048078
	mov r1, #0x10 @ 0x0804807a
	bl sub_80491E0 @ 0x0804807c
	lsl r0, r0, #0x08 @ 0x08048080
	ldr r1, [r4, #0x04] @ 0x08048082
	add r1, r1, r0 @ 0x08048084
	str r1, [r4, #0x04] @ 0x08048086
	ldr r2, [r4, #0x00] @ 0x08048088
	str r1, [r2, #0x08] @ 0x0804808a
	ldr r0, [r4, #0x08] @ 0x0804808c
	str r0, [r2, #0x0C] @ 0x0804808e
	b .L_080485CA @ 0x08048090
	.align 2, 0
.L_08048094:
	.4byte 0x03000680
.L_08048098:
	.4byte 0x03000640
.L_0804809C:
	.4byte 0x03000660
.L_080480A0:
	ldr r1, .L_08048148 @ 0x080480a0
	mov r0, #0x08 @ 0x080480a2
	ldrh r1, [r1, #0x00] @ 0x080480a4
	and r0, r1 @ 0x080480a6
	cmp r0, #0x00 @ 0x080480a8
	beq .L_080480BE @ 0x080480aa
	ldr r2, .L_0804814C @ 0x080480ac
	ldrh r1, [r2, #0x00] @ 0x080480ae
	mov r0, #0x80 @ 0x080480b0
	and r0, r1 @ 0x080480b2
	cmp r0, #0x00 @ 0x080480b4
	bne .L_080480BE @ 0x080480b6
	mov r0, #0x80 @ 0x080480b8
	orr r0, r1 @ 0x080480ba
	strh r0, [r2, #0x00] @ 0x080480bc
.L_080480BE:
	ldr r4, .L_0804814C @ 0x080480be
	mov r6, #0x01 @ 0x080480c0
	add r0, r6, #0x0 @ 0x080480c2
	ldrh r1, [r4, #0x00] @ 0x080480c4
	and r0, r1 @ 0x080480c6
	cmp r0, #0x00 @ 0x080480c8
	beq .L_080480E0 @ 0x080480ca
	ldr r0, [sp, #0x018] @ 0x080480cc
	bl sub_8061228 @ 0x080480ce
	ldr r1, .L_08048150 @ 0x080480d2
	lsl r0, r5, #0x02 @ 0x080480d4
	add r0, r10 @ 0x080480d6
	ldr r0, [r0, #0x00] @ 0x080480d8
	str r0, [r1, #0x00] @ 0x080480da
	mov r0, #0x40 @ 0x080480dc
	strh r0, [r4, #0x00] @ 0x080480de
.L_080480E0:
	ldrh r2, [r4, #0x00] @ 0x080480e0
	mov r0, #0x80 @ 0x080480e2
	and r0, r2 @ 0x080480e4
	cmp r0, #0x00 @ 0x080480e6
	beq .L_08048110 @ 0x080480e8
	ldr r1, .L_08048154 @ 0x080480ea
	ldr r0, .L_08048158 @ 0x080480ec
	str r0, [r1, #0x0C] @ 0x080480ee
	ldr r1, .L_0804815C @ 0x080480f0
	mov r0, #0xA8 @ 0x080480f2
	lsl r0, r0, #0x09 @ 0x080480f4
	str r0, [r1, #0x0C] @ 0x080480f6
	ldr r1, .L_08048160 @ 0x080480f8
	mov r0, #0xB0 @ 0x080480fa
	lsl r0, r0, #0x08 @ 0x080480fc
	str r0, [r1, #0x10] @ 0x080480fe
	ldr r0, .L_08048164 @ 0x08048100
	str r0, [r7, #0x0C] @ 0x08048102
	ldr r0, .L_08048168 @ 0x08048104
	and r0, r2 @ 0x08048106
	strh r0, [r4, #0x00] @ 0x08048108
	mov r0, #0x09 @ 0x0804810a
	bl sub_80490F8 @ 0x0804810c
.L_08048110:
	ldrh r3, [r4, #0x00] @ 0x08048110
	mov r0, #0x02 @ 0x08048112
	and r0, r3 @ 0x08048114
	cmp r0, #0x00 @ 0x08048116
	beq .L_0804817C @ 0x08048118
	ldr r1, .L_08048148 @ 0x0804811a
	add r0, r6, #0x0 @ 0x0804811c
	ldrh r1, [r1, #0x00] @ 0x0804811e
	and r0, r1 @ 0x08048120
	cmp r0, #0x00 @ 0x08048122
	beq .L_0804817C @ 0x08048124
	ldr r1, .L_08048160 @ 0x08048126
	mov r0, #0xB0 @ 0x08048128
	lsl r0, r0, #0x08 @ 0x0804812a
	str r0, [r1, #0x10] @ 0x0804812c
	ldr r0, .L_0804816C @ 0x0804812e
	str r0, [r7, #0x0C] @ 0x08048130
	ldr r2, .L_08048170 @ 0x08048132
	and r2, r3 @ 0x08048134
	strh r2, [r4, #0x00] @ 0x08048136
	ldr r0, .L_08048150 @ 0x08048138
	ldr r0, [r0, #0x00] @ 0x0804813a
	ldrb r0, [r0, #0x00] @ 0x0804813c
	cmp r0, #0x00 @ 0x0804813e
	beq .L_08048174 @ 0x08048140
	mov r1, #0x40 @ 0x08048142
	add r0, r2, #0x0 @ 0x08048144
	b .L_08048178 @ 0x08048146
.L_08048148:
	.4byte 0x03005df0
.L_0804814C:
	.4byte 0x03000638
.L_08048150:
	.4byte 0x0300069c
.L_08048154:
	.4byte 0x03000640
.L_08048158:
	.4byte 0xffffa000
.L_0804815C:
	.4byte 0x03000660
.L_08048160:
	.4byte 0x03000680
.L_08048164:
	.4byte 0xffff9000
.L_08048168:
	.4byte 0x0000ffc1
.L_0804816C:
	.4byte 0xffff8000
.L_08048170:
	.4byte 0x0000ffdd
.L_08048174:
	add r0, r2, #0x0 @ 0x08048174
	mov r1, #0x80 @ 0x08048176
.L_08048178:
	orr r0, r1 @ 0x08048178
	strh r0, [r4, #0x00] @ 0x0804817a
.L_0804817C:
	ldr r3, .L_080481A4 @ 0x0804817c
	ldrh r2, [r3, #0x00] @ 0x0804817e
	mov r0, #0x40 @ 0x08048180
	and r0, r2 @ 0x08048182
	cmp r0, #0x00 @ 0x08048184
	beq .L_080481BA @ 0x08048186
	ldr r0, [r7, #0x04] @ 0x08048188
	asr r1, r0, #0x08 @ 0x0804818a
	mov r0, #0x80 @ 0x0804818c
	neg r0, r0 @ 0x0804818e
	cmp r1, r0 @ 0x08048190
	bne .L_080481A8 @ 0x08048192
	ldr r0, [sp, #0x018] @ 0x08048194
	bl sub_8061228 @ 0x08048196
	mov r0, #0xE0 @ 0x0804819a
	lsl r0, r0, #0x07 @ 0x0804819c
	str r0, [r7, #0x0C] @ 0x0804819e
	b .L_080481BA @ 0x080481a0
	.align 2, 0
.L_080481A4:
	.4byte 0x03000638
.L_080481A8:
	ldr r0, [r7, #0x0C] @ 0x080481a8
	asr r0, r0, #0x08 @ 0x080481aa
	cmp r1, r0 @ 0x080481ac
	bne .L_080481BA @ 0x080481ae
	ldr r0, .L_08048220 @ 0x080481b0
	and r0, r2 @ 0x080481b2
	mov r1, #0x04 @ 0x080481b4
	orr r0, r1 @ 0x080481b6
	strh r0, [r3, #0x00] @ 0x080481b8
.L_080481BA:
	ldr r1, .L_08048224 @ 0x080481ba
	mov r0, #0x08 @ 0x080481bc
	ldrh r1, [r1, #0x00] @ 0x080481be
	and r0, r1 @ 0x080481c0
	cmp r0, #0x00 @ 0x080481c2
	beq .L_0804824C @ 0x080481c4
	ldr r0, .L_08048228 @ 0x080481c6
	ldr r1, [r0, #0x04] @ 0x080481c8
	asr r1, r1, #0x08 @ 0x080481ca
	mov r2, #0x80 @ 0x080481cc
	neg r2, r2 @ 0x080481ce
	add r5, r0, #0x0 @ 0x080481d0
	cmp r1, r2 @ 0x080481d2
	bne .L_080481FE @ 0x080481d4
	ldr r0, [r5, #0x00] @ 0x080481d6
	bl sub_8060A60 @ 0x080481d8
	ldr r4, [r5, #0x14] @ 0x080481dc
	cmp r4, #0x00 @ 0x080481de
	beq .L_080481F8 @ 0x080481e0
	ldr r0, [r5, #0x00] @ 0x080481e2
	ldr r2, [r5, #0x04] @ 0x080481e4
	ldr r3, [r5, #0x08] @ 0x080481e6
	mov r1, #0x00 @ 0x080481e8
	str r1, [sp, #0x000] @ 0x080481ea
	str r1, [sp, #0x004] @ 0x080481ec
	str r1, [sp, #0x008] @ 0x080481ee
	str r1, [sp, #0x00C] @ 0x080481f0
	add r1, r4, #0x0 @ 0x080481f2
	bl LoadSpriteSheet @ 0x080481f4
.L_080481F8:
	mov r0, #0x80 @ 0x080481f8
	lsl r0, r0, #0x05 @ 0x080481fa
	str r0, [r5, #0x0C] @ 0x080481fc
.L_080481FE:
	add r3, r5, #0x0 @ 0x080481fe
	ldr r0, [r3, #0x04] @ 0x08048200
	asr r0, r0, #0x08 @ 0x08048202
	cmp r0, #0x10 @ 0x08048204
	bne .L_08048252 @ 0x08048206
	ldr r1, .L_08048224 @ 0x08048208
	mov r2, #0x02 @ 0x0804820a
	add r0, r2, #0x0 @ 0x0804820c
	ldrh r1, [r1, #0x00] @ 0x0804820e
	and r0, r1 @ 0x08048210
	lsl r0, r0, #0x10 @ 0x08048212
	lsr r4, r0, #0x10 @ 0x08048214
	cmp r4, #0x00 @ 0x08048216
	beq .L_0804822C @ 0x08048218
	ldr r0, [r3, #0x00] @ 0x0804821a
	strh r2, [r0, #0x18] @ 0x0804821c
	b .L_08048252 @ 0x0804821e
.L_08048220:
	.4byte 0x0000ffbf
.L_08048224:
	.4byte 0x03000638
.L_08048228:
	.4byte 0x03000640
.L_0804822C:
	bl sub_8057C40 @ 0x0804822c
	mov r1, #0x80 @ 0x08048230
	and r1, r0 @ 0x08048232
	cmp r1, #0x00 @ 0x08048234
	beq .L_08048252 @ 0x08048236
	ldr r1, [r5, #0x00] @ 0x08048238
	ldrh r0, [r1, #0x18] @ 0x0804823a
	add r0, #0x01 @ 0x0804823c
	strh r0, [r1, #0x18] @ 0x0804823e
	ldr r0, [r5, #0x00] @ 0x08048240
	ldrh r2, [r0, #0x18] @ 0x08048242
	cmp r2, #0x02 @ 0x08048244
	bls .L_08048252 @ 0x08048246
	strh r4, [r0, #0x18] @ 0x08048248
	b .L_08048252 @ 0x0804824a
.L_0804824C:
	ldr r1, .L_0804829C @ 0x0804824c
	ldr r0, .L_080482A0 @ 0x0804824e
	str r0, [r1, #0x0C] @ 0x08048250
.L_08048252:
	ldr r1, .L_080482A4 @ 0x08048252
	mov r0, #0x10 @ 0x08048254
	ldrh r2, [r1, #0x00] @ 0x08048256
	and r0, r2 @ 0x08048258
	add r7, r1, #0x0 @ 0x0804825a
	cmp r0, #0x00 @ 0x0804825c
	beq .L_080482AC @ 0x0804825e
	ldr r5, .L_080482A8 @ 0x08048260
	ldr r0, [r5, #0x04] @ 0x08048262
	asr r0, r0, #0x08 @ 0x08048264
	mov r1, #0xB8 @ 0x08048266
	lsl r1, r1, #0x01 @ 0x08048268
	cmp r0, r1 @ 0x0804826a
	bne .L_080482B4 @ 0x0804826c
	ldr r0, [r5, #0x00] @ 0x0804826e
	bl sub_8060A60 @ 0x08048270
	ldr r6, [r5, #0x14] @ 0x08048274
	cmp r6, #0x00 @ 0x08048276
	beq .L_08048292 @ 0x08048278
	ldr r0, [r5, #0x00] @ 0x0804827a
	ldr r2, [r5, #0x04] @ 0x0804827c
	ldr r3, [r5, #0x08] @ 0x0804827e
	mov r4, #0x00 @ 0x08048280
	str r4, [sp, #0x000] @ 0x08048282
	str r4, [sp, #0x004] @ 0x08048284
	mov r1, #0x01 @ 0x08048286
	str r1, [sp, #0x008] @ 0x08048288
	str r4, [sp, #0x00C] @ 0x0804828a
	add r1, r6, #0x0 @ 0x0804828c
	bl LoadSpriteSheet @ 0x0804828e
.L_08048292:
	mov r0, #0xA0 @ 0x08048292
	lsl r0, r0, #0x08 @ 0x08048294
	str r0, [r5, #0x0C] @ 0x08048296
	b .L_080482B4 @ 0x08048298
	.align 2, 0
.L_0804829C:
	.4byte 0x03000640
.L_080482A0:
	.4byte 0xffffa000
.L_080482A4:
	.4byte 0x03000638
.L_080482A8:
	.4byte 0x03000660
.L_080482AC:
	ldr r1, .L_080482C8 @ 0x080482ac
	mov r0, #0xA8 @ 0x080482ae
	lsl r0, r0, #0x09 @ 0x080482b0
	str r0, [r1, #0x0C] @ 0x080482b2
.L_080482B4:
	mov r0, #0x20 @ 0x080482b4
	ldrh r1, [r7, #0x00] @ 0x080482b6
	and r0, r1 @ 0x080482b8
	cmp r0, #0x00 @ 0x080482ba
	beq .L_080482D0 @ 0x080482bc
	ldr r1, .L_080482CC @ 0x080482be
	mov r0, #0x90 @ 0x080482c0
	lsl r0, r0, #0x08 @ 0x080482c2
	b .L_080482D6 @ 0x080482c4
	.align 2, 0
.L_080482C8:
	.4byte 0x03000660
.L_080482CC:
	.4byte 0x03000680
.L_080482D0:
	ldr r1, .L_08048308 @ 0x080482d0
	mov r0, #0xB0 @ 0x080482d2
	lsl r0, r0, #0x08 @ 0x080482d4
.L_080482D6:
	str r0, [r1, #0x10] @ 0x080482d6
	ldrh r4, [r7, #0x00] @ 0x080482d8
	mov r0, #0x04 @ 0x080482da
	and r0, r4 @ 0x080482dc
	cmp r0, #0x00 @ 0x080482de
	bne .L_080482E4 @ 0x080482e0
	b .L_080485CA @ 0x080482e2
.L_080482E4:
	ldr r1, .L_0804830C @ 0x080482e4
	mov r0, #0x01 @ 0x080482e6
	ldrh r1, [r1, #0x00] @ 0x080482e8
	and r0, r1 @ 0x080482ea
	cmp r0, #0x00 @ 0x080482ec
	beq .L_080482F2 @ 0x080482ee
	b .L_080485CA @ 0x080482f0
.L_080482F2:
	ldr r0, .L_08048310 @ 0x080482f2
	ldr r3, [r0, #0x00] @ 0x080482f4
	ldrb r2, [r3, #0x00] @ 0x080482f6
	add r6, r0, #0x0 @ 0x080482f8
	cmp r2, #0x7B @ 0x080482fa
	beq .L_0804832A @ 0x080482fc
	cmp r2, #0x7B @ 0x080482fe
	bgt .L_08048314 @ 0x08048300
	cmp r2, #0x00 @ 0x08048302
	beq .L_0804831A @ 0x08048304
	b .L_0804859C @ 0x08048306
.L_08048308:
	.4byte 0x03000680
.L_0804830C:
	.4byte 0x03005df0
.L_08048310:
	.4byte 0x0300069c
.L_08048314:
	cmp r2, #0x7D @ 0x08048314
	beq .L_08048324 @ 0x08048316
	b .L_0804859C @ 0x08048318
.L_0804831A:
	ldr r0, .L_08048320 @ 0x0804831a
	and r0, r4 @ 0x0804831c
	b .L_080484B6 @ 0x0804831e
.L_08048320:
	.4byte 0x0000fffb
.L_08048324:
	add r0, r3, #0x1 @ 0x08048324
	str r0, [r6, #0x00] @ 0x08048326
	b .L_080485CA @ 0x08048328
.L_0804832A:
	add r0, r3, #0x1 @ 0x0804832a
	str r0, [r6, #0x00] @ 0x0804832c
	ldrb r0, [r3, #0x01] @ 0x0804832e
	sub r0, #0x2F @ 0x08048330
	cmp r0, #0x45 @ 0x08048332
	bls .L_08048338 @ 0x08048334
	b .L_080485CA @ 0x08048336
.L_08048338:
	lsl r0, r0, #0x02 @ 0x08048338
	ldr r1, .L_08048344 @ 0x0804833a
	add r0, r0, r1 @ 0x0804833c
	ldr r0, [r0, #0x00] @ 0x0804833e
	mov pc, r0 @ 0x08048340
	.align 2, 0
.L_08048344:
	.4byte 0x08048348
	.4byte 0x08048460
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080484d8
	.4byte 0x080484f4
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x08048564
	.4byte 0x080485ca
	.4byte 0x08048548
	.4byte 0x08048580
	.4byte 0x080485ca
	.4byte 0x080485ca
	.4byte 0x08048580
	ldr r1, [r6, #0x00] @ 0x08048460
	add r0, r1, #0x1 @ 0x08048462
	str r0, [r6, #0x00] @ 0x08048464
	ldrb r1, [r1, #0x01] @ 0x08048466
	add r0, #0x01 @ 0x08048468
	str r0, [r6, #0x00] @ 0x0804846a
	cmp r1, #0x6E @ 0x0804846c
	beq .L_080484C4 @ 0x0804846e
	cmp r1, #0x6E @ 0x08048470
	bgt .L_08048488 @ 0x08048472
	cmp r1, #0x61 @ 0x08048474
	beq .L_08048492 @ 0x08048476
	cmp r1, #0x61 @ 0x08048478
	bgt .L_08048482 @ 0x0804847a
	cmp r1, #0x2F @ 0x0804847c
	beq .L_080484B0 @ 0x0804847e
	b .L_080485CA @ 0x08048480
.L_08048482:
	cmp r1, #0x62 @ 0x08048482
	beq .L_080484A0 @ 0x08048484
	b .L_080485CA @ 0x08048486
.L_08048488:
	cmp r1, #0x71 @ 0x08048488
	beq .L_080484C4 @ 0x0804848a
	cmp r1, #0x74 @ 0x0804848c
	beq .L_080484C4 @ 0x0804848e
	b .L_080485CA @ 0x08048490
.L_08048492:
	ldr r0, .L_0804849C @ 0x08048492
	ldrh r2, [r7, #0x00] @ 0x08048494
	and r0, r2 @ 0x08048496
	strh r0, [r7, #0x00] @ 0x08048498
	b .L_080485CA @ 0x0804849a
.L_0804849C:
	.4byte 0x0000fff7
.L_080484A0:
	ldr r0, .L_080484AC @ 0x080484a0
	ldrh r1, [r7, #0x00] @ 0x080484a2
	and r0, r1 @ 0x080484a4
	strh r0, [r7, #0x00] @ 0x080484a6
	b .L_080485CA @ 0x080484a8
	.align 2, 0
.L_080484AC:
	.4byte 0x0000ffef
.L_080484B0:
	ldr r0, .L_080484C0 @ 0x080484b0
	ldrh r2, [r7, #0x00] @ 0x080484b2
	and r0, r2 @ 0x080484b4
.L_080484B6:
	mov r1, #0x22 @ 0x080484b6
	orr r0, r1 @ 0x080484b8
	strh r0, [r7, #0x00] @ 0x080484ba
	b .L_080485CA @ 0x080484bc
	.align 2, 0
.L_080484C0:
	.4byte 0x0000fffb
.L_080484C4:
	ldr r0, .L_080484D0 @ 0x080484c4
	ldr r1, .L_080484D4 @ 0x080484c6
	ldrb r1, [r1, #0x00] @ 0x080484c8
	strb r1, [r0, #0x00] @ 0x080484ca
	b .L_080485CA @ 0x080484cc
	.align 2, 0
.L_080484D0:
	.4byte 0x0300063a
.L_080484D4:
	.4byte 0x0300063b
	ldr r0, [r6, #0x00] @ 0x080484d8
	add r0, #0x01 @ 0x080484da
	str r0, [r6, #0x00] @ 0x080484dc
	mov r1, #0x08 @ 0x080484de
	ldrh r2, [r7, #0x00] @ 0x080484e0
	orr r1, r2 @ 0x080484e2
	strh r1, [r7, #0x00] @ 0x080484e4
	ldr r4, .L_080484EC @ 0x080484e6
	ldr r1, .L_080484F0 @ 0x080484e8
	b .L_08048508 @ 0x080484ea
.L_080484EC:
	.4byte 0x03000640
.L_080484F0:
	.4byte 0xffff8000
	ldr r0, [r6, #0x00] @ 0x080484f4
	add r0, #0x01 @ 0x080484f6
	str r0, [r6, #0x00] @ 0x080484f8
	mov r1, #0x10 @ 0x080484fa
	ldrh r2, [r7, #0x00] @ 0x080484fc
	orr r1, r2 @ 0x080484fe
	strh r1, [r7, #0x00] @ 0x08048500
	ldr r4, .L_0804853C @ 0x08048502
	mov r1, #0xB8 @ 0x08048504
	lsl r1, r1, #0x09 @ 0x08048506
.L_08048508:
	str r1, [r4, #0x0C] @ 0x08048508
	bl sub_8048F80 @ 0x0804850a
	add r5, r0, #0x0 @ 0x0804850e
	ldr r0, [r6, #0x00] @ 0x08048510
	bl sub_8048FB4 @ 0x08048512
	str r0, [r6, #0x00] @ 0x08048516
	add r0, r5, #0x0 @ 0x08048518
	bl GetTalkingHead @ 0x0804851a
	add r6, r0, #0x0 @ 0x0804851e
	ldr r0, [r6, #0x18] @ 0x08048520
	str r0, [r4, #0x14] @ 0x08048522
	ldr r0, [r6, #0x1C] @ 0x08048524
	str r0, [r4, #0x18] @ 0x08048526
	ldr r3, .L_08048540 @ 0x08048528
	ldr r0, [r6, #0x1C] @ 0x0804852a
	ldr r1, .L_08048544 @ 0x0804852c
	mov r2, #0x80 @ 0x0804852e
	lsl r2, r2, #0x01 @ 0x08048530
	ldr r3, [r3, #0x00] @ 0x08048532
	bl _call_via_r3 @ 0x08048534
	b .L_080485CA @ 0x08048538
	.align 2, 0
.L_0804853C:
	.4byte 0x03000660
.L_08048540:
	.4byte 0x0807c144
.L_08048544:
	.4byte 0x05000200
	ldr r0, [r6, #0x00] @ 0x08048548
	add r0, #0x01 @ 0x0804854a
	str r0, [r6, #0x00] @ 0x0804854c
	ldr r2, .L_0804855C @ 0x0804854e
	ldr r1, .L_08048560 @ 0x08048550
	ldrb r0, [r1, #0x00] @ 0x08048552
	strb r0, [r2, #0x00] @ 0x08048554
	mov r0, #0x0F @ 0x08048556
	strb r0, [r1, #0x00] @ 0x08048558
	b .L_080485CA @ 0x0804855a
.L_0804855C:
	.4byte 0x0300063b
.L_08048560:
	.4byte 0x0300063a
	ldr r0, [r6, #0x00] @ 0x08048564
	add r0, #0x01 @ 0x08048566
	str r0, [r6, #0x00] @ 0x08048568
	ldr r2, .L_08048578 @ 0x0804856a
	ldr r1, .L_0804857C @ 0x0804856c
	ldrb r0, [r1, #0x00] @ 0x0804856e
	strb r0, [r2, #0x00] @ 0x08048570
	mov r0, #0x0D @ 0x08048572
	strb r0, [r1, #0x00] @ 0x08048574
	b .L_080485CA @ 0x08048576
.L_08048578:
	.4byte 0x0300063b
.L_0804857C:
	.4byte 0x0300063a
	ldr r0, [r6, #0x00] @ 0x08048580
	add r0, #0x01 @ 0x08048582
	str r0, [r6, #0x00] @ 0x08048584
	ldr r2, .L_08048594 @ 0x08048586
	ldr r1, .L_08048598 @ 0x08048588
	ldrb r0, [r1, #0x00] @ 0x0804858a
	strb r0, [r2, #0x00] @ 0x0804858c
	mov r0, #0x0E @ 0x0804858e
	strb r0, [r1, #0x00] @ 0x08048590
	b .L_080485CA @ 0x08048592
.L_08048594:
	.4byte 0x0300063b
.L_08048598:
	.4byte 0x0300063a
.L_0804859C:
	ldr r0, [r6, #0x00] @ 0x0804859c
	ldrb r0, [r0, #0x00] @ 0x0804859e
	str r0, [sp, #0x010] @ 0x080485a0
	ldr r0, .L_080485DC @ 0x080485a2
	ldrb r2, [r0, #0x00] @ 0x080485a4
	ldr r0, [sp, #0x018] @ 0x080485a6
	add r1, sp, #0x010 @ 0x080485a8
	bl debug_sub_080606CC @ 0x080485aa
	ldr r0, [r6, #0x00] @ 0x080485ae
	add r0, #0x01 @ 0x080485b0
	str r0, [r6, #0x00] @ 0x080485b2
	ldr r1, [sp, #0x018] @ 0x080485b4
	ldr r0, [r1, #0x1C] @ 0x080485b6
	cmp r0, #0x78 @ 0x080485b8
	bne .L_080485CA @ 0x080485ba
	ldr r0, .L_080485E0 @ 0x080485bc
	ldr r1, .L_080485E4 @ 0x080485be
	ldrh r2, [r0, #0x00] @ 0x080485c0
	and r1, r2 @ 0x080485c2
	mov r2, #0x22 @ 0x080485c4
	orr r1, r2 @ 0x080485c6
	strh r1, [r0, #0x00] @ 0x080485c8
.L_080485CA:
	add sp, #0x01C @ 0x080485ca
	pop {r3, r4, r5} @ 0x080485cc
	mov r8, r3 @ 0x080485ce
	mov r9, r4 @ 0x080485d0
	mov r10, r5 @ 0x080485d2
	pop {r4, r5, r6, r7} @ 0x080485d4
	pop {r0} @ 0x080485d6
	bx r0 @ 0x080485d8
	.align 2, 0
.L_080485DC:
	.4byte 0x0300063a
.L_080485E0:
	.4byte 0x03000638
.L_080485E4:
	.4byte 0x0000fffb
.size debug_sub_08047E38, . - debug_sub_08047E38
