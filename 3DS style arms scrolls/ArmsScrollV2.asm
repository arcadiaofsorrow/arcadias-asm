.thumb
.equ gActionData,0x0203A958
.equ GetUnitStruct,0x08019431
.equ ValidateUnitItem,0x08018995
.equ NewBlocking6C,0x08002CE1
.equ Break6CLoop,0x08002E95
.equ Proc_ApplyItemAction,0x0859BE10
.equ GetItemIconId,0x08017701
.equ GetStringFromIndex,0x0800A241
.equ StartMapItemPopup,0x0801F9FD
.equ m4aSongNumStart,0x080D01FD
.equ TileMap_FillRect,0x080D74A9
.equ BG_EnableSyncByMask,0x08001FAD

.org 0x000
ArmsScrollMapUsability:
    mov r0,r4
    bl CanUseArmsScroll
    ldr r3,=0x08028BFF
    bx r3
.align 2
.pool

.org 0x040
ArmsScrollPrepUsability:
    mov r0,r5
    bl CanUseArmsScroll
    ldr r3,=0x0802A0FB
    bx r3
.align 2
.pool

.org 0x080
ArmsScrollIERBridge:
    push {r4-r7,lr}
    mov r7,r6
    bl ExecArmsScroll

    mov r0,#0x5A
    ldr r3,=m4aSongNumStart
    mov lr,r3
    .short 0xF800

    adr r0,ArmsScrollConfig_ItemID
    ldrb r0,[r0]
    ldr r3,=GetItemIconId
    mov lr,r3
    .short 0xF800
    mov r4,r0

    adr r0,ArmsScrollConfig_PopupText
    ldr r0,[r0]
    ldr r3,=GetStringFromIndex
    mov lr,r3
    .short 0xF800
    mov r2,r0

    mov r0,r7
    mov r1,r4
    ldr r3,=StartMapItemPopup
    mov lr,r3
    .short 0xF800

    ldr r0,=Proc_ApplyItemAction
    mov r1,r7
    ldr r3,=NewBlocking6C
    mov lr,r3
    .short 0xF800

    pop {r4-r7}
    pop {r0}
    ldr r3,=0x0802FFA3
    bx r3
.align 2
.pool

