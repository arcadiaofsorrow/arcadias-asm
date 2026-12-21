thumb
.align 2

.global RTBC_LCDHook
.type RTBC_LCDHook, %function
RTBC_LCDHook:
    strb r0, [r1]
    ldr r3, =0x08000E9D
    bl CallR3
    ldr r0, =0x03005257
    ldrb r1, [r0]
    movs r2, #0x80
    tst r1, r2
    beq Finish
    ldr r0, =0x0809558C
    ldr r0, [r0]
    lsrs r1, r0, #25
    cmp r1, #4
    bne Finish
    movs r1, #1
    tst r0, r1
    beq Finish
    subs r0, #1
    ldr r1, [r0]
    ldr r2, =0x1C04B510
    cmp r1, r2
    bne Finish
    ldr r1, [r0, #4]
    ldr r2, =0x4B1920A4
    cmp r1, r2
    bne Finish
    adds r0, #0x80
    ldr r1, [r0]
    ldr r2, =0x03005258
    cmp r1, r2
    bne Finish
    ldr r1, [r0, #4]
    ldr r2, =0x0202B62C
    cmp r1, r2
    bne Finish
    ldrb r3, [r0, #12]
    ldr r0, =0x03005258
    ldrb r1, [r0]
    cmp r1, r3
    beq Finish
    ldr r0, =0x0202BCF0
    ldrb r0, [r0, #14]
    cmp r0, r1
    beq Mask
    cmp r0, r3
    bne Finish
    ldr r0, =0x08591AC0
    ldr r3, =0x08002E9D
    bl CallR3
    cmp r0, #0
    beq CheckMap
    ldr r0, [r0, #0x30]
    ldr r1, =0x0202B62C
    cmp r0, r1
    beq Mask
CheckMap:
    ldr r0, =0x0859A1F0
    ldr r3, =0x08002E9D
    bl CallR3
    cmp r0, #0
    beq Finish
    ldr r0, [r0, #4]
    ldr r1, =0x0859A300
    subs r2, r0, r1
    cmp r2, #0x18
    bls Mask
    adds r1, #8
    ldr r2, [r1]
    cmp r2, #13
    bne Finish
    ldr r1, [r1, #4]
    lsrs r2, r1, #25
    cmp r2, #4
    bne Finish
    ldr r2, [r1, #8]
    cmp r2, #2
    bne Finish
    ldr r2, [r1, #12]
    ldr r3, =0x080155C5
    cmp r2, r3
    bne Finish
    subs r2, r0, r1
    cmp r2, #0x18
    bhi Finish
Mask:
    ldr r0, =0x04000000
    movs r1, #0
    strh r1, [r0]
    adds r0, #0x50
    movs r1, #0xE0
    strh r1, [r0]
    movs r1, #16
    strh r1, [r0, #4]
Finish:
    ldr r3, =0x0800114D
    bl CallR3
    ldr r3, =0x080152D7
    bx r3
CallR3:
    bx r3
.align 2
.ltorg
