.thumb

.equ TonicState,                      0x0203FA00
.equ GetTonicMask,                    0x08FFFD01
.equ ApplyStatBoosterAndGetMessageId, 0x0802F809
.equ ValidateUnitItem,                0x08018995

PrepTonicHook:
    ldrh r5, [r2]
    push {r0-r2}
    mov  r0, r5
    ldr  r3, =GetTonicMask
    mov  lr, r3
    .short 0xF800
    mov  r6, r0
    pop  {r0-r2}
    cmp  r6, #0
    beq  PrepUseNormalStatBooster
    ldrb r2, [r0, #0x0B]
    ldr  r3, =TonicState
    add  r3, r2
    ldrb r2, [r3]
    orr  r2, r6
    strb r2, [r3]
    mov  r2, #0x80
    cmp  r6, r2
    bne  PrepTonic_Consume
    ldrb r2, [r0, #0x13]
    add  r2, #0x05
    strb r2, [r0, #0x13]
PrepTonic_Consume:
    ldr  r3, =ValidateUnitItem
    mov  lr, r3
    .short 0xF800
    mov  r0, #0x15
    mov  r6, r0
    b    PrepReturn
PrepUseNormalStatBooster:
    ldr  r3, =ApplyStatBoosterAndGetMessageId
    mov  lr, r3
    .short 0xF800
    mov  r6, r0
PrepReturn:
    ldr  r3, =0x0809CE69
    bx   r3
.align 2
.pool
