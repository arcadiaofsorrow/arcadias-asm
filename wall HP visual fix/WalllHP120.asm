.thumb
.align 2

.global WallHP120Hook
.type WallHP120Hook, %function
WallHP120Hook:
    push {r5,r6}
    ldrb r5, [r4,#0x12]

    add r0, r0, r1
    mov r1, #0x10
    ldsb r1, [r4,r1]
    ldr r0, [r0]
    add r0, r0, r1
    ldrb r0, [r0]
    mov r6, r0

    bl OriginalObstacleDispatch

    ldr r0, =0x0802C910
    ldr r1, [r0]
    ldr r2, =0x47184B00
    cmp r1, r2
    bne Done
    ldr r2, [r0,#4]
    mov r0, #3
    and r0, r2
    cmp r0, #1
    bne Done
    sub r2, #1
    lsr r0, r2, #25
    cmp r0, #4
    bne Done

    ldr r0, [r2]
    ldr r1, =0x78114A0C
    cmp r0, r1
    bne Done
    ldr r0, [r2,#0x20]
    ldr r1, =0xD10228FF
    cmp r0, r1
    bne Done
    ldr r0, [r2,#0x24]
    ldr r1, =0x312C4905
    cmp r0, r1
    bne Done
    ldr r0, [r2,#0x28]
    ldr r1, =0x74A07808
    cmp r0, r1
    bne Done

    ldr r2, [r2,#0x34]
    mov r0, #3
    tst r0, r2
    bne Done
    lsr r0, r2, #25
    cmp r0, #4
    bne Done
    mov r3, #1
    lsl r3, r3, #8

FindTerrain:
    ldrb r0, [r2]
    cmp r0, #0
    beq Done
    cmp r0, r6
    beq FoundTerrain
    add r2, #4
    sub r3, #1
    bne FindTerrain
    b Done

FoundTerrain:
    ldrb r0, [r2,#2]
    cmp r0, #0xFF
    bne Done
    strb r5, [r4,#0x12]

Done:
    pop {r5,r6}
    pop {r4}
    pop {r0}
    bx r0

OriginalObstacleDispatch:
    push {r4,lr}
    ldr r3, =0x0802C911
    bx r3

.align 2
.ltorg
.align 2
