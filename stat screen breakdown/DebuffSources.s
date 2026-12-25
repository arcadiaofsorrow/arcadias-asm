.thumb
.align 2

.macro callp symbol
    ldr r3, =\symbol
    ldr r3,[r3]
    bl DS_Helper_CallR3
.endm

.global DS_Helper_ValidRam
.type DS_Helper_ValidRam, %function
DS_Helper_ValidRam:
    push {r4-r7,lr}
    ldr r4,=DS_DebuffBase
    ldr r4,[r4]
    ldr r5,=DS_ShadowBase
    ldr r5,[r5]
    ldr r6,=DS_MetaBase
    ldr r6,[r6]
    ldr r7,=DS_TableSize
    ldr r7,[r7]
    cmp r7,#0
    beq RamInvalid
    mov r0,#7
    tst r7,r0
    bne RamInvalid
    ldr r0,=0x40000
    cmp r7,r0
    bhi RamInvalid
    lsl r0,r4,#0
    orr r0,r5
    orr r0,r6
    mov r1,#3
    tst r0,r1
    bne RamInvalid
    mov r0,#0x80
    lsr r1,r4,#18
    cmp r1,r0
    bne RamInvalid
    lsr r1,r5,#18
    cmp r1,r0
    bne RamInvalid
    lsr r1,r6,#18
    cmp r1,r0
    bne RamInvalid
    add r0,r4,r7
    add r1,r5,r7
    lsr r2,r7,#1
    add r2,r6,r2
    ldr r3,=0x02040000
    cmp r0,r3
    bhi RamInvalid
    cmp r1,r3
    bhi RamInvalid
    cmp r2,r3
    bhi RamInvalid
    cmp r5,r0
    bhs RamCheckRealMeta
    cmp r4,r1
    blo RamInvalid
RamCheckRealMeta:
    cmp r6,r0
    bhs RamCheckSidecars
    cmp r4,r2
    blo RamInvalid
RamCheckSidecars:
    cmp r6,r1
    bhs RamValid
    cmp r5,r2
    blo RamInvalid
RamValid:
    mov r0,#1
    pop {r4-r7,pc}
RamInvalid:
    mov r0,#0
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Helper_ShadowForEntry
.type DS_Helper_ShadowForEntry, %function
DS_Helper_ShadowForEntry:
    push {r4,lr}
    lsl r4,r0,#0
    bl DS_Helper_ValidRam
    cmp r0,#0
    beq BadShadow
    ldr r1,=DS_DebuffBase
    ldr r1,[r1]
    sub r0,r4,r1
    bcc BadShadow
    mov r1,#7
    tst r0,r1
    bne BadShadow
    ldr r1,=DS_TableSize
    ldr r1,[r1]
    cmp r0,r1
    bhs BadShadow
    ldr r1,=DS_ShadowBase
    ldr r1,[r1]
    add r0,r0,r1
    pop {r4,pc}
BadShadow:
    mov r0,#0
    pop {r4,pc}
.align 2
.ltorg

.global DS_Helper_ResMeta
.type DS_Helper_ResMeta, %function
DS_Helper_ResMeta:
    push {lr}
    cmp r0,#0
    beq ResMetaReturn
    bl DS_Helper_GetEntry
    bl DS_Helper_ShadowForEntry
    cmp r0,#0
    beq ResMetaReturn
    bl DS_Helper_MetaForShadow
ResMetaReturn:
    pop {pc}
.align 2
.ltorg

.global DS_GetResSource
.type DS_GetResSource, %function
DS_GetResSource:
    push {lr}
    bl DS_Helper_ResMeta
    cmp r0,#0
    beq ResTagReturn
    ldr r0,[r0]
    lsr r0,r0,#28
ResTagReturn:
    pop {pc}
.align 2
.ltorg

.global DS_Helper_SetResSource
.type DS_Helper_SetResSource, %function
DS_Helper_SetResSource:
    push {r4,lr}
    lsl r4,r1,#28
    bl DS_Helper_ResMeta
    cmp r0,#0
    beq ResTagWriteDone
    ldr r1,[r0]
    lsl r1,r1,#4
    lsr r1,r1,#4
    orr r1,r4
    str r1,[r0]
ResTagWriteDone:
    pop {r4,pc}
.align 2
.ltorg

