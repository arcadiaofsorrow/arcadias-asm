.thumb
.align 2

.global CBR_PreBattle
.type CBR_PreBattle, %function
CBR_PreBattle:
    push {r4, lr}
    mov r4, r0
    ldr r3, OriginalCalc
    bl CallR3
    mov r0, r4
    bl CBR_Apply
    pop {r4}
    pop {r0}
    bx r0

CallR3:
    bx r3

.global CBR_Apply
.type CBR_Apply, %function
CBR_Apply:
    push {r4-r7, lr}
    mov r4, r0
    cmp r4, #0
    beq Done
    ldr r1, [r4]
    cmp r1, #0
    beq Done
    ldr r1, [r4, #4]
    cmp r1, #0
    beq Done
    ldrb r5, [r1, #4]
    cmp r5, #0
    beq Done
    ldrb r6, [r4, #0x0B]
    cmp r6, #0
    beq Done
    lsr r6, r6, #6
    cmp r6, #2
    bhi Done
    add r6, #1
    ldr r1, TablePointer
    mov r7, #0
    mov r2, #255
    lsl r2, r2, #2

FindRow:
    ldrh r3, [r1]
    mov r0, #0xFF
    lsl r0, r0, #8
    cmp r3, r0
    beq UseFallback
    ldrb r0, [r1]
    cmp r0, r5
    bne NextRow
    ldrb r0, [r1, #1]
    cmp r0, r6
    beq ApplyRow
    cmp r0, #0
    bne NextRow
    cmp r7, #0
    bne NextRow
    mov r7, r1

NextRow:
    add r1, #6
    sub r2, #1
    bne FindRow

UseFallback:
    cmp r7, #0
    beq Done
    mov r1, r7

ApplyRow:
    mov r0, r4
    add r0, #0x60
    mov r2, #2
    ldsb r2, [r1, r2]
    bl AddRate
    add r0, #2
    mov r2, #3
    ldsb r2, [r1, r2]
    bl AddRate
    add r0, #4
    mov r2, #4
    ldsb r2, [r1, r2]
    bl AddRate
    add r0, #2
    mov r2, #5
    ldsb r2, [r1, r2]
    bl AddRate

Done:
    pop {r4-r7}
    pop {r0}
    bx r0

AddRate:
    cmp r2, #0
    beq RateDone
    mov r3, #0
    ldsh r3, [r0, r3]
    add r2, r2, r3
    bge CheckMax
    mov r2, #0
CheckMax:
    mov r3, #0x80
    lsl r3, r3, #8
    sub r3, #1
    cmp r2, r3
    ble StoreRate
    mov r2, r3
StoreRate:
    strh r2, [r0]
RateDone:
    bx lr

.align 2
OriginalCalc:
    .word 0x08B82A21

.align 2
    .ascii "CBR1TAB!"
TablePointer:
    .word CBR_Table

.align 2
.global CBR_Table
.type CBR_Table, %object
CBR_Table:
    .byte 0x00, 0xFF, 0, 0, 0, 0
.size CBR_Table, . - CBR_Table
.align 2
.ltorg
