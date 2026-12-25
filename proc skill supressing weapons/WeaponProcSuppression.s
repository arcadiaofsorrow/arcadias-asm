.thumb
.align 2

.global WPS_Check
.type WPS_Check, %function
WPS_Start:
WPS_Check:
    push {r0-r2, r4}
    cmp r1, #0
    beq WPS_Pass
    cmp r1, r8
    bne WPS_Pass
    ldr r2, WPS_BattleActor
    cmp r1, r2
    beq WPS_RoundCheck
    ldr r2, WPS_BattleTarget
    cmp r1, r2
    bne WPS_Pass

WPS_RoundCheck:
    ldr r3, WPS_BattleStats
    cmp r7, r3
    bne WPS_Pass
    ldr r3, WPS_HitIterator
    ldr r3, [r3]
    cmp r3, #0
    beq WPS_Pass
    cmp r6, r3
    bne WPS_Pass
    ldr r3, [r2]
    cmp r3, #0
    beq WPS_Pass
    mov r3, #0x4A
    ldrb r4, [r2, r3]
    cmp r4, #0
    bne WPS_Find
    mov r3, #0x48
    ldrb r4, [r2, r3]
    cmp r4, #0
    beq WPS_Pass

WPS_Find:
    ldr r3, WPS_TablePointer
    mov r2, #255
    mov r1, #0xFF
    lsl r1, r1, #8
WPS_Loop:
    ldrh r0, [r3]
    cmp r0, r1
    beq WPS_Pass
    ldrb r0, [r3]
    cmp r0, r4
    beq WPS_Block
    add r3, #2
    sub r2, #1
    bne WPS_Loop

WPS_Pass:
    pop {r0-r2, r4}
    ldr r3, WPS_Original
    bx r3

WPS_Block:
    pop {r0-r2, r4}
    mov r0, #0
    pop {r1}
    bx r1

.align 2
WPS_Original:
    .word 0x08B83411
WPS_BattleActor:
    .word 0x0203A4EC
WPS_BattleTarget:
    .word 0x0203A56C
WPS_BattleStats:
    .word 0x0203A4D4
WPS_HitIterator:
    .word 0x0203A608
.align 2
.space 0x80 - (. - WPS_Start), 0
.ascii "WPS1TAB!"
WPS_TablePointer:
    .word WPS_Table
.align 2
.global WPS_Table
.type WPS_Table, %object
WPS_Table:
    .byte 0x00, 0xFF
    .byte 0x00, 0x00
.align 2
.ltorg
