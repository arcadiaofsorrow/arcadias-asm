
.thumb
.align 2

.equ GetUnit,
.equ DurationSlot,
.equ UnavailableMask,
.equ PetrifyStateMask,

.global ApplyStatusToAll
.type ApplyStatusToAll, %function
ApplyStatusToAll:
    push {r4-r7, lr}

    ldr r0, [r0, #0x38]
    ldrb r1, [r0, #2]
    ldrb r6, [r0, #3]
    cmp r1, #2
    bhi .Ldone
    cmp r6, #15
    bhi .Ldone
    cmp r6, #0
    beq .Lrange

    ldr r2, =DurationSlot
    ldr r2, [r2]
    cmp r2, #1
    blo .Ldone
    cmp r2, #15
    bhi .Ldone
    lsl r2, r2, #4
    orr r6, r2

.Lrange:
    mov r4, #1
    cmp r1, #0
    beq .LendRange
    mov r4, #0x81
    cmp r1, #1
    beq .LendRange
    mov r4, #0x41

.LendRange:
    lsl r5, r4, #0
    add r5, #0x3F
    ldr r7, =GetUnit

.Lloop:
    lsl r0, r4, #0
    mov lr, r7
    .short 0xF800
    cmp r0, #0
    beq .Lnext
    ldr r1, [r0]
    cmp r1, #0
    beq .Lnext
    ldr r1, [r0, #0x0C]
    ldr r2, =UnavailableMask
    tst r1, r2
    bne .Lnext
    ldrb r2, [r0, #0x13]
    cmp r2, #0
    beq .Lnext

    mov r2, #0x30
    ldrb r3, [r0, r2]
    strb r6, [r0, r2]

    mov r2, #0x0F
    and r3, r2
    and r2, r6
    cmp r2, #0x0B
    beq .Lstone
    cmp r2, #0x0D
    beq .Lstone
    cmp r3, #0x0B
    beq .Lunstone
    cmp r3, #0x0D
    bne .Lnext
.Lunstone:
    ldr r2, =PetrifyStateMask
    bic r1, r2
    str r1, [r0, #0x0C]
    b .Lnext
.Lstone:
    ldr r2, =PetrifyStateMask
    orr r1, r2
    str r1, [r0, #0x0C]

.Lnext:
    add r4, #1
    cmp r4, r5
    blo .Lloop

.Ldone:
    pop {r4-r7, pc}

.size ApplyStatusToAll, .-ApplyStatusToAll
.align 2
.ltorg
