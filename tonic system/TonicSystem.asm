.thumb
.align 2

.equ TonicState, 0x0203FA00
.equ gActionData, 0x0203A958
.equ GetUnitStruct, 0x08019431
.equ ValidateUnitItem, 0x08018995
.equ Proc_StartBlocking, 0x08002CE1
.equ GetUnitMaxHP, 0x08019191
.equ InitChapterMap, 0x080194BD
.equ AddSnagsAndWalls, 0x0802E3A9
.equ ApplyStatBoosterAndGetMessageId, 0x0802F809
.equ prCallSequence, 0x08B7E8A0
.equ Break6CLoop, 0x08002E95

.global TonicMapUsability
.type TonicMapUsability, %function
TonicMapUsability:
    lsl r0, r4, #0
    lsl r1, r5, #0
    bl .LCanUseTonic
    ldr  r3, =0x08028BFF
    bx   r3
.align 2
.pool

.global TonicPrepUsability
.type TonicPrepUsability, %function
TonicPrepUsability:
    lsl r0, r5, #0
    lsl r1, r4, #0
    bl .LCanUseTonic
    ldr  r3, =0x0802A0FB
    bx   r3
.align 2
.pool

.global TonicEffectEntry
.type TonicEffectEntry, %function
TonicEffectEntry:
    b .LTonicBarrierIERBridge
.align 2
.pool

