.thumb
.align 2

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

.global ArmsScrollMapUsability
.type ArmsScrollMapUsability, %function
ArmsScrollMapUsability:
    mov r0,r4
    bl CanUseArmsScroll
    ldr r3,=0x08028BFF
    bx r3
.align 2
.pool

.global ArmsScrollPrepUsability
.type ArmsScrollPrepUsability, %function
ArmsScrollPrepUsability:
    mov r0,r5
    bl CanUseArmsScroll
    ldr r3,=0x0802A0FB
    bx r3
.align 2
.pool

.global ArmsScrollIERBridge
.type ArmsScrollIERBridge, %function
ArmsScrollIERBridge:
    push {r4-r7,lr}
    mov r7,r6
    bl ExecArmsScroll
    mov r0,#0x5A
    ldr r3,=m4aSongNumStart
    mov lr,r3
    .short 0xF800
    ldr r0,=ArmsScrollConfig_ItemID
    ldrb r0,[r0]
    ldr r3,=GetItemIconId
    mov lr,r3
    .short 0xF800
    mov r4,r0
    ldr r0,=ArmsScrollConfig_PopupText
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

CanUseArmsScroll:
    mov r1,#0
    b ProcessRanks

AdvanceWeaponRanks:
    mov r1,#1
    b ProcessRanks

.global PrepArmsScrollInitDispatcher
.type PrepArmsScrollInitDispatcher, %function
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
    ldr r2,=ArmsScrollConfig_ItemID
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
    ldr r3,=ArmsScrollConfig_PopupText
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

.global PrepArmsScrollLoopDispatcher
.type PrepArmsScrollLoopDispatcher, %function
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

.global PrepArmsScrollEndDispatcher
.type PrepArmsScrollEndDispatcher, %function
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

ProcessRanks:
    push {r4-r7,lr}
    sub sp,#24
    str r1,[sp,#0]
    mov r4,r0
    mov r5,r4
    add r5,#0x28
    ldr r6,[r4,#4]
    add r6,#0x2C
    ldr r7,[r4,#0]
    add r7,#0x14
    bl GetRankCap
    str r0,[sp,#4]
    mov r0,#0
    str r0,[sp,#8]
    str r0,[sp,#12]
    mov r0,#0xFF
    str r0,[sp,#16]
    mov r0,#1
    str r0,[sp,#20]
    mov r3,#0
ScanRanks:
    ldrb r0,[r6,r3]
    ldrb r1,[r7,r3]
    orr r0,r1
    beq ScanNext
    ldrb r0,[r5,r3]
    cmp r0,#0xB5
    bhs ScanBest
    mov r1,#0
    str r1,[sp,#20]
    b ScanNext
ScanBest:
    ldr r1,[sp,#12]
    cmp r0,r1
    bls ScanNext
    str r0,[sp,#12]
    str r3,[sp,#16]
ScanNext:
    add r3,#1
    cmp r3,#8
    blo ScanRanks
    mov r3,#0
RankLoop:
    ldrb r0,[r6,r3]
    ldrb r1,[r7,r3]
    orr r0,r1
    beq RankNext
    ldrb r2,[r5,r3]
    ldr r1,[sp,#4]
    cmp r2,r1
    bhs RankNext
    cmp r2,#0xB5
    blo RankNormal
    cmp r1,#0xFB
    bne RankNext
    ldr r0,=ArmsScrollConfig_MultipleS
    ldrb r0,[r0]
    cmp r0,#0
    bne RankNormal
    ldr r0,[sp,#16]
    cmp r3,r0
    beq RankNormal
    ldr r0,[sp,#20]
    cmp r0,#0
    beq RankNext
    mov r0,#0xFA
    b RankCompare
RankNormal:
    mov r0,#0x1F
    cmp r2,r0
    blo RankCompare
    mov r0,#0x47
    cmp r2,r0
    blo RankCompare
    mov r0,#0x79
    cmp r2,r0
    blo RankCompare
    mov r0,#0xB5
    cmp r2,r0
    blo RankCompare
    mov r0,#0xFB
RankCompare:
    cmp r0,r2
    bls RankNext
    mov r1,#1
    str r1,[sp,#8]
    ldr r1,[sp,#0]
    cmp r1,#0
    beq RankNext
    strb r0,[r5,r3]
RankNext:
    add r3,#1
    cmp r3,#8
    blo RankLoop
    ldr r0,[sp,#8]
    add sp,#24
    pop {r4-r7}
    pop {r1}
    bx r1
GetRankCap:
    push {lr}
    bl IsArmsScrollTrainee
    cmp r0,#0
    beq CheckPromotion
    mov r0,#0x47
    b CapReturn
CheckPromotion:
    ldr r0,[r4,#4]
    ldr r0,[r0,#0x28]
    mov r1,#1
    lsl r1,r1,#8
    tst r0,r1
    beq UnpromotedCap
    mov r0,#0xFB
    b CapReturn
UnpromotedCap:
    mov r0,#0xB5
CapReturn:
    pop {r1}
    bx r1
.align 2
.pool

ClearArmsScrollPendingStatus:
    ldr r0,=0x0203A5DB
    mov r1,#0
    strb r1,[r0]
    bx lr
.align 2
.pool

IsArmsScrollTrainee:
    ldr r0,=ArmsScrollConfig_TraineeCap
    ldrb r1,[r0]
    cmp r1,#0
    beq ArmsScrollTrainee_No
    ldr r1,[r4,#4]
    ldrb r1,[r1,#4]
    ldr r0,=ArmsScrollTraineeClassList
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
.pool
