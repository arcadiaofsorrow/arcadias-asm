.thumb

.equ TonicState,     0x0203FA00
.equ prCallSequence, 0x08B7E8A1

.org 0x000
TonicStrGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x01
    tst  r2, r3
    beq  TonicStrGetter_End
    add  r0, #0x02
TonicStrGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x040
TonicMagGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x02
    tst  r2, r3
    beq  TonicMagGetter_End
    add  r0, #0x02
TonicMagGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x080
TonicSklGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x04
    tst  r2, r3
    beq  TonicSklGetter_End
    add  r0, #0x02
TonicSklGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x0C0
TonicSpdGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x08
    tst  r2, r3
    beq  TonicSpdGetter_End
    add  r0, #0x02
TonicSpdGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x100
TonicLckGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x10
    tst  r2, r3
    beq  TonicLckGetter_End
    add  r0, #0x02
TonicLckGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x140
TonicDefGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x20
    tst  r2, r3
    beq  TonicDefGetter_End
    add  r0, #0x02
TonicDefGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x180
TonicResGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x40
    tst  r2, r3
    beq  TonicResGetter_End
    add  r0, #0x02
TonicResGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.org 0x1C0
TonicHPGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    mov  r3, #0x80
    tst  r2, r3
    beq  TonicHPGetter_End
    add  r0, #0x05
TonicHPGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool
