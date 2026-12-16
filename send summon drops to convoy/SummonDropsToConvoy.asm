.thumb
.align 2

.macro call addr
    ldr r3, =\addr
    mov lr, r3
    .short 0xf800
.endm

.global SDTC_DropHook
.type SDTC_DropHook, %function
SDTC_DropHook:
    push {r4-r7,lr}
    lsl r4,r0,#0
    mov r6,r8
    lsl r0,r5,#0
    bl SummonOwner
    cmp r0,#0
    beq Vanilla

    lsl r0,r4,#24
    lsr r0,r0,#24
    cmp r0,#0x9a
    blo SummonProc
    cmp r0,#0xa0
    bls Vanilla
    cmp r0,#0xb8
    blo SummonProc
    cmp r0,#0xb9
    bls Vanilla
SummonProc:
    adr r0, DropProc
    lsl r1,r6,#0
    call 0x08002ce0
    str r5,[r0,#0x54]
    str r4,[r0,#0x58]
    ldr r1,=0x03004e50
    ldr r1,[r1]
    str r1,[r0,#0x5c]
    mov r1,#0
    str r1,[r0,#0x60]
    b Resume
Vanilla:
    lsl r0,r5,#0
    lsl r1,r4,#0
    lsl r2,r6,#0
    call 0x0801159c
Resume:
    pop {r4-r7}
    pop {r3}
    ldr r3,=0x0803295b
    bx r3

SummonOwner:
    ldr r0,[r0]
    ldrb r0,[r0,#4]
    ldr r1,=SDTC_Config
    ldr r2,[r1,#4]
    ldr r1,[r1]
    cmp r1,#0
    bne ValidateTable
    ldr r1,=0x0807ad54
    ldr r1,[r1]
    ldr r3,=0x0807ad66
    ldrh r2,[r3]
    lsr r3,r2,#8
    cmp r3,#0x2b
    bne NotSummon
    lsl r2,r2,#24
    lsr r2,r2,#24
    add r2,#1
ValidateTable:
    cmp r2,#0
    beq NotSummon
    mov r3,#1
    lsl r3,r3,#8
    cmp r2,r3
    bhi NotSummon
    lsr r3,r1,#25
    cmp r3,#4
    bne NotSummon
    lsl r3,r2,#1
    add r3,r1,r3
    sub r3,#1
    lsr r3,r3,#25
    cmp r3,#4
    bne NotSummon
CheckPair:
    ldrb r3,[r1,#1]
    cmp r3,r0
    bne NextPair
    ldrb r3,[r1]
    cmp r3,#0
    beq NextPair
    lsl r0,r3,#0
    bx lr
NextPair:
    add r1,#2
    sub r2,#1
    bne CheckPair
NotSummon:
    mov r0,#0
    bx lr

.type Deliver, %function
Deliver:
    push {r4-r7,lr}
    lsl r4,r0,#0
    ldr r0,[r4,#0x58]

    call 0x08016540
    lsl r5,r0,#0

    ldr r6,=0x0202bcde
    ldrh r7,[r6]
    call 0x08031594
    strh r7,[r6]
    cmp r0,#0
    bge Delivered

    ldr r0,[r4,#0x54]
    bl SummonOwner
    bl ChooseFallback
    cmp r0,#0
    bne HaveRecipient
    ldr r0,[r4,#0x54]
HaveRecipient:
    mov r1,#1
    str r1,[r4,#0x60]
    lsl r1,r5,#0
    lsl r2,r4,#0
    call 0x0801e098
Delivered:
    pop {r4-r7}
    pop {r0}
    bx r0

ChooseFallback:
    push {r4-r7,lr}
    sub sp,#4
    lsl r4,r0,#0
    mov r5,#0
    mov r6,#0
    mov r7,#1
ScanUnit:
    lsl r0,r7,#0
    call 0x08019430
    cmp r0,#0
    beq NextUnit
    ldr r1,[r0]
    cmp r1,#0
    beq NextUnit
    ldr r1,[r0,#0xc]
    mov r2,#4
    tst r1,r2
    bne NextUnit
    ldrb r1,[r0,#0x13]
    cmp r1,#0
    beq NextUnit
    str r0,[sp]
    bl SummonOwner
    cmp r0,#0
    bne NextUnit
    ldr r0,[sp]
    ldr r1,[r0]
    ldrb r1,[r1,#4]
    cmp r1,r4
    beq SetBest
    cmp r5,#0
    bne CheckSlots
SetBest:
    lsl r5,r0,#0
CheckSlots:
    lsl r2,r0,#0
    add r2,#0x1e
    mov r3,#5
SlotLoop:
    ldrh r1,[r2]
    cmp r1,#0
    beq FreeSlot
    add r2,#2
    sub r3,#1
    bne SlotLoop
    b NextUnit
FreeSlot:
    ldr r1,[r0]
    ldrb r1,[r1,#4]
    cmp r1,r4
    beq FoundRecipient
    cmp r6,#0
    bne NextUnit
    lsl r6,r0,#0
NextUnit:
    add r7,#1
    cmp r7,#0x40
    blo ScanUnit
    lsl r0,r6,#0
    cmp r0,#0
    bne FoundRecipient
    lsl r0,r5,#0
FoundRecipient:
    add sp,#4
    pop {r4-r7}
    pop {r1}
    bx r1

.type RestoreActive, %function
RestoreActive:
    ldr r1,[r0,#0x60]
    cmp r1,#0
    beq RestoreDone
    ldr r1,[r0,#0x5c]
    ldr r2,=0x03004e50
    str r1,[r2]
RestoreDone:
    bx lr
.align 2
.ltorg
.align 2
DropProc:
    .word 0x0000000e,0
    .word 0x00000002,0x08011525
    .word 0x0000000e,0
    .word 0x00000002,Deliver
    .word 0x0000000e,0
    .word 0x00000002,RestoreActive
    .word 0,0

.align 2
.global SDTC_Config
.type SDTC_Config, %object
SDTC_Config:
    .word 0,0
