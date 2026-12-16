.thumb
.align 2

.global ReaverMapHook
.type ReaverMapHook, %function
ReaverMapHook:
    push {r0-r7, lr}
    mov r0, r12
    push {r0}
    bl UpdateReaverWarning
    pop {r0}
    mov r12, r0
    pop {r0-r7}
    pop {r6}
    mov lr, r6

    lsl r6, r7, #24
    cmp r0, #9
    bhi StatusOutOfRange
    ldr r1, =0x080276C9
    bx r1

StatusOutOfRange:
    ldr r1, =0x080278A7
    bx r1

.align 2
.ltorg

.thumb_func
UpdateReaverWarning:
    push {lr}

    ldrb r0, [r4, #0xB]
    lsl r0, r0, #24
    bpl UpdateExit

    ldr r0, =0x0202BD31
    ldrb r0, [r0]
    mov r1, #0x90
    tst r0, r1
    bne UpdateExit

    ldr r0, =0x03004E50
    ldr r5, [r0]
    cmp r5, #0
    beq UpdateExit
    ldrb r0, [r5, #0xB]
    mov r1, #0xC0
    tst r0, r1
    bne UpdateExit
    ldrb r0, [r5, #0xC]
    mov r1, #1
    tst r0, r1
    beq UpdateExit

    ldr r0, =0x080276B4
    ldr r1, [r0]
    ldr r2, =0x47184B00
    cmp r1, r2
    bne UpdateExit
    ldr r6, [r0, #4]
    mov r0, #3
    and r0, r6
    cmp r0, #1
    bne UpdateExit
    sub r6, #1
    lsr r0, r6, #25
    cmp r0, #4
    bne UpdateExit

    ldr r0, =0x1FC
    ldr r1, [r6, r0]
    ldr r0, =0x080276BF
    cmp r1, r0
    bne UpdateExit
    ldr r0, =0x198
    ldr r1, [r6, r0]
    ldr r0, =0x4D17E01A
    cmp r1, r0
    bne UpdateExit
    ldr r0, =0x200
    ldr r1, [r6, r0]
    ldr r0, =0x680AB530
    cmp r1, r0
    bne UpdateExit

    ldr r0, =0x1F8
    ldr r7, [r6, r0]
    ldr r0, =0xE8
    ldr r0, [r6, r0]
    cmp r0, r7
    bne UpdateExit
    lsr r0, r7, #18
    cmp r0, #0x80
    bne UpdateExit
    ldr r0, =0x0203FEFE
    cmp r7, r0
    bhi UpdateExit

    ldrb r0, [r7]
    cmp r0, #1
    beq FillReaverCache
    cmp r0, #2
    beq DisplayReaver

UpdateExit:
    pop {r0}
    bx r0

FillReaverCache:
    ldrb r0, [r7, #1]
    ldrb r1, [r4, #0xB]
    cmp r0, r1
    bne UpdateExit
    add r7, #2
    add r7, r7, r1

    mov r0, r4
    mov r1, r5
    bl EnemyHasRelevantReaver

    ldrb r2, [r7]
    mov r1, #8
    bic r2, r1
    cmp r0, #0
    beq StoreReaver
    orr r2, r1

StoreReaver:
    strb r2, [r7]
    b UpdateExit

DisplayReaver:
    ldrb r1, [r4, #0xB]
    add r7, #2
    ldrb r7, [r7, r1]
    mov r0, #8
    tst r7, r0
    beq UpdateExit

    mov r0, #3
    tst r7, r0
    bne UpdateExit

    ldr r2, =0x0202BCB0
    mov r0, #0x10
    ldsb r0, [r4, r0]
    lsl r0, r0, #4
    mov r1, #0xC
    ldsh r1, [r2, r1]
    sub r3, r0, r1
    mov r0, r3
    add r0, #0x10
    mov r1, #0x80
    lsl r1, r1, #1
    cmp r0, r1
    bhi UpdateExit

    mov r0, #0x11
    ldsb r0, [r4, r0]
    lsl r0, r0, #4
    mov r1, #0xE
    ldsh r1, [r2, r1]
    sub r0, r0, r1
    mov r1, r0
    add r1, #0x10
    cmp r1, #0xB0
    bhi UpdateExit

    sub sp, #16
    str r3, [sp, #4]
    str r0, [sp, #8]
    mov r0, #1
    str r0, [sp]
    ldr r0, =0x201
    str r0, [sp, #12]

    ldr r2, =0x200
    add r2, r6, r2
    mov lr, r2
    mov r0, #8
    mov r1, sp
    .short 0xF800
    add sp, #16
    b UpdateExit

.align 2
.ltorg

.thumb_func
EnemyHasRelevantReaver:
    push {r4-r7, lr}
    mov r4, r0
    mov r5, r1
    mov r6, #0x1E

EnemyLoop:
    ldrh r7, [r4, r6]
    cmp r7, #0
    beq EnemyNext

    ldrb r0, [r4, r6]
    ldr r3, =0x080177B0
    mov lr, r3
    .short 0xF800
    ldrb r1, [r0, #9]
    lsl r1, r1, #31
    bpl EnemyNext

    push {r0}
    mov r0, r4
    mov r1, r7
    ldr r3, =0x08016574
    mov lr, r3
    .short 0xF800
    pop {r1}
    cmp r0, #0
    beq EnemyNext

    ldrb r0, [r1, #7]
    mov r1, r5
    bl HasReaverTarget
    cmp r0, #0
    bne EnemyMatch

EnemyNext:
    add r6, #2
    cmp r6, #0x26
    ble EnemyLoop
    mov r0, #0

EnemyMatch:
    pop {r4-r7}
    pop {r1}
    bx r1

.align 2
.ltorg

.thumb_func
HasReaverTarget:
    push {r4-r7, lr}
    mov r4, r0
    mov r5, r1
    mov r6, #0x1E

ScanInventory:
    ldrh r7, [r5, r6]
    cmp r7, #0
    beq NextWeapon

    mov r0, r5
    mov r1, r7
    ldr r3, =0x08016574
    mov lr, r3
    .short 0xF800
    cmp r0, #0
    beq NextWeapon

    ldrb r0, [r5, r6]
    ldr r3, =0x080177B0
    mov lr, r3
    .short 0xF800

    ldrb r1, [r0, #9]
    lsl r1, r1, #31
    bmi NextWeapon
    ldrb r7, [r0, #7]

    ldr r2, =0x0802C7CC
    ldr r2, [r2]
    lsr r0, r2, #25
    cmp r0, #4
    bne NextWeapon
    mov r3, #255

TriangleLoop:
    ldrb r0, [r2]
    cmp r0, #0x80
    bhs NextWeapon
    cmp r0, r4
    bne NextRule
    ldrb r0, [r2, #1]
    cmp r0, r7
    bne NextRule

    ldrb r0, [r2, #2]
    lsl r0, r0, #24
    bmi Match
    ldrb r0, [r2, #3]
    lsl r0, r0, #24
    bmi Match
    b NextWeapon

NextRule:
    add r2, #4
    sub r3, #1
    bne TriangleLoop

NextWeapon:
    add r6, #2
    cmp r6, #0x26
    ble ScanInventory
    mov r0, #0
    b ReturnTarget

Match:
    mov r0, #1

ReturnTarget:
    pop {r4-r7}
    pop {r1}
    bx r1

.align 2
.ltorg
.align 2
