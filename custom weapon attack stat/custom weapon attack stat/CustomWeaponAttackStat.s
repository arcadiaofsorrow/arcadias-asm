.thumb
.align 2

.global CWA_AttackStat
CWA_AttackStat:
    mov r0, #0x5A
    strh r5, [r4, r0]
    mov r0, #0x48
    ldrb r0, [r4, r0]
    cmp r0, #0
    beq DefaultStat
    ldr r1, TablePointer
    mov r5, #0xFF
    lsl r5, r5, #8
    mov r3, #0xFF

FindItem:
    ldrh r2, [r1]
    cmp r2, r5
    beq DefaultStat
    ldrb r2, [r1]
    cmp r0, r2
    beq FoundItem
    add r1, #2
    sub r3, #1
    bne FindItem
    b DefaultStat

FoundItem:
    ldrb r0, [r1, #1]
    cmp r0, #0
    beq DefaultStat
    cmp r0, #7
    bhi DefaultStat
    adr r1, StatOffsets
    ldrb r7, [r1, r0]
    b AddStat

DefaultStat:
    mov r7, #0x14
    mov r0, #0x4C
    ldr r0, [r4, r0]
    mov r5, #0x40
    tst r5, r0
    bne MagicStat
    mov r0, #0x50
    ldrb r0, [r4, r0]
    cmp r0, #0x0B
    beq AddStat
    cmp r0, #4
    blt AddStat
MagicStat:
    mov r7, #0x3A

AddStat:
    ldrb r7, [r6, r7]
    mov r5, #0x5A
    ldrh r0, [r4, r5]
    add r0, r0, r7
    strh r0, [r4, r5]
    add r4, #0x5A
    bx lr

.align 2
StatOffsets:
    .byte 0x00, 0x14, 0x3A, 0x15, 0x16, 0x19, 0x17, 0x18

.align 2
    .ascii "CWA2STAT"
TablePointer:
    .word CWA_ItemAttackStatTable

.align 2
.global CWA_ItemAttackStatTable
.type CWA_ItemAttackStatTable, %object
CWA_ItemAttackStatTable:
    .byte 0x00, 0xFF
.size CWA_ItemAttackStatTable, . - CWA_ItemAttackStatTable
.align 2
