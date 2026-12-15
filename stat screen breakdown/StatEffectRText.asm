.thumb
.align 2

.macro call_abs addr
    ldr r3, =\addr
    bl StatEffect_Helper_CallR3
.endm

.global StatEffect_SizeHook
.type StatEffect_SizeHook, %function
StatEffect_SizeHook:

    ldrh r0,[r6]
    push {r0}
    ldr r1, =StatEffect_NodeTable
    mov r2,#0
1:
    ldr r3,[r1]
    cmp r3,r5
    beq 2f
    add r1,#4
    add r2,#1
    cmp r2,#9
    blo 1b
    b SizeNormal
2:
    lsl r0,r2,#0
    push {r0}
    bl StatEffect_Helper_BuildBreakdown
    pop {r2}
    cmp r0,#0
    beq SizeNormal
    ldr r1,=0xFFF0
    add r1,r1,r2
    strh r1,[r6]
    add sp,#4
    mov r1,sp
    add r2,sp,#4
    bl StatEffect_Helper_MeasureRaw
    ldr r3,=0x08088F33
    bx r3
SizeNormal:
    pop {r0}
    call_abs 0x0800A241
SizeReturn:
    add r2,sp,#4
    ldr r3,=0x08088F2D
    bx r3
.align 2
.ltorg