.global DS_BarrierHook
.type DS_BarrierHook, %function
DS_BarrierHook:
    push {r0-r2,lr}
    ldr r0,=0x0203A958
    ldrb r0,[r0,#13]
    ldr r3,=0x08019431
    bl DS_Helper_CallR3
    mov r1,#1
    bl DS_Helper_SetResSource
    pop {r0-r2}
    pop {r3}
    mov lr,r3
    push {r4,r5,lr}
    lsl r5,r0,#0
    ldr r4,=0x0203A958
    ldrb r0,[r4,#12]
    ldr r3,=0x0802EC95
    bx r3
.align 2
.ltorg

.global DS_PureWaterHook
.type DS_PureWaterHook, %function
DS_PureWaterHook:
    push {r0-r2,lr}
    ldr r0,=0x0203A958
    ldrb r0,[r0,#12]
    ldr r3,=0x08019431
    bl DS_Helper_CallR3
    mov r1,#2
    bl DS_Helper_SetResSource
    pop {r0-r2}
    pop {r3}
    mov lr,r3
    push {r4,r5,lr}
    lsl r5,r0,#0
    ldr r4,=0x0203A958
    ldrb r0,[r4,#12]
    ldr r3,=0x0802F459
    bx r3
.align 2
.ltorg

.global DS_Helper_MetaForShadow
.type DS_Helper_MetaForShadow, %function
DS_Helper_MetaForShadow:
    ldr r1,=DS_ShadowBase
    ldr r1,[r1]
    sub r0,r0,r1
    lsr r0,r0,#1
    ldr r1,=DS_MetaBase
    ldr r1,[r1]
    add r0,r0,r1
    bx lr
.align 2
.ltorg

.global DS_Helper_ReadRaw
.type DS_Helper_ReadRaw, %function
DS_Helper_ReadRaw:
    cmp r0,#0
    beq RawZero
    ldr r1,[r0]
    lsl r1,r1,#8
    lsr r1,r1,#8
    ldrb r0,[r0,#5]
    lsl r0,r0,#28
    lsr r0,r0,#4
    orr r0,r1
    bx lr
RawZero:
    mov r0,#0
    bx lr
.align 2
.ltorg

.global DS_Helper_GetEntry
.type DS_Helper_GetEntry, %function
DS_Helper_GetEntry:
    push {lr}
    callp DS_GetEntry
    pop {pc}
.align 2
.ltorg

.global DS_WeaponOldHook
.type DS_WeaponOldHook, %function
DS_WeaponOldHook:
    push {r4-r7,lr}
    sub sp,#20
    lsl r4,r0,#0
    lsl r5,r1,#0
    mov r6,#0
    b WeaponCommon
.align 2
.ltorg

.global DS_WeaponNewHook
.type DS_WeaponNewHook, %function
DS_WeaponNewHook:
    push {r4-r7,lr}
    sub sp,#20
    lsl r4,r0,#0
    lsl r5,r1,#0
    mov r6,#1
WeaponCommon:
    mov r0,#0x48
    ldrb r0,[r5,r0]
    str r0,[sp,#16]
    lsl r0,r4,#0
    bl DS_Helper_GetEntry
    str r0,[sp,#0]
    bl DS_Helper_ReadRaw
    str r0,[sp,#4]

    lsl r0,r5,#0
    lsl r1,r6,#0
    bl DS_Helper_WeaponCandidate
    str r0,[sp,#8]
    lsl r0,r4,#0
    lsl r1,r5,#0
    cmp r6,#0
    bne WeaponExtended
    bl DS_Helper_OriginalWeaponOld
    b WeaponReturn
WeaponExtended:
    bl DS_Helper_OriginalWeaponNew
WeaponReturn:
    str r0,[sp,#12]
    ldr r0,[sp,#0]
    bl DS_Helper_ReadRaw
    lsl r2,r0,#0
    ldr r0,[sp,#0]
    ldr r1,[sp,#4]
    ldr r3,[sp,#8]
    ldr r4,[sp,#16]
    bl DS_Helper_UpdateSources
    ldr r0,[sp,#12]
    add sp,#20
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Helper_OriginalWeaponOld
.type DS_Helper_OriginalWeaponOld, %function
DS_Helper_OriginalWeaponOld:
    push {r4-r7,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    ldr r2,=DS_GetEntry
    ldr r2,[r2]
    ldr r3,=DS_WeaponOldContinue
    ldr r3,[r3]
    bx r3
.align 2
.ltorg

.global DS_Helper_OriginalWeaponNew
.type DS_Helper_OriginalWeaponNew, %function
DS_Helper_OriginalWeaponNew:
    push {r4-r7,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    ldr r3,=DS_GetEntry
    ldr r3,[r3]
    ldr r2,=DS_WeaponNewContinue
    ldr r2,[r2]
    bx r2
.align 2
.ltorg

.global DS_Helper_WeaponCandidate
.type DS_Helper_WeaponCandidate, %function
DS_Helper_WeaponCandidate:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    mov r0,#0x7C
    ldrb r0,[r4,r0]
    mov r1,#2
    cmp r5,#0
    beq 1f
    mov r1,#1
1:
    tst r0,r1
    beq CandidateZero
    mov r1,#0x48
    ldrh r0,[r4,r1]
    mov r1,#255
    and r0,r1
    mov r1,#36
    mul r0,r1
    cmp r5,#0
    bne 2f
    ldr r1,=DS_WeaponOldItemLiteral
    b 3f
2:
    ldr r1,=DS_WeaponNewItemLiteral
3:
    ldr r1,[r1]
    ldr r1,[r1]
    add r0,r0,r1
    add r0,#0x21
    ldrb r0,[r0]
    mov r1,#31
    and r0,r1
    cmp r5,#0
    bne 4f
    mov r1,#3
    mul r0,r1
    ldr r1,=DS_WeaponOldTableLiteral
    b 5f
4:
    lsl r0,r0,#2
    ldr r1,=DS_WeaponNewTableLiteral
5:
    ldr r1,[r1]
    ldr r1,[r1]
    add r1,r0,r1
    ldrb r0,[r1]
    ldrb r2,[r1,#1]
    lsl r2,r2,#8
    orr r0,r2
    ldrb r2,[r1,#2]
    lsl r2,r2,#16
    orr r0,r2
    cmp r5,#0
    beq 6f
    ldrb r2,[r1,#3]
    lsl r2,r2,#28
    lsr r2,r2,#4
    orr r0,r2
6:
    pop {r4-r6,pc}
CandidateZero:
    mov r0,#0
    pop {r4-r6,pc}
.align 2
.ltorg

.global DS_SealHook
.type DS_SealHook, %function
DS_SealHook:
    push {r4-r7,lr}
    sub sp,#20
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r6,r2,#0
    bl DS_Helper_GetEntry
    str r0,[sp,#0]
    bl DS_Helper_ReadRaw
    str r0,[sp,#4]
    mov r0,#0
    cmp r6,#6
    bhi 7f
    lsl r0,r5,#0
    cmp r0,#15
    bls 8f
    mov r0,#15
8:
    lsl r1,r6,#2
    lsl r0,r1
7:
    str r0,[sp,#8]
    lsl r0,r4,#0
    lsl r1,r5,#0
    lsl r2,r6,#0
    bl DS_Helper_OriginalSeal
    str r0,[sp,#12]
    ldr r0,[sp,#0]
    bl DS_Helper_ReadRaw
    str r0,[sp,#16]

    cmp r6,#6
    bne 9f
    ldr r1,[sp,#4]
    lsr r1,r1,#24
    ldr r0,[sp,#16]
    lsr r0,r0,#24
    cmp r0,r1
    beq 9f
    lsl r0,r0,#24
    str r0,[sp,#8]
9:
    ldr r0,[sp,#0]
    ldr r1,[sp,#4]
    ldr r2,[sp,#16]
    ldr r3,[sp,#8]
    mov r4,#1
    lsl r4,r4,#8
    bl DS_Helper_UpdateSources
    ldr r0,[sp,#12]
    add sp,#20
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Helper_OriginalSeal
.type DS_Helper_OriginalSeal, %function
DS_Helper_OriginalSeal:
    push {r4-r7,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r6,r2,#0
    ldr r3,=DS_SealContinue
    ldr r3,[r3]
    bx r3
.align 2
.ltorg

.global DS_GetEntryHook
.type DS_GetEntryHook, %function
DS_GetEntryHook:
    mov r2,lr
    sub r2,#9
    lsr r3,r2,#25
    cmp r3,#4
    bne GetterNormal
    mov r3,#1
    tst r2,r3
    bne GetterNormal
    ldrh r3,[r2]
    ldr r2,=0xB530
    cmp r3,r2
    bne GetterNormal
    push {r0-r1,r4-r7,lr}
    mov r4,lr
    sub r4,#9
    lsl r0,r4,#0
    bl DS_Helper_MatchEnfeeble
    cmp r0,#0
    beq GetterMismatch

    ldr r0,[sp,#0]
    bl DS_Helper_OriginalGetter
    lsl r5,r0,#0
    bl DS_Helper_ReadRaw
    lsl r6,r0,#0
    ldr r7,=0x0203A536
    ldrb r7,[r7]
    lsl r0,r5,#0
    add r4,#9
    lsl r3,r4,#0
    bl DS_Helper_OriginalEnfeeble
    str r0,[sp,#0]
    lsl r0,r5,#0
    bl DS_Helper_ReadRaw
    lsl r2,r0,#0
    lsl r0,r5,#0
    lsl r1,r6,#0
    ldr r3,=0x04444444
    lsl r4,r7,#0
    bl DS_Helper_UpdateSources
    ldr r0,[sp,#0]
    add sp,#8
    pop {r4-r7}
    add sp,#4
    pop {r2-r3}

    pop {r4-r5,pc}

GetterMismatch:
    pop {r0-r1,r4-r7}
    pop {r2}
    mov lr,r2
GetterNormal:
    pop {r2-r3}
    b DS_Helper_OriginalGetter
.align 2
.ltorg

.global DS_Helper_OriginalGetter
.type DS_Helper_OriginalGetter, %function
DS_Helper_OriginalGetter:
    cmp r0,#0
    beq OriginalGetterReturn
    ldrb r2,[r0,#11]
    lsr r0,r2,#6
    ldr r1,=DS_GetterTableLiteral
    ldr r1,[r1]
    ldr r1,[r1]
    lsl r0,r0,#2
    ldr r0,[r1,r0]
    mov r1,#0x3F
    and r1,r2
    lsl r1,r1,#3
    add r0,r0,r1
OriginalGetterReturn:
    bx lr
.align 2
.ltorg

.global DS_Helper_MatchEnfeeble
.type DS_Helper_MatchEnfeeble, %function
DS_Helper_MatchEnfeeble:
    push {r4-r6,lr}
    lsl r4,r0,#0
    ldr r1,=0x08000000
    cmp r4,r1
    blo EnfeebleMismatch
    ldr r1,=0x09FFFFB6
    cmp r4,r1
    bhi EnfeebleMismatch
    mov r1,#1
    tst r4,r1
    bne EnfeebleMismatch
    ldrh r0,[r4]
    ldr r1,=0xB530
    cmp r0,r1
    bne EnfeebleMismatch
    ldrh r0,[r4,#2]
    lsr r1,r0,#8
    cmp r1,#0x4B
    bne EnfeebleMismatch
    lsl r0,r0,#24
    lsr r0,r0,#22
    add r1,r4,#6
    mov r2,#3
    bic r1,r2
    add r1,r1,r0
    ldr r2,=0x09FFFFFC
    cmp r1,r2
    bhi EnfeebleMismatch
    ldr r0,[r1]
    ldr r1,=DS_GetEntry
    ldr r1,[r1]
    cmp r0,r1
    bne EnfeebleMismatch
    ldrh r0,[r4,#4]
    lsr r0,r0,#11
    cmp r0,#0x1E
    bne EnfeebleMismatch
    ldrh r0,[r4,#6]
    lsr r0,r0,#11
    cmp r0,#0x1F
    bne EnfeebleMismatch
    add r4,#8
    ldr r5,=EnfeebleWriterSig
    mov r6,#33
EnfeebleMatchLoop:
    ldrh r0,[r4]
    ldrh r1,[r5]
    cmp r0,r1
    bne EnfeebleMismatch
    add r4,#2
    add r5,#2
    sub r6,#1
    bne EnfeebleMatchLoop
    mov r0,#1
    pop {r4-r6,pc}
EnfeebleMismatch:
    mov r0,#0
    pop {r4-r6,pc}
.align 2
.ltorg

.align 2
EnfeebleWriterSig:
.short 0x0004,0x2500,0x5D60,0x210F,0x4001,0x2904,0xD200,0x2104
.short 0x0900,0x2804,0xD200,0x2004,0x0100,0x4308,0x5560,0x3501
.short 0x2D03,0xD3EF,0x7960,0x210F,0x4001,0x2904,0xD203,0x21F0
.short 0x4008,0x3004,0x7160,0x79A0,0x21F0,0x4008,0x3004,0x71A0
.short 0xBD30
.align 2

.global DS_Helper_OriginalEnfeeble
.type DS_Helper_OriginalEnfeeble, %function
DS_Helper_OriginalEnfeeble:
    push {r4-r5,lr}
    bx r3
.align 2
.ltorg

.global DS_Helper_UpdateSources
.type DS_Helper_UpdateSources, %function
DS_Helper_UpdateSources:
    push {r4-r7,lr}
    sub sp,#36
    str r4,[sp,#0]
    str r1,[sp,#4]
    str r2,[sp,#8]
    str r3,[sp,#12]
    bl DS_Helper_ShadowForEntry
    cmp r0,#0
    bne UpdateBegin
    b UpdateReturn
UpdateBegin:
    lsl r7,r0,#0
    bl DS_Helper_MetaForShadow
    str r0,[sp,#16]
    ldr r0,[r0]
    str r0,[sp,#20]
    lsr r0,r0,#28
    lsl r0,r0,#28
    str r0,[sp,#24]
    ldrb r0,[r7,#7]
    str r0,[sp,#28]
    mov r6,#0
UpdateLoop:
    mov r1,#15
    ldr r0,[sp,#4]
    and r0,r1
    ldr r2,[sp,#8]
    and r2,r1
    str r2,[sp,#32]
    ldr r3,[sp,#12]
    and r3,r1
    ldrb r4,[r7,r6]
    ldr r5,[sp,#28]
    lsr r5,r6
    mov r1,#1
    and r5,r1
    ldr r1,[sp,#20]
    lsl r1,r1,#28
    lsr r1,r1,#28
    cmp r1,r0
    beq PriorValid
    mov r4,#0
    mov r5,#0
PriorValid:
    cmp r0,#0
    bne PriorNonzero
    mov r4,#0
    mov r5,#0
PriorNonzero:
    cmp r3,r0
    bhi CandidateStronger
    cmp r2,r0
    bne Invalidate
    cmp r3,#0
    beq StoreWinner
    cmp r3,r0
    blo StoreWinner
    b RecordCandidate
CandidateStronger:
    cmp r2,r3
    bne Invalidate
    mov r4,#0
    mov r5,#0
RecordCandidate:
    ldr r0,[sp,#0]
    cmp r0,#0
    beq StoreWinner
    lsr r1,r0,#8
    cmp r1,#0
    bne RecordSeal
    cmp r4,#0
    bne StoreWinner
    lsl r4,r0,#0
    b StoreWinner
RecordSeal:
    mov r5,#1
    b StoreWinner
Invalidate:
    mov r4,#0
    mov r5,#0
StoreWinner:
    strb r4,[r7,r6]
    mov r0,#1
    lsl r0,r6
    ldr r1,[sp,#28]
    bic r1,r0
    cmp r5,#0
    beq StoreSealMask
    orr r1,r0
StoreSealMask:
    str r1,[sp,#28]
    orr r4,r5
    beq ShiftInputs
    ldr r0,[sp,#32]
    lsl r1,r6,#2
    lsl r0,r1
    ldr r1,[sp,#24]
    orr r1,r0
    str r1,[sp,#24]
ShiftInputs:
    ldr r0,[sp,#4]
    lsr r0,r0,#4
    str r0,[sp,#4]
    ldr r0,[sp,#8]
    lsr r0,r0,#4
    str r0,[sp,#8]
    ldr r0,[sp,#12]
    lsr r0,r0,#4
    str r0,[sp,#12]
    ldr r0,[sp,#20]
    lsr r0,r0,#4
    str r0,[sp,#20]
    add r6,#1
    cmp r6,#7
    blo UpdateLoop
    ldr r0,[sp,#28]
    strb r0,[r7,#7]
    ldr r0,[sp,#16]
    ldr r1,[sp,#24]
    str r1,[r0]
UpdateReturn:
    add sp,#36
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_EntryClearHook
.type DS_EntryClearHook, %function
DS_EntryClearHook:
    push {r4,lr}
    bl DS_Helper_GetEntry
    lsl r4,r0,#0
    bl DS_Helper_ShadowForEntry
    cmp r0,#0
    beq 14f
    mov r1,#0
    str r1,[r0]
    str r1,[r0,#4]
    bl DS_Helper_MetaForShadow
    mov r1,#0
    str r1,[r0]
14:
    lsl r0,r4,#0
    pop {r4,pc}
.align 2
.ltorg

.global DS_EntryDecayHook
.type DS_EntryDecayHook, %function
DS_EntryDecayHook:
    push {r4-r7,lr}
    sub sp,#16
    str r0,[sp,#12]
    bl DS_Helper_GetEntry
    lsl r4,r0,#0
    bl DS_Helper_ReadRaw
    lsl r5,r0,#0
    lsl r0,r4,#0
    bl DS_Helper_ShadowForEntry
    cmp r0,#0
    beq DecayEnd
    lsl r6,r0,#0
    bl DS_Helper_MetaForShadow
    str r0,[sp,#0]
    ldr r0,[r0]
    str r0,[sp,#4]
    lsr r0,r0,#28
    lsl r0,r0,#28
    ldr r1,[sp,#12]
    cmp r1,#0
    beq DecayClearRes
    mov r2,#0x31
    ldrb r1,[r1,r2]
    lsr r1,r1,#4
    cmp r1,#0
    bne DecayKeepRes
DecayClearRes:
    mov r0,#0
DecayKeepRes:
    str r0,[sp,#8]
    mov r7,#0
DecayLoop:
    ldr r0,[sp,#4]
    lsl r0,r0,#28
    lsr r0,r0,#28
    mov r1,#15
    and r1,r5
    cmp r0,r1
    bne DecayClear
    cmp r0,#1
    bls DecayClear
    sub r0,#1
    lsl r1,r7,#2
    lsl r0,r1
    ldr r1,[sp,#8]
    orr r1,r0
    str r1,[sp,#8]
    b DecayNext
DecayClear:
    mov r0,#0
    strb r0,[r6,r7]
    mov r0,#1
    lsl r0,r7
    ldrb r1,[r6,#7]
    bic r1,r0
    strb r1,[r6,#7]
DecayNext:
    ldr r0,[sp,#4]
    lsr r0,r0,#4
    str r0,[sp,#4]
    lsr r5,r5,#4
    add r7,#1
    cmp r7,#7
    blo DecayLoop
    ldr r0,[sp,#0]
    ldr r1,[sp,#8]
    str r1,[r0]
DecayEnd:
    lsl r0,r4,#0
    add sp,#16
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Helper_ClearShadow
.type DS_Helper_ClearShadow, %function
DS_Helper_ClearShadow:
    push {lr}
    bl DS_Helper_ValidRam
    cmp r0,#0
    beq ClearShadowInvalid
    ldr r0,=DS_ShadowBase
    ldr r0,[r0]
    ldr r1,=DS_TableSize
    ldr r1,[r1]
    bl DS_Helper_ClearBytes
    ldr r0,=DS_MetaBase
    ldr r0,[r0]
    ldr r1,=DS_TableSize
    ldr r1,[r1]
    lsr r1,r1,#1
    bl DS_Helper_ClearBytes
ClearShadowInvalid:
    pop {pc}
.align 2
.ltorg

.global DS_Helper_ClearBytes
.type DS_Helper_ClearBytes, %function
DS_Helper_ClearBytes:
    cmp r0,#0
    beq ClearShadowDone
    mov r2,#0
ClearShadowLoop:
    cmp r1,#0
    beq ClearShadowDone
    strb r2,[r0]
    add r0,#1
    sub r1,#1
    b ClearShadowLoop
ClearShadowDone:
    bx lr
.align 2
.ltorg

.global DS_ClearAllHook
.type DS_ClearAllHook, %function
DS_ClearAllHook:
    push {lr}
    bl DS_Helper_ClearShadow
    pop {r3}
    mov lr,r3
    mov r0,#0
    push {r0,lr}
    mov r0,sp
    ldr r1,=DS_DebuffBase
    ldr r1,[r1]
    ldr r3,=DS_ClearContinue
    ldr r3,[r3]
    bx r3
.align 2
.ltorg

.global DS_GetSources
.type DS_GetSources, %function
DS_GetSources:
    push {r4-r6,lr}
    lsl r4,r1,#0
    lsl r5,r2,#0
    cmp r4,#6
    bhi SourceUnknown
    cmp r5,#0
    beq SourceUnknown
    bl DS_Helper_ShadowForEntry
    cmp r0,#0
    beq SourceUnknown
    lsl r6,r0,#0
    bl DS_Helper_MetaForShadow
    ldr r0,[r0]
    lsl r1,r4,#2
    lsr r0,r1
    mov r1,#15
    and r0,r1
    cmp r0,r5
    bne SourceUnknown
    ldrb r1,[r6,r4]
    lsl r0,r1,#8
    cmp r1,#0
    beq SourceSeal
    orr r0,r5
SourceSeal:
    ldrb r1,[r6,#7]
    lsr r1,r4
    mov r2,#1
    tst r1,r2
    beq SourceReturn
    lsl r1,r5,#4
    orr r0,r1
    b SourceReturn
SourceUnknown:
    mov r0,#0
SourceReturn:
    pop {r4-r6,pc}
.align 2
.ltorg

.global DS_SaveLegacyDebuffs
.type DS_SaveLegacyDebuffs, %function
DS_SaveLegacyDebuffs:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r2,r1,#0
    lsl r1,r0,#0
    ldr r0,=DS_EmsDebuffRamLiteral
    ldr r0,[r0]
    ldr r0,[r0]
    ldr r3,=0x080D184D
    bl DS_Helper_CallR3
    lsl r6,r0,#0
    ldr r0,=DS_EmsSaveTableLiteral
    ldr r0,[r0]
    lsl r1,r5,#0
    bl DS_Helper_CheckEmsRegion
    cmp r0,#0
    beq SaveLegacyDone
    add r0,r4,r0
    ldr r1,=DS_TableSize
    ldr r1,[r1]
    lsr r2,r1,#1
    add r1,r1,r2
    add r1,#8
    bl DS_Save
SaveLegacyDone:
    lsl r0,r6,#0
    pop {r4-r6,pc}
.align 2
.ltorg

.global DS_LoadLegacyDebuffs
.type DS_LoadLegacyDebuffs, %function
DS_LoadLegacyDebuffs:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    bl DS_Helper_ClearShadow
    lsl r0,r4,#0
    lsl r2,r5,#0
    ldr r1,=DS_EmsDebuffRamLiteral
    ldr r1,[r1]
    ldr r1,[r1]
    bl DS_Helper_ReadSram
    lsl r6,r0,#0
    ldr r0,=DS_EmsLoadTableLiteral
    ldr r0,[r0]
    lsl r1,r5,#0
    bl DS_Helper_CheckEmsRegion
    cmp r0,#0
    beq LoadLegacyDone
    add r0,r4,r0
    ldr r1,=DS_TableSize
    ldr r1,[r1]
    lsr r2,r1,#1
    add r1,r1,r2
    add r1,#8
    bl DS_Load
LoadLegacyDone:
    lsl r0,r6,#0
    pop {r4-r6,pc}
.align 2
.ltorg

.global DS_Helper_CheckEmsRegion
.type DS_Helper_CheckEmsRegion, %function
DS_Helper_CheckEmsRegion:
    push {r4-r7,lr}
    sub sp,#8
    ldr r2,=DS_EmsEnable
    ldr r2,[r2]
    cmp r2,#0
    beq EmsInvalid
    cmp r0,#0
    beq EmsInvalid
    ldr r4,[r0]
    ldr r0,=0x08000000
    cmp r4,r0
    blo EmsInvalid
    ldr r0,=0x09FFFFF0
    cmp r4,r0
    bhi EmsInvalid
    mov r0,#3
    tst r4,r0
    bne EmsInvalid
    ldr r0,=DS_TableSize
    ldr r3,[r0]
    cmp r1,r3
    bne EmsInvalid
    ldr r0,=DS_EmsDebuffRamLiteral
    ldr r0,[r0]
    ldr r0,[r0]
    ldr r2,=DS_DebuffBase
    ldr r2,[r2]
    cmp r0,r2
    bne EmsInvalid
    ldr r0,=DS_EmsBlockSizeLiteral
    ldr r0,[r0]
    ldrh r0,[r0]
    str r0,[sp,#4]
    cmp r3,r0
    bhi EmsInvalid
    ldr r1,=DS_EmsDebuffOffset
    ldr r1,[r1]
    cmp r1,r0
    bhi EmsInvalid
    str r1,[sp,#0]
    ldr r2,=DS_EmsShadowOffset
    ldr r5,[r2]
    cmp r5,r0
    bhi EmsInvalid
    cmp r5,r1
    bls EmsInvalid
    add r1,r1,r3
    cmp r5,r1
    blo EmsInvalid
    add r6,r5,r3
    lsr r1,r3,#1
    add r6,r6,r1
    add r6,#8
    cmp r6,r0
    bhi EmsInvalid
    mov r7,#0
    mov r2,#64
EmsScanLoop:
    cmp r2,#0
    beq EmsInvalid
    sub r2,#1
    ldr r0,=0x09FFFFF0
    cmp r4,r0
    bhi EmsInvalid
    ldrh r0,[r4]
    ldr r1,=0xFFFF
    cmp r0,r1
    beq EmsScanDone
    ldrh r1,[r4,#2]
    cmp r1,#0
    beq EmsScanNext
    ldr r3,[sp,#0]
    cmp r0,r3
    bne EmsCheckOverlap
    ldr r3,=DS_TableSize
    ldr r3,[r3]
    cmp r1,r3
    bne EmsInvalid
    mov r7,#1
EmsCheckOverlap:
    add r1,r0,r1
    ldr r3,[sp,#4]
    cmp r1,r3
    bhi EmsInvalid
    cmp r0,r6
    bhs EmsScanNext
    cmp r1,r5
    bhi EmsInvalid
EmsScanNext:
    add r4,#16
    b EmsScanLoop
EmsScanDone:
    cmp r7,#0
    beq EmsInvalid
    ldr r0,[sp,#0]
    sub r0,r5,r0
    b EmsReturn
EmsInvalid:
    mov r0,#0
EmsReturn:
    add sp,#8
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Save
.type DS_Save, %function
DS_Save:
    push {r4-r7,lr}
    sub sp,#16
    lsl r4,r0,#0
    ldr r6,=DS_TableSize
    ldr r6,[r6]
    lsr r2,r6,#1
    add r0,r6,r2
    add r0,#8
    cmp r1,r0
    bne SaveDone
    bl DS_Helper_ValidRam
    cmp r0,#0
    beq SaveDone
    ldr r7,=DS_ShadowBase
    ldr r7,[r7]
    cmp r7,#0
    beq SaveDone
    ldr r5,=DS_MetaBase
    ldr r5,[r5]
    cmp r5,#0
    beq SaveDone
    lsl r0,r7,#0
    lsl r1,r6,#0
    bl DS_Helper_Checksum
    str r0,[sp,#8]
    lsl r0,r5,#0
    lsr r1,r6,#1
    bl DS_Helper_Checksum
    ldr r1,[sp,#8]
    eor r0,r1
    str r0,[sp,#4]
    ldr r0,=0x32535344
    str r0,[sp]
    mov r0,sp
    lsl r1,r4,#0
    mov r2,#8
    ldr r3,=0x080D184D
    bl DS_Helper_CallR3
    lsl r0,r7,#0
    lsl r1,r4,#0
    add r1,#8
    lsl r2,r6,#0
    ldr r3,=0x080D184D
    bl DS_Helper_CallR3
    lsl r0,r5,#0
    add r1,r4,r6
    add r1,#8
    lsr r2,r6,#1
    ldr r3,=0x080D184D
    bl DS_Helper_CallR3
SaveDone:
    add sp,#16
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Load
.type DS_Load, %function
DS_Load:
    push {r4-r7,lr}
    sub sp,#16
    lsl r4,r0,#0
    ldr r6,=DS_TableSize
    ldr r6,[r6]
    lsr r2,r6,#1
    add r0,r6,r2
    add r0,#8
    cmp r1,r0
    bne LoadInvalid
    bl DS_Helper_ValidRam
    cmp r0,#0
    beq LoadInvalid
    ldr r7,=DS_ShadowBase
    ldr r7,[r7]
    cmp r7,#0
    beq LoadInvalid
    ldr r5,=DS_MetaBase
    ldr r5,[r5]
    cmp r5,#0
    beq LoadInvalid
    lsl r0,r4,#0
    mov r1,sp
    mov r2,#8
    bl DS_Helper_ReadSram
    ldr r0,[sp]
    ldr r1,=0x32535344
    cmp r0,r1
    bne LoadInvalid
    lsl r0,r4,#0
    add r0,#8
    lsl r1,r7,#0
    lsl r2,r6,#0
    bl DS_Helper_ReadSram
    add r0,r4,r6
    add r0,#8
    lsl r1,r5,#0
    lsr r2,r6,#1
    bl DS_Helper_ReadSram
    lsl r0,r7,#0
    lsl r1,r6,#0
    bl DS_Helper_Checksum
    str r0,[sp,#8]
    lsl r0,r5,#0
    lsr r1,r6,#1
    bl DS_Helper_Checksum
    ldr r1,[sp,#8]
    eor r0,r1
    ldr r1,[sp,#4]
    cmp r0,r1
    beq LoadDone
LoadInvalid:
    bl DS_Helper_ClearShadow
LoadDone:
    add sp,#16
    pop {r4-r7,pc}
.align 2
.ltorg

.global DS_Helper_ReadSram
.type DS_Helper_ReadSram, %function
DS_Helper_ReadSram:
    ldr r3,=0x030067A0
    ldr r3,[r3]
    bx r3
.align 2
.ltorg

.global DS_Helper_Checksum
.type DS_Helper_Checksum, %function
DS_Helper_Checksum:
    push {r4,lr}
    mov r2,#0
    mov r4,#5
ChecksumLoop:
    cmp r1,#0
    beq ChecksumDone
    ldrb r3,[r0]
    ror r2,r4
    add r2,r2,r3
    add r0,#1
    sub r1,#1
    b ChecksumLoop
ChecksumDone:
    lsl r0,r2,#0
    pop {r4,pc}
.align 2
.ltorg

.global DS_Helper_CallR3
.type DS_Helper_CallR3, %function
DS_Helper_CallR3:
    bx r3
.align 2
.ltorg

.global DS_DebuffBase
.global DS_TableSize
.global DS_ShadowBase
.global DS_MetaBase
.global DS_GetEntry
.global DS_WeaponOldContinue
.global DS_WeaponNewContinue
.global DS_SealContinue
.global DS_GetterTableLiteral
.global DS_ClearContinue
.global DS_WeaponOldItemLiteral
.global DS_WeaponNewItemLiteral
.global DS_WeaponOldTableLiteral
.global DS_WeaponNewTableLiteral

.global DS_EmsEnable
.global DS_EmsDebuffRamLiteral
.global DS_EmsSaveTableLiteral
.global DS_EmsLoadTableLiteral
.global DS_EmsDebuffOffset
.global DS_EmsShadowOffset
.global DS_EmsBlockSizeLiteral