.org 0x100
ExecArmsScroll:
    push {r4-r7,lr}
    ldr r4,=gActionData
    ldrb r0,[r4,#0x0C]
    ldr r3,=GetUnitStruct
    mov lr,r3
    .short 0xF800
    mov r5,r0
    ldrb r6,[r4,#0x12]
    mov r0,r5
    bl AdvanceWeaponRanks
    mov r0,r5
    mov r1,r6
    ldr r3,=ValidateUnitItem
    mov lr,r3
    .short 0xF800
    pop {r4-r7}
    pop {r0}
    bx r0
.align 2
.pool

.org 0x180
CanUseArmsScroll:
    push {r4-r7,lr}
    mov r4,r0
    ldr r6,[r4,#0x04]
    add r6,#0x2C
    ldr r7,[r4,#0x00]
    add r7,#0x14

    // vanilla mode, 0xFA is max non-S rank.
    // multi-S mode, 0xFB is the maximum rank.
    adr r0,ArmsScrollConfig_MultipleS_Usability
    ldrb r0,[r0]
    cmp r0,#0
    beq CanUseArmsScroll_VanillaMode
    mov r3,#0xFB
    b CanUseArmsScroll_Start
CanUseArmsScroll_VanillaMode:
    mov r3,#0xFA

CanUseArmsScroll_Start:
    mov r5,#0
CanUseArmsScroll_Loop:
    ldrb r0,[r6,r5]
    ldrb r1,[r7,r5]
    orr r0,r1
    cmp r0,#0
    beq CanUseArmsScroll_Next

    mov r0,r4
    add r0,#0x28
    add r0,r5
    ldrb r0,[r0]
    cmp r0,r3
    blo CanUseArmsScroll_Yes

CanUseArmsScroll_Next:
    add r5,#1
    cmp r5,#8
    blo CanUseArmsScroll_Loop
    mov r0,#0
    b CanUseArmsScroll_End

CanUseArmsScroll_Yes:
    mov r0,#1

CanUseArmsScroll_End:
    pop {r4-r7}
    pop {r1}
    bx r1
.align 2
.pool

.org 0x1F0
ArmsScrollConfig_MultipleS_Usability:
    .byte 0x00
.align 2

.org 0x200
AdvanceWeaponRanks:
    b AdvanceWeaponRanks_Core
.align 2
.pool

.org 0x280
PrepArmsScrollInitDispatcher:
    push {r4-r7,lr}
    mov r7,r0
    ldr r4,[r7,#0x14]
    ldr r5,[r4,#0x2C]
    ldr r6,[r4,#0x30]
    mov r0,r6
    lsl r0,r0,#1
    mov r1,r5
    add r1,#0x1E
    add r1,r1,r0
    ldrh r0,[r1]
    mov r1,r0
    lsl r1,r1,#24
    lsr r1,r1,#24

    adr r2,ArmsScrollConfig_ItemID
    ldrb r2,[r2]
    cmp r1,r2
    bne PrepArmsScrollInit_Vanilla

    sub sp,#4
    str r0,[sp,#0]

    mov r0,r5
    bl AdvanceWeaponRanks

    mov r0,r5
    mov r1,r6
    ldr r3,=ValidateUnitItem
    mov lr,r3
    .short 0xF800

    mov r0,r7
    mov r1,#0x0E
    mov r2,#0x0E
    adr r3,ArmsScrollConfig_PopupText
    ldr r3,[r3]
    ldr r4,=0x0809CD15
    mov lr,r4
    .short 0xF800

    mov r0,#0x78
    str r0,[r7,#0x2C]

    ldr r0,=0x41524D53
    str r0,[r7,#0x50]

    mov r0,#0x5A
    ldr r3,=0x080D01FD
    mov lr,r3
    .short 0xF800

    add sp,#4
    pop {r4-r7}
    pop {r0}
    bx r0
PrepArmsScrollInit_Vanilla:
    mov r0,r7
    pop {r4-r7}
    pop {r1}
    ldr r3,=0x0809CDD5
    bx r3
.align 2
.pool

.org 0x320
PrepArmsScrollLoopDispatcher:
    ldr r1,[r0,#0x2C]
    mov r2,#0
    sub r2,#1
    cmp r1,r2
    bne PrepArmsScrollLoop_Vanilla
    ldr r3,=Break6CLoop
    bx r3
PrepArmsScrollLoop_Vanilla:
    ldr r3,=0x0809CF49
    bx r3
.align 2
.pool

.org 0x380
PrepArmsScrollEndDispatcher:
    ldr r1,[r0,#0x50]
    ldr r2,=0x41524D53
    cmp r1,r2
    bne PrepArmsScrollEnd_Vanilla

    push {r4,lr}
    mov r4,r0

    ldr r3,=0x0809CF8D
    mov lr,r3
    .short 0xF800

    ldr r0,=0x02024044
    mov r1,#0x1C
    mov r2,#1
    mov r3,#0
    ldr r4,=TileMap_FillRect
    mov lr,r4
    .short 0xF800

    mov r0,#4
    ldr r3,=BG_EnableSyncByMask
    mov lr,r3
    .short 0xF800

    pop {r4}
    pop {r0}
    bx r0

PrepArmsScrollEnd_Vanilla:
    ldr r3,=0x0809CF8D
    bx r3

.align 2
.pool

// Installer-configured values.
.org 0x400
ArmsScrollConfig_ItemID:
    .byte 0xDC
.align 2
ArmsScrollConfig_PopupText:
    .word 0x00001587
// rank not progressed when either its class rank or character
// rank is nonzero including E rank with 0 wexp

.org 0x420
AdvanceWeaponRanks_Core:
    push {r4-r7,lr}
    sub sp,#16

    mov r4,r0
    mov r5,r4
    add r5,#0x28
    ldr r6,[r4,#0x04]
    add r6,#0x2C
    ldr r7,[r4,#0x00]
    add r7,#0x14

    mov r0,#0
    str r0,[sp,#0]
    mov r0,#0xFF
    str r0,[sp,#4]
    mov r0,#0
    str r0,[sp,#8]
    mov r0,#1
    str r0,[sp,#12]

    // first pass, locate accessible weapon types, determine whether
    // all are A rank and if so determine which one has highest WEXP
AdvanceWeaponRanks_FindLoop:
    ldr r0,[sp,#0]
    ldrb r1,[r6,r0]
    ldrb r2,[r7,r0]
    orr r1,r2
    cmp r1,#0
    beq AdvanceWeaponRanks_FindNext

    ldr r0,[sp,#0]
    ldrb r1,[r5,r0]
    cmp r1,#0xB5
    bhs AdvanceWeaponRanks_CheckBest

    mov r2,#0
    str r2,[sp,#12]
    b AdvanceWeaponRanks_FindNext

AdvanceWeaponRanks_CheckBest:
    // if exisiting s rank is already capped, don't progress it and instead
    // progress highest sub-S rank
    cmp r1,#0xFB
    bhs AdvanceWeaponRanks_FindNext
    ldr r2,[sp,#8]
    cmp r1,r2
    bls AdvanceWeaponRanks_FindNext
    str r1,[sp,#8]
    ldr r2,[sp,#0]
    str r2,[sp,#4]

AdvanceWeaponRanks_FindNext:
    ldr r0,[sp,#0]
    add r0,#1
    str r0,[sp,#0]
    cmp r0,#8
    blo AdvanceWeaponRanks_FindLoop

    // if multi S patch is defined, advance every accessible weapon
    // type independently.
    adr r0,ArmsScrollConfig_MultipleS
    ldrb r0,[r0]
    cmp r0,#0
    bne AdvanceWeaponRanks_NormalAll

    // Vanilla mode: promote the highest accessible A+ weapon that
    // is still below S. Existing S ranks are excluded from selection.
    // If no sub-S A+ weapon exists, advance accessible lower ranks.

    // if vanilla is defined, promote the highest A rank while excluding
    // S ranks. if sub-S A rank exists, advance lower ranks normally
    ldr r0,[sp,#4]
    cmp r0,#0xFF
    beq AdvanceWeaponRanks_NormalAll

    mov r0,#0
    str r0,[sp,#0]

AdvanceWeaponRanks_VanillaLoop:
    ldr r0,[sp,#0]
    ldrb r1,[r6,r0]
    ldrb r2,[r7,r0]
    orr r1,r2
    cmp r1,#0
    beq AdvanceWeaponRanks_VanillaNext

    ldr r0,[sp,#0]
    ldr r1,[sp,#4]
    cmp r0,r1
    beq AdvanceWeaponRanks_SetS

    ldr r0,[sp,#0]
    ldrb r1,[r5,r0]
    ldr r2,[sp,#12]
    cmp r2,#0
    beq AdvanceWeaponRanks_MixedRanks

    // if all weapon types are A, set every non selected eligble type
    // to A + 1 wexp below S (0xFA)
    ldr r0,[sp,#0]
    mov r1,#0xFA
    strb r1,[r5,r0]
    b AdvanceWeaponRanks_VanillaNext

AdvanceWeaponRanks_MixedRanks:
    // perserves A ranks while promoting lower ranks
    cmp r1,#0xB5
    bhs AdvanceWeaponRanks_VanillaNext
    bl AdvanceWeaponRanks_AdvanceValue
    ldr r0,[sp,#0]
    strb r1,[r5,r0]
    b AdvanceWeaponRanks_VanillaNext

AdvanceWeaponRanks_SetS:
    ldr r0,[sp,#0]
    mov r1,#0xFB
    strb r1,[r5,r0]

AdvanceWeaponRanks_VanillaNext:
    ldr r0,[sp,#0]
    add r0,#1
    str r0,[sp,#0]
    cmp r0,#8
    blo AdvanceWeaponRanks_VanillaLoop
    b AdvanceWeaponRanks_End

    // normal progression
AdvanceWeaponRanks_NormalAll:
    mov r0,#0
    str r0,[sp,#0]

AdvanceWeaponRanks_NormalLoop:
    ldr r0,[sp,#0]
    ldrb r1,[r6,r0]
    ldrb r2,[r7,r0]
    orr r1,r2
    cmp r1,#0
    beq AdvanceWeaponRanks_NormalNext

    ldr r0,[sp,#0]
    ldrb r1,[r5,r0]
    bl AdvanceWeaponRanks_AdvanceValue
    strb r1,[r5,r0]

AdvanceWeaponRanks_NormalNext:
    ldr r0,[sp,#0]
    add r0,#1
    str r0,[sp,#0]
    cmp r0,#8
    blo AdvanceWeaponRanks_NormalLoop

AdvanceWeaponRanks_End:
    add sp,#16
    pop {r4-r7}
    pop {r0}
    bx r0

AdvanceWeaponRanks_AdvanceValue:
    cmp r1,#0x1F
    blo AdvanceWeaponRanks_ToD
    cmp r1,#0x47
    blo AdvanceWeaponRanks_ToC
    cmp r1,#0x79
    blo AdvanceWeaponRanks_ToB
    cmp r1,#0xB5
    blo AdvanceWeaponRanks_ToA
    mov r1,#0xFB
    bx lr
AdvanceWeaponRanks_ToD:
    mov r1,#0x1F
    bx lr
AdvanceWeaponRanks_ToC:
    mov r1,#0x47
    bx lr
AdvanceWeaponRanks_ToB:
    mov r1,#0x79
    bx lr
AdvanceWeaponRanks_ToA:
    mov r1,#0xB5
    bx lr
.align 2
.pool


// left over from my original implementation that was configured exclusively for my rom
.org 0x5F0
ArmsScrollConfig_MultipleS:
    .byte 0x00
.align 2