.global ExecTonic
.type ExecTonic, %function
ExecTonic:
.LExecTonic:
    push {r4-r7, lr}
    ldr  r4, =gActionData
    ldrb r0, [r4, #0x0C]
    ldr  r3, =GetUnitStruct
    mov  lr, r3
    .short 0xF800
    lsl r5, r0, #0
    ldrb r6, [r4, #0x12]
    lsl r1, r6, #0
    lsl r1, r1, #1
    lsl r0, r5, #0
    add r0, #0x1E
    add r0, r1
    ldrh r0, [r0]
    bl .LGetTonicMask
    lsl r7, r0, #0
    cmp  r7, #0
    beq  ExecTonic_End
    ldrb r1, [r5, #0x0B]
    ldr  r2, =TonicState
    add r2, r1
    ldrb r1, [r2]
    orr r1, r7
    strb r1, [r2]
    mov r0, #0x80
    cmp  r7, r0
    bne  ExecTonic_Consume
    ldrb r0, [r5, #0x13]
    add r0, #5
    strb r0, [r5, #0x13]

ExecTonic_Consume:
    lsl r0, r5, #0
    lsl r1, r6, #0
    ldr  r3, =ValidateUnitItem
    mov  lr, r3
    .short 0xF800

ExecTonic_End:
    pop  {r4-r7}
    pop  {r0}
    bx   r0
.align 2
.pool

.global CanUseTonic
.type CanUseTonic, %function
CanUseTonic:
.LCanUseTonic:
    push {r4-r5, lr}
    lsl r4, r0, #0
    lsl r0, r1, #0
    bl .LGetTonicMask
    lsl r5, r0, #0
    cmp  r5, #0
    beq  CanUseTonic_No
    ldrb r0, [r4, #0x0B]
    ldr  r2, =TonicState
    add r2, r0
    ldrb r0, [r2]
    and r0, r5
    cmp  r0, r5
    beq  CanUseTonic_No

CanUseTonic_Yes:
    mov r0, #1
    b    CanUseTonic_End

CanUseTonic_No:
    mov r0, #0

CanUseTonic_End:
    pop  {r4-r5}
    pop  {r1}
    bx   r1
.align 2
.pool

.global GetTonicMask
.type GetTonicMask, %function
GetTonicMask:
.LGetTonicMask:
    push {r4-r5, lr}
    lsl r0, r0, #24
    lsr r0, r0, #24
    lsl r4, r0, #0
    adr r5, .LTonicItemTable

    ldrb r0, [r5, #0]
    cmp  r4, r0
    bne  Mask_Mag
    mov r0, #0x01
    b    Mask_Return

Mask_Mag:
    ldrb r0, [r5, #1]
    cmp  r4, r0
    bne  Mask_Skl
    mov r0, #0x02
    b    Mask_Return

Mask_Skl:
    ldrb r0, [r5, #2]
    cmp  r4, r0
    bne  Mask_Spd
    mov r0, #0x04
    b    Mask_Return

Mask_Spd:
    ldrb r0, [r5, #3]
    cmp  r4, r0
    bne  Mask_Lck
    mov r0, #0x08
    b    Mask_Return

Mask_Lck:
    ldrb r0, [r5, #4]
    cmp  r4, r0
    bne  Mask_Def
    mov r0, #0x10
    b    Mask_Return

Mask_Def:
    ldrb r0, [r5, #5]
    cmp  r4, r0
    bne  Mask_Res
    mov r0, #0x20
    b    Mask_Return

Mask_Res:
    ldrb r0, [r5, #6]
    cmp  r4, r0
    bne  Mask_Rainbow
    mov r0, #0x40
    b    Mask_Return

Mask_Rainbow:
    ldrb r0, [r5, #7]
    cmp  r4, r0
    bne  Mask_HP
    mov r0, #0x7F
    b    Mask_Return

Mask_HP:
    ldrb r0, [r5, #8]
    cmp  r4, r0
    bne  Mask_None
    mov r0, #0x80
    b    Mask_Return

Mask_None:
    mov r0, #0

Mask_Return:
    pop  {r4-r5}
    pop  {r1}
    bx   r1
.align 2
.pool

.global TonicStrGetter
.type TonicStrGetter, %function
TonicStrGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x01
    tst  r2, r3
    beq  TonicStrGetter_End
    add r0, #0x02
TonicStrGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicMagGetter
.type TonicMagGetter, %function
TonicMagGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x02
    tst  r2, r3
    beq  TonicMagGetter_End
    add r0, #0x02
TonicMagGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicSklGetter
.type TonicSklGetter, %function
TonicSklGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x04
    tst  r2, r3
    beq  TonicSklGetter_End
    add r0, #0x02
TonicSklGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicSpdGetter
.type TonicSpdGetter, %function
TonicSpdGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x08
    tst  r2, r3
    beq  TonicSpdGetter_End
    add r0, #0x02
TonicSpdGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicLckGetter
.type TonicLckGetter, %function
TonicLckGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x10
    tst  r2, r3
    beq  TonicLckGetter_End
    add r0, #0x02
TonicLckGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicDefGetter
.type TonicDefGetter, %function
TonicDefGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x20
    tst  r2, r3
    beq  TonicDefGetter_End
    add r0, #0x02
TonicDefGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicResGetter
.type TonicResGetter, %function
TonicResGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x40
    tst  r2, r3
    beq  TonicResGetter_End
    add r0, #0x02
TonicResGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicHPGetter
.type TonicHPGetter, %function
TonicHPGetter:
    push {r1,r4,lr}
    ldr  r4, =prCallSequence
    mov  lr, r4
    .short 0xF800
    pop  {r1,r4}
    ldrb r2, [r1, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    mov r3, #0x80
    tst  r2, r3
    beq  TonicHPGetter_End
    add r0, #0x05
TonicHPGetter_End:
    pop  {r2}
    bx   r2
.align 2
.pool

.global TonicChapterReset
.type TonicChapterReset, %function
TonicChapterReset:
    push {r0, r4-r7}
    mov r4, #0x01
    ldr  r5, =TonicState
ResetUnitLoop:
    ldrb r6, [r5, r4]
    mov r7, #0x00
    strb r7, [r5, r4]
    mov r7, #0x80
    tst  r6, r7
    beq  ResetNextUnit
    lsl r0, r4, #0
    ldr  r3, =GetUnitStruct
    mov  lr, r3
    .short 0xF800
    cmp  r0, #0x00
    beq  ResetNextUnit
    lsl r6, r0, #0
    ldr  r1, [r6, #0x00]
    cmp  r1, #0x00
    beq  ResetNextUnit
    lsl r0, r6, #0
    ldr  r3, =GetUnitMaxHP
    mov  lr, r3
    .short 0xF800
    ldrb r1, [r6, #0x13]
    cmp  r1, r0
    bls  ResetNextUnit
    strb r0, [r6, #0x13]
ResetNextUnit:
    add r4, #0x01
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

.global TonicBarrierIERBridge
.type TonicBarrierIERBridge, %function
TonicBarrierIERBridge:
.LTonicBarrierIERBridge:
    push {r4-r7, lr}
    lsl r7, r6, #0
    lsl r0, r7, #0
    bl .LExecTonic
    adr r0, .LProcScr_TonicBarrierController
    lsl r1, r7, #0
    ldr  r3, =Proc_StartBlocking
    mov  lr, r3
    .short 0xF800
    pop  {r4-r7}
    pop  {r0}
    ldr  r3, =0x0802FFA3
    bx   r3
.align 2
.pool

.global PrepTonicHook
.type PrepTonicHook, %function
PrepTonicHook:
    ldrh r5, [r2]
    push {r0-r2}
    lsl r0, r5, #0
    bl .LGetTonicMask
    lsl r6, r0, #0
    pop  {r0-r2}
    cmp  r6, #0
    beq  PrepUseNormalStatBooster
    ldrb r2, [r0, #0x0B]
    ldr  r3, =TonicState
    add r3, r2
    ldrb r2, [r3]
    orr r2, r6
    strb r2, [r3]
    mov r2, #0x80
    cmp  r6, r2
    bne  PrepTonic_Consume
    ldrb r2, [r0, #0x13]
    add r2, #0x05
    strb r2, [r0, #0x13]
PrepTonic_Consume:
    ldr  r3, =ValidateUnitItem
    mov  lr, r3
    .short 0xF800
    ldr  r0, =TonicPrepPopupTextID
    ldrh r0, [r0]
    lsl r6, r0, #0
    b    PrepReturn
PrepUseNormalStatBooster:
    ldr  r3, =ApplyStatBoosterAndGetMessageId
    mov  lr, r3
    .short 0xF800
    lsl r6, r0, #0
PrepReturn:
    ldr  r3, =0x0809CE69
    bx   r3
.align 2
.pool

.align 2
.global TonicBarrier_Init
.type TonicBarrier_Init, %function
TonicBarrier_Init:
.word 0x4B09B510, 0x7B180004, 0xF0004B08, 0x2800F82B, 0x4B07D005, 0xF826F000, 0xBC01BC10, 0x204700, 0xF0004B04, 0xE7F7F81F, 0x203A958, 0x8019431, 0x807E639, 0x8002E95
.align 2
.global TonicBarrier_Wait
.type TonicBarrier_Wait, %function
.thumb_func
TonicBarrier_Wait:
.word 0x4B07B510, 0x48070004, 0xF810F000, 0xD0022800, 0xBC01BC10, 0x204700, 0xF0004B03, 0xE7F7F807, 0x8002E9D, 0x89A3E44, 0x8002E95, 0x46C04718
.align 2

.global ProcScr_TonicBarrierController
ProcScr_TonicBarrierController:
.LProcScr_TonicBarrierController:
.short 0x000E, 0x0001
.word 0
.short 0x0002, 0x0000
.word 0
.short 0x0003, 0x0000
.word 0
.short 0x0000, 0x0000
.word 0
.align 2
.global TonicItemTable
TonicItemTable:
.LTonicItemTable:
.byte 0,0,0,0,0,0,0,0,0
.align 2

.align 2
.global TonicPrepPopupTextID
.type TonicPrepPopupTextID, %object
TonicPrepPopupTextID:
.hword 0x0015

.global TonicSaveGameState
.type TonicSaveGameState, %function
.thumb_func
TonicSaveGameState:
    b TonicSaveStateCommon

.global TonicSaveSuspendState
.type TonicSaveSuspendState, %function
.thumb_func
TonicSaveSuspendState:
    b TonicSaveStateCommon

.global TonicLoadGameState
.type TonicLoadGameState, %function
.thumb_func
TonicLoadGameState:
    b TonicLoadStateCommon

.global TonicLoadSuspendState
.type TonicLoadSuspendState, %function
.thumb_func
TonicLoadSuspendState:
    b TonicLoadStateCommon

.type TonicSaveStateCommon, %function
TonicSaveStateCommon:
    push {r4-r6, lr}
    lsl r4, r0, #0                  /* EMS chunk buffer */
    ldr  r5, =TonicState        /* runtime state */
    cmp r1, #0x48
    bne TonicSaveDone
    mov r6, #0
    mov r2, #0
    mov r3, #5
TonicSaveStateLoop:
    ldrb r0, [r5, r6]
    strb r0, [r4, r6]
    ror r2, r3
    add r2, r0
    add r6, #1
    cmp r6, #0x40
    blo TonicSaveStateLoop
    ldr r0, =0x544F4E31
    add r4, #0x40
    mov r6, #0
TonicSaveHeader:
    strb r0, [r4, r6]
    lsr r0, #8
    add r6, #1
    cmp r6, #4
    blo TonicSaveHeader
TonicSaveChecksum:
    strb r2, [r4, r6]
    lsr r2, #8
    add r6, #1
    cmp r6, #8
    blo TonicSaveChecksum
TonicSaveDone:
    pop {r4-r6}
    pop {r0}
    bx r0
.align 2
.pool

.type TonicLoadStateCommon, %function
TonicLoadStateCommon:
    push {r4-r6, lr}
    lsl r4, r0, #0
    ldr r5, =TonicState
    cmp r1, #0x48
    bne TonicLoadClear
    ldr r1, =0x544F4E31
    mov r6, #0x40
TonicCheckHeader:
    ldrb r0, [r4, r6]
    lsl r3, r1, #24
    lsr r3, #24
    cmp r0, r3
    bne TonicLoadClear
    lsr r1, #8
    add r6, #1
    cmp r6, #0x44
    blo TonicCheckHeader
    mov r6, #0
    mov r2, #0
    mov r3, #5
TonicLoadStateLoop:
    ldrb r0, [r4, r6]
    strb r0, [r5, r6]
    ror r2, r3
    add r2, r0
    add r6, #1
    cmp r6, #0x40
    blo TonicLoadStateLoop
    mov r6, #0x44
TonicCheckChecksum:
    ldrb r0, [r4, r6]
    lsl r3, r2, #24
    lsr r3, #24
    cmp r0, r3
    bne TonicLoadClear
    lsr r2, #8
    add r6, #1
    cmp r6, #0x48
    blo TonicCheckChecksum
    b TonicLoadDone
TonicLoadClear:
    mov r6, #0
    mov r0, #0
TonicLoadClearLoop:
    strb r0, [r5, r6]
    add r6, #1
    cmp r6, #0x40
    blo TonicLoadClearLoop
TonicLoadDone:
    pop {r4-r6}
    pop {r0}
    bx r0
.align 2
.pool
