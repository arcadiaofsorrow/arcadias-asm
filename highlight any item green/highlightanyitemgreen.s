.thumb
.text

.align 2
.global GreenInventoryItems
.thumb_func

GreenInventoryItems:
    push {r3}
    ldr r2, [r7, #0xC]
    ldrb r0, [r2, #0xB]
    mov r1, #0xC0
    and r0, r1
    cmp r0, #0x80
    bne OriginalCheck
    ldr r0, [r2]
    cmp r0, #0
    beq OriginalCheck
    ldrb r0, [r0, #4]
    ldr r1, ChapterIndex
    ldrb r1, [r1]
    lsl r0, r0, #8
    orr r1, r0
    lsl r0, r5, #24
    lsr r0, r0, #24
    lsl r0, r0, #16
    orr r1, r0
    // table format:chapter, character, item, reserved
    adr r3, GreenInventoryConfig
    add r3, #12

Search:
    ldr r0, [r3]
    add r3, #4
    cmp r0, #0
    beq OriginalCheck
    cmp r0, r1
    bne Search
    adr r3, GreenInventoryConfig
    ldr r0, [r3, #0]
    b Return

OriginalCheck:
    ldr r0, [r2, #0xC]
    mov r1, #0x80
    lsl r1, r1, #5
    and r0, r1
    beq Normal
    adr r3, GreenInventoryConfig
    ldr r0, [r3, #4]
    b Return

Normal:
    adr r3, GreenInventoryConfig
    ldr r0, [r3, #8]

Return:
    pop {r3}
    bx r0

.align 2
.pool

ChapterIndex: .word 0x0202BCFE
GreenInventoryConfig:
// installer changes 3 pointers and table so keep it at end of file

