
.thumb
.align 2

.global InventoryItemChange
.type InventoryItemChange, %function
InventoryItemChange:
    push {r4-r7, lr}
    ldr r0, =0x030004B8
    ldr r4, [r0, #4]
    ldr r6, [r0, #8]
    ldr r7, [r0, #12]
    cmp r4, #0
    beq Done
    cmp r4, #255
    bhi Done
    cmp r6, #0
    beq Done
    cmp r6, #255
    bhi Done
    cmp r7, #0
    beq Done
    mov r1, #1
    lsl r1, r1, #8
    cmp r7, r1
    bhi Done

    mov r5, #1
FindUnit:
    lsl r0, r5, #0
    ldr r3, =0x08019431
    bl CallR3
    cmp r0, #0
    beq NextUnit
    ldr r1, [r0]
    cmp r1, #0
    beq NextUnit
    ldrb r1, [r1, #4]
    cmp r1, r4
    beq Found
NextUnit:
    add r5, #1
    cmp r5, #0xC0
    blo FindUnit
    b Done

Found:
    add r0, #0x1E
    lsl r4, r0, #0
    mov r5, #5
    mov r2, #0
Scan:
    ldrb r0, [r4]
    cmp r0, r6
    bne NextSlot
    ldrb r0, [r4, #1]
    cmp r0, r7
    bls Remove
    sub r0, r0, r7
    strb r0, [r4, #1]
    b NextSlot
Remove:
    mov r2, #1
    mov r0, #0
    strh r0, [r4]
NextSlot:
    add r4, #2
    sub r5, #1
    bne Scan

    cmp r2, #0
    beq Done
    sub r4, #10
    lsl r6, r4, #0
    mov r5, #5
Compact:
    ldrh r0, [r4]
    cmp r0, #0
    beq Advance
    strh r0, [r6]
    add r6, #2
Advance:
    add r4, #2
    sub r5, #1
    bne Compact
    mov r0, #0
ClearTail:
    cmp r6, r4
    beq Done
    strh r0, [r6]
    add r6, #2
    b ClearTail

Done:
    pop {r4-r7}
    pop {r0}
    bx r0
.size InventoryItemChange, . - InventoryItemChange

.thumb_func
CallR3:
    bx r3

.align 2
.ltorg

