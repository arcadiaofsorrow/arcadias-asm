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
.equ GetItemType,0x08017549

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

    bl ClearArmsScrollPendingStatus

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
    bl AdvanceWeaponRank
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
    push {r4,lr}
    bl GetEligibleWeaponRankPtr
    cmp r0,#0
    beq CanUseArmsScroll_No
    mov r0,#1
    b CanUseArmsScroll_End
CanUseArmsScroll_No:
    mov r0,#0
CanUseArmsScroll_End:
    pop {r4}
    pop {r1}
    bx r1
.align 2
.pool

.org 0x1F0
ArmsScrollConfig_MultipleS_Usability:
    .byte 0x00
.align 2

.org 0x200
AdvanceWeaponRank:
    push {r4,lr}
    bl GetEligibleWeaponRankPtr
    cmp r0,#0
    beq AdvanceWeaponRank_End
    mov r4,r0
    ldrb r1,[r4]
    cmp r1,#0x1F
    blo AdvanceWeaponRank_ToD
    cmp r1,#0x47
    blo AdvanceWeaponRank_ToC
    cmp r1,#0x79
    blo AdvanceWeaponRank_ToB
    cmp r1,#0xB5
    blo AdvanceWeaponRank_ToA
    mov r1,#0xFB
    b AdvanceWeaponRank_Store
AdvanceWeaponRank_ToD:
    mov r1,#0x1F
    b AdvanceWeaponRank_Store
AdvanceWeaponRank_ToC:
    mov r1,#0x47
    b AdvanceWeaponRank_Store
AdvanceWeaponRank_ToB:
    mov r1,#0x79
    b AdvanceWeaponRank_Store
AdvanceWeaponRank_ToA:
    mov r1,#0xB5
AdvanceWeaponRank_Store:
    strb r1,[r4]
AdvanceWeaponRank_End:
    pop {r4}
    pop {r0}
    bx r0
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
    bl AdvanceWeaponRank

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

.org 0x400
ArmsScrollConfig_ItemID:
    .byte 0xDC
.align 2
ArmsScrollConfig_PopupText:
    .word 0x00001587

.org 0x420
GetEligibleWeaponRankPtr:
    push {r4-r7,lr}
    mov r4,r0
    mov r5,r4
    add r5,#0x1E
    mov r6,#5

GetEligibleWeaponRankPtr_ItemLoop:
    ldrh r0,[r5]
    cmp r0,#0
    beq GetEligibleWeaponRankPtr_NextItem

    ldr r3,=GetItemType
    mov lr,r3
    .short 0xF800
    cmp r0,#7
    bhi GetEligibleWeaponRankPtr_NextItem

    mov r2,r0

    ldr r1,[r4,#0x04]
    add r1,#0x2C
    ldrb r1,[r1,r2]
    ldr r3,[r4,#0x00]
    add r3,#0x14
    ldrb r3,[r3,r2]
    orr r1,r3
    cmp r1,#0
    beq GetEligibleWeaponRankPtr_NextItem

    mov r7,r4
    add r7,#0x28
    add r7,r2

    bl IsArmsScrollTrainee
    cmp r0,#0
    beq GetEligibleWeaponRankPtr_CheckPromotion
    ldrb r0,[r7]
    cmp r0,#0x47
    bhs GetEligibleWeaponRankPtr_Fail

GetEligibleWeaponRankPtr_CheckPromotion:
    ldrb r0,[r7]
    cmp r0,#0xB5
    blo GetEligibleWeaponRankPtr_CheckMultipleS
    ldr r0,[r4,#0x04]
    ldr r0,[r0,#0x28]
    mov r1,#1
    lsl r1,r1,#8
    tst r0,r1
    beq GetEligibleWeaponRankPtr_Fail

GetEligibleWeaponRankPtr_CheckMultipleS:
    adr r0,ArmsScrollConfig_MultipleS
    ldrb r0,[r0]
    cmp r0,#1
    beq GetEligibleWeaponRankPtr_CheckNormalS

    @ Look for an S rank in any OTHER weapon type.
    mov r1,r4
    add r1,#0x28
    mov r3,#0
GetEligibleWeaponRankPtr_OtherRankLoop:
    cmp r3,r2
    beq GetEligibleWeaponRankPtr_OtherRankNext
    ldrb r0,[r1,r3]
    cmp r0,#0xFB
    bhs GetEligibleWeaponRankPtr_OtherSFound
GetEligibleWeaponRankPtr_OtherRankNext:
    add r3,#1
    cmp r3,#8
    blo GetEligibleWeaponRankPtr_OtherRankLoop
    b GetEligibleWeaponRankPtr_CheckNormalS

GetEligibleWeaponRankPtr_OtherSFound:
    ldrb r0,[r7]
    cmp r0,#0xB5
    bhs GetEligibleWeaponRankPtr_Fail
    b GetEligibleWeaponRankPtr_Success

GetEligibleWeaponRankPtr_CheckNormalS:
    ldrb r0,[r7]
    cmp r0,#0xFB
    bhs GetEligibleWeaponRankPtr_Fail
    b GetEligibleWeaponRankPtr_Success

GetEligibleWeaponRankPtr_NextItem:
    add r5,#2
    sub r6,#1
    bne GetEligibleWeaponRankPtr_ItemLoop
    b GetEligibleWeaponRankPtr_Fail

GetEligibleWeaponRankPtr_Success:
    mov r0,r7
    b GetEligibleWeaponRankPtr_End
GetEligibleWeaponRankPtr_Fail:
    mov r0,#0
GetEligibleWeaponRankPtr_End:
    pop {r4-r7}
    pop {r1}
    bx r1
.align 2
.pool

.org 0x5F0
ArmsScrollConfig_MultipleS:
    .byte 0x00
.align 2

.org 0x600
ClearArmsScrollPendingStatus:
    ldr r0,=0x0203A5DB
    mov r1,#0
    strb r1,[r0]
    bx lr
.align 2
.pool

.org 0x610
IsArmsScrollTrainee:
    adr r0,ArmsScrollConfig_TraineeCap
    ldrb r1,[r0]
    cmp r1,#0
    beq ArmsScrollTrainee_No
    ldr r1,[r4,#4]
    ldrb r1,[r1,#4]
    adr r0,ArmsScrollTraineeList
ArmsScrollTrainee_Loop:
    ldrb r3,[r0]
    cmp r3,#0
    beq ArmsScrollTrainee_No
    cmp r3,r1
    beq ArmsScrollTrainee_Yes
    add r0,#1
    b ArmsScrollTrainee_Loop
ArmsScrollTrainee_Yes:
    mov r0,#1
    bx lr
ArmsScrollTrainee_No:
    mov r0,#0
    bx lr
.align 2
.org 0x650
ArmsScrollConfig_TraineeCap:
    .word 1
ArmsScrollTraineeList:
    //installer appends the zero-terminated list at +0x654.
