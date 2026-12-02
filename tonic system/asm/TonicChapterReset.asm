.thumb
.equ TonicState,       0x0203FA00
.equ GetUnitStruct,    0x08019431
.equ GetUnitMaxHP,     0x08019191
.equ InitChapterMap,   0x080194BD
.equ AddSnagsAndWalls, 0x0802E3A9
TonicChapterReset:
    push {r0, r4-r7}
    mov  r4, #0x01
    ldr  r5, =TonicState
ResetUnitLoop:
    ldrb r6, [r5, r4]
    mov  r7, #0x00
    strb r7, [r5, r4]
    mov  r7, #0x80
    tst  r6, r7
    beq  ResetNextUnit
    mov  r0, r4
    ldr  r3, =GetUnitStruct
    mov  lr, r3
    .short 0xF800
    cmp  r0, #0x00
    beq  ResetNextUnit
    mov  r6, r0
    ldr  r1, [r6, #0x00]
    cmp  r1, #0x00
    beq  ResetNextUnit
    mov  r0, r6
    ldr  r3, =GetUnitMaxHP
    mov  lr, r3
    .short 0xF800
    ldrb r1, [r6, #0x13]
    cmp  r1, r0
    bls  ResetNextUnit
    strb r0, [r6, #0x13]
ResetNextUnit:
    add  r4, #0x01
    cmp  r4, #0x40
    bne  ResetUnitLoop
    pop  {r0, r4-r7}
    ldr  r3, =InitChapterMap
    mov  lr, r3
    .short 0xF800
    ldr  r3, =AddSnagsAndWalls
    mov  lr, r3
    .short 0xF800
    ldr  r3, =0x08030E9D
    bx   r3
.align 2
.pool
