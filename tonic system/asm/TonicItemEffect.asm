.thumb

.equ TonicState,       0x0203FA00
.equ gActionData,      0x0203A958
.equ GetUnitStruct,    0x08019431
.equ ValidateUnitItem, 0x08018995
.equ TonicItemTable,   0x08BA9640

.org 0x00
TonicMapUsability:
    mov  r0, r4
    mov  r1, r5
    bl   CanUseTonic
    ldr  r3, =0x08028BFF
    bx   r3

.align 2
.pool

.org 0x40
TonicPrepUsability:
    mov  r0, r5
    mov  r1, r4
    bl   CanUseTonic
    ldr  r3, =0x0802A0FB
    bx   r3

.align 2
.pool

.org 0x80
TonicEffectEntry:
    ldr  r3, =0x08FFFD81
    bx   r3

.align 2
.pool

.org 0x100
ExecTonic:
    push {r4-r7, lr}
    ldr  r4, =gActionData
    ldrb r0, [r4, #0x0C]
    ldr  r3, =GetUnitStruct
    mov  lr, r3
    .short 0xF800
    mov  r5, r0
    ldrb r6, [r4, #0x12]
    mov  r1, r6
    lsl  r1, r1, #1
    mov  r0, r5
    add  r0, #0x1E
    add  r0, r1
    ldrh r0, [r0]
    bl   GetTonicMask
    mov  r7, r0
    cmp  r7, #0
    beq  ExecTonic_End
    ldrb r1, [r5, #0x0B]
    ldr  r2, =TonicState
    add  r2, r1
    ldrb r1, [r2]
    orr  r1, r7
    strb r1, [r2]
    mov  r0, #0x80
    cmp  r7, r0
    bne  ExecTonic_Consume
    ldrb r0, [r5, #0x13]
    add  r0, #5
    strb r0, [r5, #0x13]

ExecTonic_Consume:
    mov  r0, r5
    mov  r1, r6
    ldr  r3, =ValidateUnitItem
    mov  lr, r3
    .short 0xF800

ExecTonic_End:
    pop  {r4-r7}
    pop  {r0}
    bx   r0

.align 2
.pool

.org 0x180
CanUseTonic:
    push {r4-r5, lr}
    mov  r4, r0
    mov  r0, r1
    bl   GetTonicMask
    mov  r5, r0
    cmp  r5, #0
    beq  CanUseTonic_No
    ldrb r0, [r4, #0x0B]
    ldr  r2, =TonicState
    add  r2, r0
    ldrb r0, [r2]
    and  r0, r5
    cmp  r0, r5
    beq  CanUseTonic_No

CanUseTonic_Yes:
    mov  r0, #1
    b    CanUseTonic_End

CanUseTonic_No:
    mov  r0, #0

CanUseTonic_End:
    pop  {r4-r5}
    pop  {r1}
    bx   r1

.align 2
.pool

.org 0x200
GetTonicMask:
    push {r4-r5, lr}
    lsl  r0, r0, #24
    lsr  r0, r0, #24
    mov  r4, r0
    ldr  r5, =TonicItemTable

    ldrb r0, [r5, #0]
    cmp  r4, r0
    bne  Mask_Mag
    mov  r0, #0x01
    b    Mask_Return

Mask_Mag:
    ldrb r0, [r5, #1]
    cmp  r4, r0
    bne  Mask_Skl
    mov  r0, #0x02
    b    Mask_Return

Mask_Skl:
    ldrb r0, [r5, #2]
    cmp  r4, r0
    bne  Mask_Spd
    mov  r0, #0x04
    b    Mask_Return

Mask_Spd:
    ldrb r0, [r5, #3]
    cmp  r4, r0
    bne  Mask_Lck
    mov  r0, #0x08
    b    Mask_Return

Mask_Lck:
    ldrb r0, [r5, #4]
    cmp  r4, r0
    bne  Mask_Def
    mov  r0, #0x10
    b    Mask_Return

Mask_Def:
    ldrb r0, [r5, #5]
    cmp  r4, r0
    bne  Mask_Res
    mov  r0, #0x20
    b    Mask_Return

Mask_Res:
    ldrb r0, [r5, #6]
    cmp  r4, r0
    bne  Mask_Rainbow
    mov  r0, #0x40
    b    Mask_Return

Mask_Rainbow:
    ldrb r0, [r5, #7]
    cmp  r4, r0
    bne  Mask_HP
    mov  r0, #0x7F
    b    Mask_Return

Mask_HP:
    ldrb r0, [r5, #8]
    cmp  r4, r0
    bne  Mask_None
    mov  r0, #0x80
    b    Mask_Return

Mask_None:
    mov  r0, #0

Mask_Return:
    pop  {r4-r5}
    pop  {r1}
    bx   r1

.align 2
.pool
