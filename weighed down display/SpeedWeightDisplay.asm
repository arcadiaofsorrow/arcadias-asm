.thumb
.align 2

.equ GetUnitEquippedWeapon, 0x08016B29
.equ GetItemWeight,         0x0801760D
.equ GetUnitConstitution,   0x08019285
.equ GetUnitSpeed,          0x08019210
.equ StatBarReturn,         0x080870D9

.global SpeedWeightDisplay
.type SpeedWeightDisplay, %function
SpeedWeightDisplay:
    ldr r5, [sp, #48]
    push {r1, r2, r4, r6, r7, lr}

    mov r4, lr
    mov r0, #1
    bic r4, r0
    ldr r0, =0x08000040
    cmp r4, r0
    blo Resume
    ldr r0, =0x0A000000
    cmp r4, r0
    bhs Resume

    add r0, r4, #0
    sub r0, #0x22
    mov r1, #8
    bl IsSpeedRow
    cmp r0, #0
    bne ApplyWeight

    add r0, r4, #0
    sub r0, #0x1E
    mov r1, #6
    bl IsSpeedRow
    cmp r0, #0
    beq Resume

ApplyWeight:
    ldr r4, [sp, #40]
    cmp r4, #0
    beq Resume

    add r0, r4, #0
    ldr r3, =GetUnitEquippedWeapon
    bl CallR3
    cmp r0, #0
    beq Resume

    ldr r3, =GetItemWeight
    bl CallR3
    add r6, r0, #0

    add r0, r4, #0
    ldr r3, =GetUnitConstitution
    bl CallR3
    lsl r0, r0, #24
    asr r0, r0, #24

    sub r6, r6, r0
    cmp r6, #0
    ble Resume

    sub r5, r5, r6
    bge Resume
    mov r5, #0

Resume:
    pop {r1, r2, r4, r6, r7}
    pop {r3}
    mov lr, r3

    sub r0, r5, r7
    mov r9, r0
    lsl r6, r2, #5
    ldr r3, =StatBarReturn
    bx r3

IsSpeedRow:
    push {r4-r6, lr}
    add r4, r0, #0
    add r5, r1, #0

    adr r1, SpeedRowSignature
    mov r2, #9

CheckSignature:
    ldrh r3, [r0]
    ldrh r6, [r1]
    cmp r3, r6
    bne NotSpeed
    add r0, #2
    add r1, #2
    sub r2, #1
    bne CheckSignature

    sub r0, r4, r5
    ldrh r1, [r0]
    lsr r2, r1, #8
    cmp r2, #0x4B
    bne NotSpeed
    lsl r1, r1, #24
    lsr r1, r1, #22
    add r0, #4
    mov r2, #3
    bic r0, r2
    add r0, r0, r1
    ldr r0, [r0]
    ldr r1, =GetUnitSpeed
    cmp r0, r1
    bne NotSpeed

    mov r0, #1
    b ReturnCheck

NotSpeed:
    mov r0, #0

ReturnCheck:
    pop {r4-r6}
    pop {r1}
    bx r1

CallR3:
    bx r3

.align 2
SpeedRowSignature:
    .hword 0x4641, 0x2316, 0x56CB, 0x9000, 0x6848
    .hword 0x7D80, 0x0600, 0x1600, 0x9001

.align 2
.ltorg