.global StatEffect_DrawHook
.type StatEffect_DrawHook, %function
StatEffect_DrawHook:

    ldr r0,[r1,#0x5C]
    ldr r1,=0xFFF0
    sub r2,r0,r1
    cmp r2,#9
    bhs DrawNormal
    push {r2}
    lsl r0,r2,#0
    bl StatEffect_Helper_BuildBreakdown
    pop {r2}
    cmp r0,#0
    bne DrawReturn

    ldr r1,=StatEffect_NodeTable
    lsl r2,r2,#2
    ldr r0,[r1,r2]
    ldrh r0,[r0,#0x12]
DrawNormal:
    call_abs 0x0800A241
    call_abs 0x0800A2A5
DrawReturn:
    str r0,[r4,#0x2C]
    ldr r3,=0x0808A08D
    bx r3
.align 2
.ltorg

.global StatEffect_Helper_MeasureRaw
.type StatEffect_Helper_MeasureRaw, %function
StatEffect_Helper_MeasureRaw:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r6,r2,#0
    mov r0,#0
    str r0,[r5]
    str r0,[r6]
MeasureLoop:
    ldrb r0,[r4]
    cmp r0,#1
    bls MeasureDone
    lsl r0,r4,#0
    call_abs 0x08003EDD
    ldr r1,[r5]
    cmp r0,r1
    bls MeasureHeight
    str r0,[r5]
MeasureHeight:
    ldr r0,[r6]
    add r0,#16
    str r0,[r6]
    lsl r0,r4,#0
    call_abs 0x08003FF5
    lsl r4,r0,#0
    ldrb r0,[r4]
    cmp r0,#0
    beq MeasureDone
    add r4,#1
    b MeasureLoop
MeasureDone:
    pop {r4-r6,pc}
.align 2
.ltorg

.global StatEffect_Helper_BuildBreakdown
.type StatEffect_Helper_BuildBreakdown, %function
StatEffect_Helper_BuildBreakdown:
    push {r4-r7,lr}
    sub sp,#68
    lsl r4,r0,#0
    str r4,[sp,#60]
    mov r0,#0
    str r0,[sp,#56]
    ldr r0,=0x02003BFC
    ldr r7,[r0,#12]
    cmp r7,#0
    bne 99f
    b NoEffects
99:
    ldr r0,[r7]
    cmp r0,#0
    bne 99f
    b NoEffects
99:
    ldrb r0,[r7,#11]
    cmp r0,#0
    bne 99f
    b NoEffects
99:

    cmp r4,#8
    bne 99f
    b NoDebuffData
99:
    lsl r0,r7,#0
    ldr r3,=StatEffect_GetDebuffs
    ldr r3,[r3]
    cmp r3,#0
    beq NoDebuffData
    bl StatEffect_Helper_CallR3
    cmp r0,#0
    bne 99f
    b NoDebuffData
99:
    lsl r5,r0,#0
    ldr r1,=StatOffsets
    ldrb r2,[r1,r4]
    mov r0,#0
    cmp r2,#0xFF
    beq 3f
    lsr r1,r2,#3
    ldrb r0,[r5,r1]
    mov r1,#4
    and r2,r1
    lsr r0,r0,r2
    mov r1,#15
    and r0,r1
3:
    str r0,[sp,#0]
    cmp r0,#0
    beq 45f
    lsl r2,r0,#0
    ldr r0,=SourceStatOrder
    ldrb r1,[r0,r4]
    lsl r0,r5,#0
    ldr r3,=StatEffect_SourceGetter
    ldr r3,[r3]
    cmp r3,#0
    beq 45f
    bl StatEffect_Helper_CallR3
    str r0,[sp,#56]
45:

    mov r0,#0
    cmp r4,#0
    beq 4f
    cmp r4,#2
    bne 5f
4:
    ldrb r0,[r5,#4]
    mov r1,#31
    and r0,r1
5:
    str r0,[sp,#4]

    mov r0,#0
    cmp r4,#0
    bne 6f
    mov r0,#64
    b 7f
6:
    cmp r4,#1
    bne 8f
    mov r0,#32
7:
    ldrb r1,[r5,#4]
    and r0,r1
8:
    str r0,[sp,#8]

    ldr r1,=RallyFlags
    lsl r2,r4,#1
    ldrb r0,[r1,r2]

    ldr r2,=RallyFlags
    lsl r3,r4,#1
    add r3,#1
    ldrb r1,[r2,r3]
    ldrb r0,[r5,r0]
    tst r0,r1
    beq 9f
    ldr r0,=StatEffect_RallyAmounts
    ldrb r0,[r0,r4]
    b 10f
9:
    mov r0,#0
10:
    str r0,[sp,#12]

    mov r0,#0
    cmp r4,#7
    beq 11f
    ldrb r1,[r5,#3]
    mov r2,#128
    tst r1,r2
    beq 11f
    ldr r1,=StatEffect_SpectrumAmount
    ldrb r0,[r1]
11:
    str r0,[sp,#16]
CollectEquipment:
    lsl r0,r7,#0
    lsl r1,r4,#0
    add r2,sp,#20
    bl StatEffect_Helper_CollectItems
    str r0,[sp,#44]
    b AddOtherSources
NoDebuffData:
    mov r0,#0
    str r0,[sp,#0]
    str r0,[sp,#4]
    str r0,[sp,#8]
    str r0,[sp,#12]
    str r0,[sp,#16]
    str r0,[sp,#44]
    cmp r4,#8
    bne CollectEquipment
AddOtherSources:
    lsl r0,r7,#0
    lsl r1,r4,#0
    bl StatEffect_Helper_GetTonicBonus
    str r0,[sp,#48]
    lsl r0,r7,#0
    lsl r1,r4,#0
    bl StatEffect_Helper_GetTerrainBonus
    str r0,[sp,#52]
    mov r0,#0
    cmp r4,#3
    bne WeightReady
    lsl r0,r7,#0
    bl StatEffect_Helper_GetWeightPenalty
WeightReady:
    str r0,[sp,#64]
    ldr r1,[sp,#52]
    orr r0,r1
    ldr r1,[sp,#48]
    orr r0,r1
    ldr r1,[sp,#44]
    orr r0,r1
    ldr r1,[sp,#16]
    orr r0,r1
    ldr r1,[sp,#0]
    orr r0,r1
    ldr r1,[sp,#4]
    orr r0,r1
    ldr r1,[sp,#8]
    orr r0,r1
    ldr r1,[sp,#12]
    orr r0,r1
    cmp r0,#0
    bne 99f
    b NoEffects
99:

    ldr r6,=0x0202B156
    lsl r0,r6,#0
    ldr r1,=LabelBase
    bl StatEffect_Helper_Append
    lsl r6,r0,#0
    ldr r0,=UnitOffsets
    ldrb r1,[r0,r4]
    cmp r4,#8
    bne 98f
    ldrb r1,[r7,r1]
    b 12f
98:
    ldsb r1,[r7,r1]
    cmp r4,#7
    bne 12f
    ldr r0,[r7,#4]
    mov r2,#0x12
    ldsb r2,[r0,r2]
    add r1,r1,r2
12:
    lsl r0,r6,#0
    bl StatEffect_Helper_AppendNumber
    lsl r6,r0,#0
    lsl r0,r6,#0
    mov r1,sp
    mov r2,#0
    bl StatEffect_Helper_BuildEffectRow
    mov r1,sp
    mov r2,#1
    bl StatEffect_Helper_BuildEffectRow
    mov r1,#0
    strb r1,[r0]
    ldr r0,=0x0202B156
    b Done
NoEffects:
    mov r0,#0
Done:
    add sp,#68
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_BuildEffectRow
.type StatEffect_Helper_BuildEffectRow, %function
StatEffect_Helper_BuildEffectRow:
    push {r4-r7,lr}
    sub sp,#24
    mov r4,sp
    lsl r5,r1,#0
    lsl r6,r2,#0
    str r0,[r4,#0]
    ldr r0,[r5,#60]
    str r0,[r4,#16]
    mov r0,#0
    str r0,[r4,#20]
RowRestart:
    ldr r0,[r4,#0]
    add r0,#1
    str r0,[r4,#4]
    str r0,[r4,#8]
    mov r0,#0
    str r0,[r4,#12]
    cmp r6,#0
    bne NegativeEffects

    ldr r2,[r5,#48]
    cmp r2,#0
    beq PositiveTerrain
    lsl r0,r4,#0
    ldr r1,=LabelTonic
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry
PositiveTerrain:
    ldr r2,[r5,#52]
    cmp r2,#0
    ble PositiveRally
    lsl r0,r4,#0
    ldr r1,=LabelTerrain
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry
PositiveRally:
    ldr r2,[r5,#12]
    cmp r2,#0
    beq PositiveSpectrum
    lsl r0,r4,#0
    ldr r1,=LabelRally
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry
PositiveSpectrum:
    ldr r2,[r5,#16]
    cmp r2,#0
    beq RowItems
    lsl r0,r4,#0
    ldr r1,=LabelSpectrum
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry
    b RowItems

NegativeEffects:
    ldr r1,[r5,#0]
    cmp r1,#0
    beq NegativeSelf
    lsl r0,r4,#0
    ldr r2,[r5,#56]
    mov r3,#2
    bl StatEffect_Helper_TryRowEntry
    ldr r2,[r5,#56]
    mov r0,#15
    and r0,r2
    beq NegativeSelf
    lsl r1,r2,#24
    lsr r1,r1,#28
    cmp r1,r0
    bne NegativeSelf
    lsl r0,r4,#0
    mov r3,#3
    bl StatEffect_Helper_TryRowEntry
NegativeSelf:
    ldr r2,[r5,#4]
    cmp r2,#0
    beq NegativeHalf
    neg r2,r2
    lsl r0,r4,#0
    ldr r1,=LabelSelf
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry
NegativeHalf:
    ldr r0,[r5,#8]
    cmp r0,#0
    beq NegativeWeight
    lsl r0,r4,#0
    ldr r1,=LabelHalf
    mov r3,#4
    bl StatEffect_Helper_TryRowEntry
NegativeWeight:
    ldr r2,[r5,#64]
    cmp r2,#0
    beq NegativeTerrain
    lsl r0,r4,#0
    ldr r1,=LabelWeight
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry
NegativeTerrain:
    ldr r2,[r5,#52]
    cmp r2,#0
    bge RowItems
    lsl r0,r4,#0
    ldr r1,=LabelTerrain
    mov r3,#0
    bl StatEffect_Helper_TryRowEntry

RowItems:
    mov r7,#0
RowItemLoop:
    ldr r0,[r5,#44]
    cmp r7,r0
    bhs RowFinish
    lsl r0,r7,#2
    add r0,#20
    ldr r1,[r5,r0]
    asr r0,r1,#31
    cmp r6,#0
    beq PositiveItem
    cmp r0,#0
    beq RowItemNext
    b AppendRowItem
PositiveItem:
    cmp r0,#0
    bne RowItemNext
AppendRowItem:
    lsl r0,r4,#0
    mov r3,#1
    bl StatEffect_Helper_TryRowEntry
RowItemNext:
    add r7,#1
    b RowItemLoop
RowFinish:
    ldr r0,[r4,#12]
    cmp r0,#0
    beq RowReady
    ldr r0,[r4,#20]
    cmp r0,#0
    bne RowReady
    mov r0,#1
    str r0,[r4,#20]
    b RowRestart
RowReady:
    lsl r0,r4,#0
    bl StatEffect_Helper_FinishEffectRow
    add sp,#24
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_TryRowEntry
.type StatEffect_Helper_TryRowEntry, %function
StatEffect_Helper_TryRowEntry:
    push {r4-r7,lr}
    lsl r4,r0,#0
    ldr r5,[r4,#4]
    ldr r0,[r4,#0]
    add r0,#1
    lsl r7,r3,#0
    cmp r5,r0
    beq RowEntryNoSpace
    mov r3,#32
    strb r3,[r5]
    add r0,r5,#1
    b RowEntryCall
RowEntryNoSpace:
    lsl r0,r5,#0
RowEntryCall:
    cmp r7,#0
    bne RowEntryItem
    bl StatEffect_Helper_AppendSignedSource
    b RowEntryCheck
RowEntryItem:
    cmp r7,#1
    bne RowEntryPrimary
    bl StatEffect_Helper_AppendItem
    b RowEntryCheck
RowEntryPrimary:
    ldr r3,[r4,#16]
    cmp r7,#2
    bne RowEntrySecondary
    bl StatEffect_Helper_AppendPrimaryPenalty
    b RowEntryCheck
RowEntrySecondary:
    cmp r7,#3
    bne RowEntryLiteral
    bl StatEffect_Helper_AppendSecondaryPenalty
    b RowEntryCheck
RowEntryLiteral:
    bl StatEffect_Helper_Append
RowEntryCheck:
    ldr r1,[r4,#20]
    cmp r1,#0
    beq RowEntryMeasure
    lsl r1,r0,#0
    lsl r0,r5,#0
    bl StatEffect_Helper_CompactEntry
RowEntryMeasure:
    lsl r6,r0,#0
    ldr r0,[r4,#0]
    add r0,#1
    lsl r1,r6,#0
    bl StatEffect_Helper_RowFits
    cmp r0,#0
    beq RowEntryOverflow
    str r5,[r4,#8]
    str r6,[r4,#4]
    pop {r4-r7,pc}
RowEntryOverflow:
    mov r0,#1
    str r0,[r4,#12]
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_CompactEntry
.type StatEffect_Helper_CompactEntry, %function
StatEffect_Helper_CompactEntry:
    push {r4-r5,lr}
    mov r4,#0
    lsl r5,r1,#0
CompactScan:
    cmp r0,r5
    bhs CompactShift
    ldrb r2,[r0]
    add r0,#1
    cmp r2,#58
    bne CompactScan
    cmp r0,r5
    bhs CompactShift
    ldrb r2,[r0]
    cmp r2,#32
    bne CompactScan
    lsl r4,r0,#0
    b CompactScan
CompactShift:
    cmp r4,#0
    beq CompactDone
    lsl r0,r4,#0
    add r4,#1
CompactCopy:
    cmp r4,r5
    bhs CompactDone
    ldrb r2,[r4]
    strb r2,[r0]
    add r4,#1
    add r0,#1
    b CompactCopy
CompactDone:
    pop {r4-r5,pc}
.align 2
.ltorg

.global StatEffect_Helper_FinishEffectRow
.type StatEffect_Helper_FinishEffectRow, %function
StatEffect_Helper_FinishEffectRow:
    push {r4-r7,lr}
    lsl r4,r0,#0
    ldr r5,[r4,#0]
    add r6,r5,#1
    ldr r7,[r4,#4]
    ldr r0,[r4,#12]
    cmp r0,#0
    beq RowFinishMark
    lsl r0,r7,#0
    cmp r0,r6
    beq RowEllipsisOnly
    ldr r1,=LabelRowMore
    bl StatEffect_Helper_Append
    lsl r7,r0,#0
    lsl r1,r7,#0
    lsl r0,r6,#0
    bl StatEffect_Helper_RowFits
    cmp r0,#0
    bne RowFinishMark
    ldr r0,[r4,#8]
    cmp r0,r6
    beq RowEllipsisOnly
    ldr r1,=LabelRowMore
    bl StatEffect_Helper_Append
    lsl r7,r0,#0
    lsl r1,r7,#0
    lsl r0,r6,#0
    bl StatEffect_Helper_RowFits
    cmp r0,#0
    bne RowFinishMark
RowEllipsisOnly:
    lsl r0,r6,#0
    ldr r1,=LabelEllipsis
    bl StatEffect_Helper_Append
    lsl r7,r0,#0
RowFinishMark:
    cmp r7,r6
    beq RowEmpty
    mov r0,#1
    strb r0,[r5]
    lsl r0,r7,#0
    pop {r4-r7,pc}
RowEmpty:
    lsl r0,r5,#0
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_RowFits
.type StatEffect_Helper_RowFits, %function
StatEffect_Helper_RowFits:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    sub r0,r1,r0
    cmp r0,#192
    bhi RowDoesNotFit
    mov r6,#0
RowWidthLoop:
    cmp r4,r5
    bhs RowDoesFit
    ldrb r0,[r4]
    add r4,#1
    cmp r0,#0xC2
    bne RowWidthGlyph
    cmp r4,r5
    bhs RowDoesNotFit
    ldrb r0,[r4]
    add r4,#1
RowWidthGlyph:
    bl StatEffect_Helper_NameGlyphWidth
    cmp r0,#0
    bne RowWidthAdd
    mov r0,#32
RowWidthAdd:
    add r6,r6,r0
    cmp r6,#192
    bhi RowDoesNotFit
    b RowWidthLoop
RowDoesFit:
    mov r0,#1
    pop {r4-r6,pc}
RowDoesNotFit:
    mov r0,#0
    pop {r4-r6,pc}
.align 2
.ltorg

.global StatEffect_Helper_GetWeightPenalty
.type StatEffect_Helper_GetWeightPenalty, %function
StatEffect_Helper_GetWeightPenalty:
    push {r4-r6,lr}
    lsl r4,r0,#0
    ldr r0,=0x0802AB74
    ldr r1,=WeightBattleSig
    mov r2,#14
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq WeightNone
    ldr r0,=0x0802A5CC
    ldr r1,=WeightConSig
    mov r2,#5
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq WeightNone
    ldr r0,=0x08019284
    ldr r1,[r0]
    ldr r2,=0x47184B00
    cmp r1,r2
    bne WeightNone
    ldr r0,[r0,#4]
    mov r1,#1
    tst r0,r1
    beq WeightNone
    bic r0,r1
    mov r1,#4
    bl StatEffect_Helper_CheckRomSpan
    cmp r0,#0
    beq WeightNone
    lsl r0,r4,#0
    call_abs 0x08016B29
    cmp r0,#0
    beq WeightNone
    call_abs 0x0801760D
    lsl r5,r0,#0
    lsl r0,r4,#0
    call_abs 0x08019285
    lsl r0,r0,#24
    asr r0,r0,#24
    sub r0,r0,r5
    cmp r0,#0
    blt WeightReturn
WeightNone:
    mov r0,#0
WeightReturn:
    pop {r4-r6,pc}
.align 2
.ltorg

.align 2
WeightBattleSig:
    push {r4,lr}
    add r4,r0,#0
    add r0,#0x4A
    ldrh r0,[r0]
    bl .-0x13570
    add r1,r0,#0
    mov r0,#0x1A
    ldsb r0,[r4,r0]
    sub r1,r1,r0
    cmp r1,#0
    bge WeightSigNonnegative
    mov r1,#0
WeightSigNonnegative:
    mov r0,#0x16
    ldsb r0,[r4,r0]
    sub r0,r0,r1
    add r1,r4,#0
    add r1,#0x5E
    strh r0,[r1]
    lsl r0,r0,#16
    cmp r0,#0
    bge WeightSigReturn
    mov r0,#0
    strh r0,[r1]
WeightSigReturn:
    pop {r4}
    pop {r0}
    bx r0
    lsl r0,r0,#0
.align 2

WeightConSig:
    strb r0,[r5,#0x18]
    add r0,r6,#0
    bl .-0x1134C
    ldr r2,[r6,#4]
    b WeightConSigStore
    ldrb r0,[r6,#0x1A]
    add r0,r0,r1
WeightConSigStore:
    strb r0,[r5,#0x1A]
    add r0,r6,#0
.align 2

.global StatEffect_Helper_GetTonicBonus
.type StatEffect_Helper_GetTonicBonus, %function
StatEffect_Helper_GetTonicBonus:
    push {r4-r6,lr}
    lsl r4,r1,#0
    ldrb r5,[r0,#11]
    cmp r5,#0
    beq TonicZero
    cmp r5,#0x40
    bhs TonicZero
    ldr r0,=TonicMasks
    ldrb r6,[r0,r4]
    cmp r6,#0
    beq TonicZero
    lsl r0,r4,#0
    lsl r1,r6,#0
    bl StatEffect_Helper_DetectTonic
    cmp r0,#0
    beq TonicZero
    ldrb r2,[r0,r5]
    tst r2,r6
    beq TonicZero
    lsl r0,r1,#0
    pop {r4-r6,pc}
TonicZero:
    mov r0,#0
    pop {r4-r6,pc}
.align 2
.ltorg

.global StatEffect_Helper_DetectTonic
.type StatEffect_Helper_DetectTonic, %function
StatEffect_Helper_DetectTonic:
    push {r4-r7,lr}
    lsl r6,r1,#0
    ldr r1,=TonicGetterTable
    lsl r0,r0,#2
    ldr r4,[r1,r0]
    cmp r4,#0
    beq NoTonicMatch
    ldr r0,[r4]
    ldr r1,=0x47184B00
    cmp r0,r1
    bne NoTonicMatch
    ldr r5,[r4,#4]
    mov r0,#1
    bic r5,r0
    lsl r0,r5,#0
    ldr r1,=TonicGetterSig
    mov r2,#7
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq NoTonicMatch
    ldr r0,[r5,#20]
    lsl r1,r6,#0
    bl StatEffect_Helper_MatchTonicSequence
    cmp r0,#0
    bne TonicFound

    ldr r4,[r5,#24]
    lsl r0,r4,#0
    mov r1,#0xFF
    add r1,#1
    bl StatEffect_Helper_CheckRomSpan
    cmp r0,#0
    beq NoTonicMatch
    mov r7,#64
TonicModifierLoop:
    ldr r0,[r4]
    cmp r0,#0
    beq NoTonicMatch
    lsl r1,r6,#0
    bl StatEffect_Helper_MatchTonicModifier
    cmp r0,#0
    bne TonicFound
    add r4,#4
    sub r7,#1
    bne TonicModifierLoop
NoTonicMatch:
    mov r0,#0
TonicFound:
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_MatchTonicSequence
.type StatEffect_Helper_MatchTonicSequence, %function
StatEffect_Helper_MatchTonicSequence:
    push {r4-r5,lr}
    mov r2,#1
    bic r0,r2
    lsl r4,r0,#0
    lsl r5,r1,#0
    cmp r5,#128
    bne CheckTonicSequence
    ldr r1,=TonicHpBridgeSig
    mov r2,#9
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq CheckTonicSequence
    ldr r4,[r4,#28]
    mov r0,#1
    bic r4,r0
CheckTonicSequence:
    lsl r0,r4,#0
    ldr r1,=TonicSequenceSig
    mov r2,#10
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq SequenceNoMatch
    lsl r0,r4,#0
    add r0,#16
    lsl r1,r5,#0
    ldr r2,=0xBC043000
    ldr r3,[r4,#36]
    bl StatEffect_Helper_ReadTonicData
    pop {r4-r5,pc}
SequenceNoMatch:
    mov r0,#0
    pop {r4-r5,pc}
.align 2
.ltorg

.global StatEffect_Helper_MatchTonicModifier
.type StatEffect_Helper_MatchTonicModifier, %function
StatEffect_Helper_MatchTonicModifier:
    push {r4-r5,lr}
    mov r2,#1
    bic r0,r2
    lsl r4,r0,#0
    lsl r5,r1,#0
    ldr r1,=TonicModifierSig
    mov r2,#7
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq ModifierNoMatch
    lsl r0,r4,#0
    add r0,#8
    lsl r1,r5,#0
    ldr r2,=0xBC0C3000
    ldr r3,[r4,#24]
    bl StatEffect_Helper_ReadTonicData
    pop {r4-r5,pc}
ModifierNoMatch:
    mov r0,#0
    pop {r4-r5,pc}
.align 2
.ltorg

.global StatEffect_Helper_ReadTonicData
.type StatEffect_Helper_ReadTonicData, %function
StatEffect_Helper_ReadTonicData:
    push {r4-r5,lr}
    ldr r4,=0x2300781A
    lsl r5,r1,#16
    orr r4,r5
    ldr r1,[r0]
    cmp r1,r4
    bne TonicDataInvalid
    ldr r1,[r0,#8]
    lsr r4,r1,#8
    lsr r2,r2,#8
    cmp r4,r2
    bne TonicDataInvalid
    lsl r1,r1,#24
    lsr r1,r1,#24
    ldr r2,=0x02000000
    cmp r3,r2
    blo TonicDataInvalid
    ldr r2,=0x0203FFC0
    cmp r3,r2
    bhi TonicDataInvalid
    lsl r0,r3,#0
    pop {r4-r5,pc}
TonicDataInvalid:
    mov r0,#0
    pop {r4-r5,pc}
.align 2
.ltorg

.global StatEffect_Helper_GetTerrainBonus
.type StatEffect_Helper_GetTerrainBonus, %function
StatEffect_Helper_GetTerrainBonus:
    push {r4-r7,lr}
    cmp r1,#5
    beq TerrainTry
    cmp r1,#6
    bne TerrainZero
TerrainTry:
    lsl r4,r0,#0
    sub r1,#5
    lsl r5,r1,#0
    ldr r0,=0x08B3A73C
    lsl r1,r5,#2
    ldr r6,[r0,r1]
    mov r0,#1
    bic r6,r0
    lsl r7,r6,#0
    cmp r5,#0
    beq CheckTerrainV11
    sub r7,#0x18
CheckTerrainV11:
    lsl r0,r7,#0
    ldr r1,=TerrainV11Sig
    mov r2,#70
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq TryTerrainOld
    mov r6,#0x44
    b TerrainValidated
TryTerrainOld:
    lsl r7,r6,#0
    cmp r5,#0
    beq CheckTerrainOld
    sub r7,#0x12
CheckTerrainOld:
    lsl r0,r7,#0
    ldr r1,=TerrainOldSig
    mov r2,#69
    bl StatEffect_Helper_MatchRomWords
    cmp r0,#0
    beq TerrainZero
    mov r6,#0x38
TerrainValidated:
    lsl r0,r7,#0
    add r0,#0xFC
    ldr r0,[r0]
    mov r1,#4
    bl StatEffect_Helper_CheckRomSpan
    cmp r0,#0
    beq TerrainZero
    lsl r0,r7,#0
    add r0,#0xFC
    ldr r0,[r0]
    ldr r0,[r0]
    mov r1,#4
    bl StatEffect_Helper_CheckRomSpan
    cmp r0,#0
    beq TerrainZero
    lsl r0,r7,#0
    add r0,#0xF0
    ldr r0,[r0,#0x20]
    mov r1,#2
    bl StatEffect_Helper_CheckRomSpan
    cmp r0,#0
    beq TerrainZero
    lsl r0,r7,#0
    add r0,#0xF0
    ldr r0,[r0,#0x20]
    ldrh r0,[r0]
    cmp r0,#0
    beq TerrainZero
    mov r1,#1
    lsl r1,r1,#8
    cmp r0,r1
    bhi TerrainZero

    add r3,r7,r6
    add r3,#1
    lsl r0,r4,#0
    lsl r1,r5,#0
    bl StatEffect_Helper_CallR3
    pop {r4-r7,pc}
TerrainZero:
    mov r0,#0
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_MatchRomWords
.type StatEffect_Helper_MatchRomWords, %function
StatEffect_Helper_MatchRomWords:
    push {r4-r7,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r6,r2,#0
    lsl r1,r2,#2
    bl StatEffect_Helper_CheckRomSpan
    cmp r0,#0
    beq RomMismatch
    mov r7,#0
    mvn r7,r7
RomMatchLoop:
    cmp r6,#0
    beq RomMatch
    ldr r0,[r5]
    cmp r0,r7
    beq RomNextWord
    ldr r1,[r4]
    cmp r0,r1
    bne RomMismatch
RomNextWord:
    add r4,#4
    add r5,#4
    sub r6,#1
    b RomMatchLoop
RomMatch:
    mov r0,#1
    pop {r4-r7,pc}
RomMismatch:
    mov r0,#0
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_CheckRomSpan
.type StatEffect_Helper_CheckRomSpan, %function
StatEffect_Helper_CheckRomSpan:
    mov r2,#3
    tst r0,r2
    bne SpanInvalid
    ldr r2,=0x08000000
    cmp r0,r2
    blo SpanInvalid
    ldr r2,=0x0A000000
    sub r2,r2,r1
    cmp r0,r2
    bhi SpanInvalid
    mov r0,#1
    bx lr
SpanInvalid:
    mov r0,#0
    bx lr
.align 2
.ltorg

.align 2
TonicGetterTable:
.word 0x080191B0,0x080191B8,0x080191D0,0x08019210,0x08019298,0x08019250,0x08019270,0,0x08019190
TonicGetterSig:
.word 0x4B04B500,0x4B04469E,0x1C011C0A,0xF8002000,0x4708BC02,0xFFFFFFFF,0xFFFFFFFF
TonicSequenceSig:
.word 0x4C07B512,0xF80046A6,0x7ACABC12,0x189B4B05,0xFFFFFFFF,0xD000421A,0xFFFFFFFF,0x46C04710,0xFFFFFFFF,0xFFFFFFFF
TonicModifierSig:
.word 0x7ACAB40C,0x189B4B04,0xFFFFFFFF,0xD000421A,0xFFFFFFFF,0x46C04770,0xFFFFFFFF
TonicHpBridgeSig:
.word 0x000CB570,0x4E050015,0xF806F000,0x002A0021,0xF0004B03,0xBD70F802,0x47184730,0xFFFFFFFF,0xFFFFFFFF

TerrainV11Sig:
.word 0x4B570,0x681B4B03,0xF884F000,0x21000005,0x46C0E00A
.word 0xFFFFFFFF,0x4B570,0x681B4B08,0xF878F000,0x21010005
.word 0xF0000020,0x2800F80B,0x1940D003,0x2000D502,0x28E000
.word 0x46C0BD70,0xFFFFFFFF,0x4B5F0,0x2D01000D,0x2C00D84E
.word 0x6820D04C,0xD0492800,0x28006860,0x7AE0D046,0xD0432800
.word 0x492268E0,0xD13F4208,0x78004821,0x42082150,0x4820D13A
.word 0x21107800,0xD1354208,0x6800481E,0xF0004B1E,0x2800F845
.word 0x2010D02E,0x20115626,0x2E005627,0x2F00DB28,0x4819DB26
.word 0x428E8801,0x8841D222,0xD21F428F,0x481600BF,0x28006800
.word 0x59C0D01A,0xD0172800,0x7AE15D80,0xD1134288,0x68004811
.word 0xD00F2800,0x280059C0,0x5D81D00C,0x8800480E,0xD2074281
.word 0xAD6860,0x59403548,0xD0012800,0xBDF05640,0xBDF02000
.word 0x1002C,0x202BCB4,0x202BD04,0xFFFFFFFF,0x8002E9D
.word 0x202E4D4,0x202E4D8,0x202E4DC,0xFFFFFFFF,0x46C04718

TerrainOldSig:
.word 0x4B570,0x681B4B38,0xF86CF000,0x21000005,0xB570E007
.word 0x4B350004,0xF000681B,0x5F863,0x202101,0xF808F000
.word 0xD0032800,0xD5021940,0xE0002000,0xBD700028,0x4B5F0
.word 0x2D01000D,0x2C00D84E,0x6820D04C,0xD0492800,0x28006860
.word 0x7AE0D046,0xD0432800,0x492568E0,0xD13F4208,0x78004824
.word 0x42082150,0x4823D13A,0x21107800,0xD1354208,0x68004821
.word 0xF0004B21,0x2800F833,0x2010D02E,0x20115626,0x2E005627
.word 0x2F00DB28,0x481CDB26,0x428E8801,0x8841D222,0xD21F428F
.word 0x481900BF,0x28006800,0x59C0D01A,0xD0172800,0x7AE15D80
.word 0xD1134288,0x68004814,0xD00F2800,0x280059C0,0x5D81D00C
.word 0x88004811,0xD2074281,0xAD6860,0x59403548,0xD0012800
.word 0xBDF05640,0xBDF02000,0x4718,0xFFFFFFFF,0xFFFFFFFF
.word 0x1002C,0x202BCB4,0x202BD04,0xFFFFFFFF,0x8002E9D
.word 0x202E4D4,0x202E4D8,0x202E4DC,0xFFFFFFFF

.global StatEffect_Helper_CollectItems
.type StatEffect_Helper_CollectItems, %function
StatEffect_Helper_CollectItems:
    push {r4-r7,lr}
    sub sp,#8
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r6,r2,#0
    mov r7,#0
    lsl r0,r4,#0
    call_abs 0x08016B29
    lsl r0,r0,#16
    lsr r0,r0,#16
    cmp r0,#0
    beq ItemInventory
    str r0,[sp,#0]
    lsl r1,r5,#0
    mov r2,#0
    bl StatEffect_Helper_ItemBonus
    cmp r0,#0
    beq ItemInventory
    lsl r0,r0,#16
    ldr r1,[sp,#0]
    orr r0,r1
    str r0,[r6]
    add r6,#4
    add r7,#1
ItemInventory:
    mov r0,#0
    str r0,[sp,#4]
ItemInventoryLoop:
    ldr r0,[sp,#4]
    cmp r0,#5
    bhs CollectDone
    lsl r0,r0,#1
    add r0,#0x1e
    ldrh r0,[r4,r0]
    cmp r0,#0
    beq ItemNext
    str r0,[sp,#0]
    lsl r1,r5,#0
    mov r2,#1
    bl StatEffect_Helper_ItemBonus
    cmp r0,#0
    beq ItemNext
    lsl r0,r0,#16
    ldr r1,[sp,#0]
    orr r0,r1
    str r0,[r6]
    add r6,#4
    add r7,#1
ItemNext:
    ldr r0,[sp,#4]
    add r0,#1
    str r0,[sp,#4]
    b ItemInventoryLoop
CollectDone:
    lsl r0,r7,#0
    add sp,#8
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_ItemBonus
.type StatEffect_Helper_ItemBonus, %function
StatEffect_Helper_ItemBonus:
    push {r4-r6,lr}
    lsl r4,r1,#0
    lsl r5,r2,#0
    mov r1,#255
    and r0,r1
    cmp r0,#0
    beq ItemZero
    call_abs 0x080177B1
    cmp r0,#0
    beq ItemZero
    cmp r5,#0
    beq ItemBonusPointer
    ldr r1,[r0,#8]
    ldr r2,=StatEffect_PassiveMask
    ldr r2,[r2]
    tst r1,r2
    beq ItemZero
ItemBonusPointer:
    ldr r0,[r0,#12]
    cmp r0,#0
    beq ItemZero
    ldr r1,=ItemStatOffsets
    ldrb r1,[r1,r4]
    ldsb r0,[r0,r1]
    b ItemBonusReturn
ItemZero:
    mov r0,#0
ItemBonusReturn:
    pop {r4-r6,pc}
.align 2
.ltorg

.global StatEffect_Helper_AppendItem
.type StatEffect_Helper_AppendItem, %function
StatEffect_Helper_AppendItem:
    mov r2,#0
    b AppendItemCommon
.align 2
.ltorg

.global StatEffect_Helper_AppendTimedWeapon
.type StatEffect_Helper_AppendTimedWeapon, %function
StatEffect_Helper_AppendTimedWeapon:
    mov r2,#1
AppendItemCommon:
    push {r4-r7,lr}
    sub sp,#24
    str r2,[sp,#20]
    lsl r4,r0,#0
    str r4,[sp,#0]
    lsl r0,r1,#16
    lsr r0,r0,#16
    str r0,[sp,#4]
    asr r5,r1,#16
    mov r7,#0
    str r7,[sp,#8]
    cmp r0,#0
    beq NameFallback
    ldr r1,[sp,#20]
    cmp r1,#0
    bne TimedName
    call_abs 0x080174F5
    b GotItemName
TimedName:

    mov r1,#255
    and r0,r1
    call_abs 0x080177B1
    cmp r0,#0
    beq NameFallback
    ldrh r0,[r0]
    cmp r0,#0
    beq NameFallback
    call_abs 0x0800A241
    call_abs 0x0800A3B9
GotItemName:
    lsl r6,r0,#0
    cmp r6,#0
    beq NameFallback
    bl StatEffect_Helper_NameUtf8Mode
    str r0,[sp,#12]
NameLoop:
    ldrb r0,[r6]
    cmp r0,#32
    blo NameDone
    cmp r0,#0x80
    beq NameDone
    cmp r0,#0xBE
    bls NameSingle
    cmp r0,#0xC2
    bne NameDone
    ldrb r0,[r6,#1]
    cmp r0,#0x81
    blo NameDone
    cmp r0,#0xBE
    bhi NameDone
    add r6,#1
NameSingle:
    add r6,#1
    str r0,[sp,#16]
    bl StatEffect_Helper_NameGlyphWidth
    cmp r0,#0
    beq NameDone
    add r0,r7,r0
    cmp r0,#128
    bhi NameTruncate
    ldr r1,[sp,#8]
    cmp r1,#32
    bhs NameTruncate
    add r1,#1
    str r1,[sp,#8]
    lsl r7,r0,#0
    ldr r0,[sp,#16]
    cmp r0,#0x81
    blo NameWrite
    ldr r1,[sp,#12]
    cmp r1,#0
    beq NameWrite
    mov r1,#0xC2
    strb r1,[r4]
    add r4,#1
NameWrite:
    strb r0,[r4]
    add r4,#1
    b NameLoop
NameTruncate:
    lsl r0,r4,#0
    ldr r1,=LabelEllipsis
    bl StatEffect_Helper_Append
    lsl r4,r0,#0
NameDone:
    ldr r0,[sp,#8]
    cmp r0,#0
    bne NameValue
NameFallback:
    ldr r4,[sp,#0]
    ldr r0,[sp,#20]
    cmp r0,#0
    beq OrdinaryNameFallback
    ldr r1,=LabelWeaponPenalty
    b NameFallbackWrite
OrdinaryNameFallback:
    ldr r0,[sp,#4]
    mov r1,#255
    and r0,r1
    cmp r0,#0
    beq GenericItem
    call_abs 0x080177B1
    cmp r0,#0
    beq GenericItem
    ldr r0,[r0,#8]
    ldr r1,=StatEffect_WeaponMask
    ldr r1,[r1]
    tst r0,r1
    beq GenericItem
    ldr r1,=LabelWeapon
    b NameFallbackWrite
GenericItem:
    ldr r1,=LabelItem
NameFallbackWrite:
    lsl r0,r4,#0
    bl StatEffect_Helper_Append
    lsl r4,r0,#0
NameValue:
    mov r0,#58
    strb r0,[r4]
    add r4,#1
    mov r0,#32
    strb r0,[r4]
    add r4,#1
    cmp r5,#0
    blt ItemSignedValue
    mov r0,#43
    strb r0,[r4]
    add r4,#1
ItemSignedValue:
    lsl r0,r4,#0
    lsl r1,r5,#0
    bl StatEffect_Helper_AppendNumber
    add sp,#24
    pop {r4-r7,pc}
.align 2
.ltorg

.global StatEffect_Helper_NameGlyphWidth
.type StatEffect_Helper_NameGlyphWidth, %function
StatEffect_Helper_NameGlyphWidth:
    lsl r0,r0,#2
    ldr r1,=StatEffect_NameGlyphTableLiteral
    ldr r1,[r1]
    ldr r1,[r1]
    ldr r2,=0x08000000
    cmp r1,r2
    blo NameGlyphMissing
    ldr r3,=0x09FFFC00
    cmp r1,r3
    bhi NameGlyphMissing
    ldr r1,[r1,r0]
    cmp r1,r2
    blo NameGlyphMissing
    ldr r3,=0x09FFFFF8
    cmp r1,r3
    bhi NameGlyphMissing
    ldrb r0,[r1,#5]
    cmp r0,#32
    bhi NameGlyphMissing
    bx lr
NameGlyphMissing:
    mov r0,#0
    bx lr
.align 2
.ltorg

.global StatEffect_Helper_NameUtf8Mode
.type StatEffect_Helper_NameUtf8Mode, %function
StatEffect_Helper_NameUtf8Mode:
    ldr r0,=0x080044D4
    ldr r0,[r0]
    ldr r1,=0x47184B00
    cmp r0,r1
    bne NameUtf8No
    ldr r0,=0x08004574
    ldr r0,[r0]
    cmp r0,r1
    bne NameUtf8No
    ldr r0,=0x08004540
    ldr r0,[r0]
    ldr r1,=0x47084900
    cmp r0,r1
    bne NameUtf8No
NameUtf8Yes:
    mov r0,#1
    bx lr
NameUtf8No:
    mov r0,#0
    bx lr
.align 2
.ltorg

.global StatEffect_Helper_AppendPrimaryPenalty
.type StatEffect_Helper_AppendPrimaryPenalty, %function
StatEffect_Helper_AppendPrimaryPenalty:
    push {r4,lr}
    cmp r2,#0
    beq PrimaryUnknown
    mov r4,#15
    and r4,r2
    lsl r1,r2,#24
    lsr r1,r1,#28
    cmp r1,r4
    bhs PrimarySeal
    lsl r1,r4,#0
    bl StatEffect_Helper_AppendWeaponPenalty
    pop {r4,pc}
PrimarySeal:
    mov r2,#2
    b PrimaryWrite
PrimaryUnknown:
    mov r2,#0
PrimaryWrite:
    bl StatEffect_Helper_AppendTrackedPenalty
    pop {r4,pc}
.align 2
.ltorg

.global StatEffect_Helper_AppendSecondaryPenalty
.type StatEffect_Helper_AppendSecondaryPenalty, %function
StatEffect_Helper_AppendSecondaryPenalty:
    push {lr}
    mov r1,#15
    and r1,r2
    bl StatEffect_Helper_AppendWeaponPenalty
    ldr r1,=LabelTie
    bl StatEffect_Helper_Append
    pop {pc}
.align 2
.ltorg

.global StatEffect_Helper_AppendWeaponPenalty
.type StatEffect_Helper_AppendWeaponPenalty, %function
StatEffect_Helper_AppendWeaponPenalty:
    neg r1,r1
    lsl r1,r1,#16
    lsr r2,r2,#8
    orr r1,r2
    b StatEffect_Helper_AppendTimedWeapon
.align 2
.ltorg

.global StatEffect_Helper_AppendTrackedPenalty
.type StatEffect_Helper_AppendTrackedPenalty, %function
StatEffect_Helper_AppendTrackedPenalty:
    push {r4,lr}
    lsl r4,r1,#0
    cmp r2,#2
    beq TrackSeal
    ldr r1,=LabelDebuff
    b TrackWrite
TrackSeal:
    lsl r3,r3,#2
    ldr r1,=SealLabels
    ldr r1,[r1,r3]
TrackWrite:
    bl StatEffect_Helper_Append
    neg r1,r4
    bl StatEffect_Helper_AppendNumber
    pop {r4,pc}
.align 2
.ltorg

.global StatEffect_Helper_AppendSignedSource
.type StatEffect_Helper_AppendSignedSource, %function
StatEffect_Helper_AppendSignedSource:
    push {r4,lr}
    lsl r4,r2,#0
    bl StatEffect_Helper_Append
    cmp r4,#0
    blt 44f
    mov r1,#43
    strb r1,[r0]
    add r0,#1
44:
    lsl r1,r4,#0
    bl StatEffect_Helper_AppendNumber
    pop {r4,pc}
.align 2
.ltorg

.global StatEffect_Helper_Append
.type StatEffect_Helper_Append, %function
StatEffect_Helper_Append:
    ldrb r2,[r1]
    cmp r2,#0
    beq 22f
    strb r2,[r0]
    add r0,#1
    add r1,#1
    b StatEffect_Helper_Append
22:
    bx lr
.align 2
.ltorg

.global StatEffect_Helper_AppendNumber
.type StatEffect_Helper_AppendNumber, %function
StatEffect_Helper_AppendNumber:
    cmp r1,#0
    bge 23f
    mov r2,#45
    strb r2,[r0]
    add r0,#1
    neg r1,r1
23:
    mov r2,#0
24:
    cmp r1,#100
    blo 25f
    sub r1,#100
    add r2,#1
    b 24b
25:
    cmp r2,#0
    beq 26f
    add r2,#48
    strb r2,[r0]
    add r0,#1
26:
    mov r3,#0
27:
    cmp r1,#10
    blo 28f
    sub r1,#10
    add r3,#1
    b 27b
28:
    orr r2,r3
    beq 29f
    add r3,#48
    strb r3,[r0]
    add r0,#1
29:
    add r1,#48
    strb r1,[r0]
    add r0,#1
    bx lr
.align 2
.ltorg

.global StatEffect_Helper_CallR3
.type StatEffect_Helper_CallR3, %function
StatEffect_Helper_CallR3:
    bx r3
.align 2
.ltorg

ItemStatOffsets: .byte 1,9,2,3,6,4,5,7
StatOffsets: .byte 0,40,4,8,20,12,16,255
UnitOffsets: .byte 0x14,0x3A,0x15,0x16,0x19,0x17,0x18,0x1D,0x12
RallyFlags: .byte 3,1,5,16,3,2,3,4,3,32,3,8,3,16,3,64
SourceStatOrder: .byte 0,6,1,2,5,3,4,255,255
TonicMasks: .byte 1,2,4,8,16,32,64,0,128
LabelTonic: .asciz "Tonic: "
LabelWeight: .asciz "Weight: "
LabelTerrain: .asciz "Terrain: "
LabelItem: .asciz "Item"
LabelWeapon: .asciz "Weapon"
LabelRowMore: .asciz " ..."
LabelEllipsis: .asciz "..."
LabelBase: .asciz "Base: "
LabelHalf: .asciz "Halved: x0.5"
LabelDebuff: .asciz "Debuff: "
LabelWeaponPenalty: .asciz "Weapon Debuff"
LabelTie: .asciz " (tie)"
LabelSealStr: .asciz "Seal Strength: "
LabelSealMag: .asciz "Seal Magic: "
LabelSealSkl: .asciz "Seal Skill: "
LabelSealSpd: .asciz "Seal Speed: "
LabelSealLck: .asciz "Seal Luck: "
LabelSealDef: .asciz "Seal Defense: "
LabelSealRes: .asciz "Seal Resistance: "
.align 2
SealLabels: .word LabelSealStr, LabelSealMag, LabelSealSkl, LabelSealSpd, LabelSealLck, LabelSealDef, LabelSealRes, LabelDebuff, LabelDebuff
LabelSelf: .asciz "Self: "
LabelRally: .asciz "Rally: "
LabelSpectrum: .asciz "Spectrum: "
.align 2

.global StatEffect_GetDebuffs
.global StatEffect_NodeTable
.global StatEffect_RallyAmounts
.global StatEffect_SpectrumAmount

.global StatEffect_PassiveMask

.global StatEffect_WeaponMask
.global StatEffect_NameGlyphTableLiteral


.global StatEffect_SourceGetter
