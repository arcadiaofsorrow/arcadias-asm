
.thumb
.text
.align 2

.equ GetUnit,           0x08019431
.equ PetrifyStateMask,  0x00000442

.global SilentlyRecoverAll
.type SilentlyRecoverAll, %function
SilentlyRecoverAll:
    push {r4-r6, lr}

    ldr r0, [r0, #0x38]
    ldrh r0, [r0, #2]
    cmp r0, #2
    bhi .Ldone

    movs r4, #0x01
    cmp r0, #0
    beq .Lrange
    movs r4, #0x81
    cmp r0, #1
    beq .Lrange
    movs r4, #0x41

.Lrange:
    lsls r5, r4, #0
    adds r5, #0x3F
    ldr r6, =GetUnit

.Lloop:
    lsls r0, r4, #0
    mov lr, r6
    .short 0xF800
    cmp r0, #0
    beq .Lnext
    ldr r1, [r0, #0]
    cmp r1, #0
    beq .Lnext

    movs r1, #0x30
    ldrb r2, [r0, r1]
    cmp r2, #0
    beq .Lnext
    movs r3, #0
    strb r3, [r0, r1]

    movs r1, #0x0F
    ands r2, r1
    cmp r2, #0x0B
    beq .Lunpetrify
    cmp r2, #0x0D
    bne .Lnext

.Lunpetrify:
    ldr r2, [r0, #0x0C]
    ldr r1, =PetrifyStateMask
    bics r2, r1
    str r2, [r0, #0x0C]

.Lnext:
    adds r4, #1
    cmp r4, r5
    blo .Lloop

.Ldone:
    pop {r4-r6, pc}

.size SilentlyRecoverAll, .-SilentlyRecoverAll
.align 2
.ltorg
