.thumb
.align 2

.equ EventSlots, 0x030004B8
.equ MapSize, 0x0202E4D4
.equ GetUnit, 0x08019431
.equ GetUnitFromEventParam, 0x0800BC51

.global InventoryItemChange
.type InventoryItemChange, %function
InventoryItemChange:
    push {r4-r7, lr}
    ldr r1, [r0, #0x38]
    ldrb r5, [r1, #3]
    ldrb r6, [r1, #2]
    ldr r0, =EventSlots
    ldr r7, [r0, #12]
    cmp r5, #0
    bne .Lvalidate
    ldr r6, [r0, #8]

.Lvalidate:
    cmp r6, #1
    blo .Ldone
    cmp r6, #255
    bhi .Ldone
    cmp r7, #0
    beq .Ldone

    mov r1, #1
    lsl r1, r1, #8
    cmp r7, r1
    bhi .Ldone

    cmp r5, #1
    beq .Lxy
    cmp r5, #2
    beq .Lactive
    cmp r5, #4
    beq .Lslot2
    cmp r5, #3
    beq .Lslot1
    cmp r5, #0
    bne .Ldone
.Lslot1:
    ldr r4, [r0, #4]
    b .Lcharacter
.Lslot2:
    ldr r4, [r0, #8]
.Lcharacter:
    cmp r4, #1
    blo .Ldone
    cmp r4, #255
    bhi .Ldone
    mov r5, #1
.Lfind:
    lsl r0, r5, #0
    ldr r3, =GetUnit
    bl .Lcall_r3
    cmp r0, #0
    beq .Lnextunit
    ldr r1, [r0]
    cmp r1, #0
    beq .Lnextunit
    ldrb r1, [r1, #4]
    cmp r1, r4
    beq .Lfound
.Lnextunit:
    add r5, #1
    cmp r5, #0xC0
    blo .Lfind
    b .Ldone

.Lxy:
    ldr r2, [r0, #0x2C]
    lsl r0, r2, #16
    lsr r0, r0, #16
    lsr r1, r2, #16
    ldr r2, =MapSize
    ldrh r3, [r2]
    cmp r0, r3
    bhs .Ldone
    ldrh r3, [r2, #2]
    cmp r1, r3
    bhs .Ldone
    ldr r3, [r2, #4]
    cmp r3, #0
    beq .Ldone
    lsl r1, r1, #2
    ldr r3, [r3, r1]
    cmp r3, #0
    beq .Ldone
    ldrb r0, [r3, r0]
    cmp r0, #0
    beq .Ldone
    ldr r3, =GetUnit
    bl .Lcall_r3
    b .Lcheckunit

.Lactive:
    mov r0, #1
    neg r0, r0
    ldr r3, =GetUnitFromEventParam
    bl .Lcall_r3

.Lcheckunit:
    cmp r0, #0
    beq .Ldone
    ldr r1, [r0]
    cmp r1, #0
    beq .Ldone
.Lfound:
    add r0, #0x1E
    lsl r4, r0, #0
    mov r5, #5
    mov r2, #0
.Lscan:
    ldrb r0, [r4]
    cmp r0, r6
    bne .Lnextslot
    ldrb r0, [r4, #1]
    cmp r0, r7
    bls .Lremove
    sub r0, r0, r7
    strb r0, [r4, #1]
    b .Lnextslot
.Lremove:
    mov r2, #1
    mov r0, #0
    strh r0, [r4]
.Lnextslot:
    add r4, #2
    sub r5, #1
    bne .Lscan

    cmp r2, #0
    beq .Ldone
    sub r4, #10
    lsl r6, r4, #0
    mov r5, #5
.Lcompact:
    ldrh r0, [r4]
    cmp r0, #0
    beq .Ladvance
    strh r0, [r6]
    add r6, #2
.Ladvance:
    add r4, #2
    sub r5, #1
    bne .Lcompact
    mov r0, #0
.Lcleartail:
    cmp r6, r4
    beq .Ldone
    strh r0, [r6]
    add r6, #2
    b .Lcleartail

.Ldone:
    pop {r4-r7, pc}

.Lcall_r3:
    bx r3

.size InventoryItemChange, . - InventoryItemChange
.align 2
.ltorg
