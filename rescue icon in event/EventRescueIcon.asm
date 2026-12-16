thumb
.align 2

.equ EventEngineExists,       0x0800D199
.equ GetGameClock,            0x08000D29
.equ CheckFlag,               0x08083DA9
.equ GetUnit,                 0x08019431
.equ GetUnitSpriteHideFlag,   0x08028145
.equ GetMu,                   0x08079B91
.equ GetMuDisplayPosition,    0x0807924D
.equ PushToSecondaryOAM,      0x08002BB9
.equ gObject_8x8,             0x08590F44
.equ gBmSt,                   0x0202BCB0
.equ gPlaySt,                 0x0202BCF0
.equ gBmMapSize,              0x0202E4D4
.equ gBmMapFog,               0x0202E4E8
.equ ProcRun,                 0x08002E85
.equ ProcFind,                0x08002E9D
.equ MapTask,                 0x0859D908
.equ FrameRoutineReturn,      0x08015329

.macro call address
    ldr r3, =\address
    bl CallR3
.endm

.global EventRescueIcon
.type EventRescueIcon, %function
EventRescueIcon:
    ldr r0, [r4, #20]
    call ProcRun

    bl DrawEventRescueIcons

    mov r0, #0
    ldr r3, =FrameRoutineReturn
    bx r3

.align 2
.ltorg

DrawEventRescueIcons:
    push {r4-r7, lr}
    sub sp, #4
    call EventEngineExists
    cmp r0, #0
    bne ClockCheck
    b Done
ClockCheck:
    ldr r0, =MapTask
    call ProcFind
    cmp r0, #0
    bne MapCheckPassed
    b Done
MapCheckPassed:
    call GetGameClock
    mov r1, #31
    and r0, r1
    cmp r0, #20
    blo FlagCheck
    b Done
FlagCheck:

    mov r0, #0x84
    call CheckFlag
    cmp r0, #0
    beq MovingStart

    mov r5, #1
StandingLoop:
    add r0, r5, #0
    call GetUnit
    add r4, r0, #0
    cmp r4, #0
    beq StandingNext
    ldr r0, [r4]
    cmp r0, #0
    beq StandingNext
    ldr r0, [r4, #0x0C]
    mov r1, #0x35
    and r0, r1
    cmp r0, #0x10
    bne StandingNext

    add r0, r4, #0
    call GetUnitSpriteHideFlag
    cmp r0, #0
    bne StandingNext
    ldr r3, =gBmSt
    mov r0, #0x10
    ldsb r0, [r4, r0]
    lsl r0, r0, #4
    mov r2, #0x0C
    ldsh r2, [r3, r2]
    sub r0, r0, r2
    mov r1, #0x11
    ldsb r1, [r4, r1]
    lsl r1, r1, #4
    mov r2, #0x0E
    ldsh r2, [r3, r2]
    sub r1, r1, r2
    ldrb r2, [r4, #0x1B]
    bl DrawRescueIcon
StandingNext:
    add r5, #1
    cmp r5, #0xC0
    blo StandingLoop

MovingStart:
    mov r5, #0
MovingLoop:
    add r0, r5, #0
    call GetMu
    add r4, r0, #0
    cmp r4, #0
    beq MovingNext
    add r0, r4, #0
    add r0, #0x3F
    ldrb r1, [r0]
    cmp r1, #6
    bhs MovingNext
    ldrb r1, [r0, #1]
    cmp r1, #0
    bne MovingNext
    ldr r6, [r4, #0x2C]
    cmp r6, #0
    beq MovingNext
    ldr r0, [r6]
    cmp r0, #0
    beq MovingNext
    ldr r7, [r6, #0x0C]
    mov r1, #0x34
    and r7, r1
    cmp r7, #0x10
    bne MovingNext

    ldr r0, [r6, #0x0C]
    mov r1, #1
    tst r0, r1
    bne GetMovingPosition
    add r0, r6, #0
    call GetUnitSpriteHideFlag
    cmp r0, #0
    beq MovingNext

GetMovingPosition:
    add r0, r4, #0
    mov r1, sp
    call GetMuDisplayPosition
    cmp r0, #0
    beq MovingNext

    ldrb r0, [r6, #0x0B]
    lsr r0, r0, #6
    cmp r0, #2
    bne DrawMoving
    ldr r0, =gPlaySt
    ldrb r0, [r0, #0x0D]
    cmp r0, #0
    beq DrawMoving
    mov r0, sp
    mov r1, #0
    ldsh r1, [r0, r1]
    mov r2, #2
    ldsh r2, [r0, r2]
    ldr r3, =gBmSt
    mov r0, #0x0C
    ldsh r0, [r3, r0]
    add r1, r1, r0
    asr r1, r1, #4
    mov r0, #0x0E
    ldsh r0, [r3, r0]
    add r2, r2, r0
    sub r2, #8
    asr r2, r2, #4
    ldr r3, =gBmMapSize
    ldrh r0, [r3]
    cmp r1, r0
    bhs MovingNext
    ldrh r0, [r3, #2]
    cmp r2, r0
    bhs MovingNext
    ldr r3, =gBmMapFog
    ldr r3, [r3]
    lsl r2, r2, #2
    ldr r3, [r3, r2]
    ldrb r0, [r3, r1]
    cmp r0, #0
    beq MovingNext

DrawMoving:
    mov r3, sp
    mov r0, #0
    ldsh r0, [r3, r0]
    sub r0, #8
    mov r1, #2
    ldsh r1, [r3, r1]
    sub r1, #16
    ldrb r2, [r6, #0x1B]
    bl DrawRescueIcon
MovingNext:
    add r5, #1
    cmp r5, #4
    blo MovingLoop

Done:
    add sp, #4
    pop {r4-r7}
    pop {r0}
    bx r0

.align 2
.ltorg

DrawRescueIcon:
    push {r4, lr}
    cmp r2, #0
    beq DrawDone
    cmp r2, #0xC0
    bhs DrawDone
    add r3, r0, #0
    add r3, #16
    mov r4, #128
    lsl r4, r4, #1
    cmp r3, r4
    bhi DrawDone
    add r3, r1, #0
    add r3, #16
    cmp r3, #176
    bhi DrawDone

    add r0, #9
    lsl r0, r0, #23
    lsr r0, r0, #23
    add r1, #7
    mov r3, #255
    and r1, r3
    lsr r2, r2, #6
    adr r3, RescuePalettes
    ldrb r3, [r3, r2]
    lsl r3, r3, #12
    ldr r4, =0x803
    add r3, r3, r4
    ldr r2, =gObject_8x8
    ldr r4, =PushToSecondaryOAM
    bl CallR4
DrawDone:
    pop {r4}
    pop {r0}
    bx r0

CallR3:
    bx r3
CallR4:
    bx r4

.align 2
RescuePalettes:
    .byte 0xC, 0xE, 0xD, 0
.align 2
.ltorg
