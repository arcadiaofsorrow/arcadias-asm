.thumb

.equ GetItemType, 0x08017549
.equ GetItemAttributes, 0x0801756D
.equ CanUnitUseItem, 0x08028871
.equ gActiveUnit, 0x03004E50
.equ GetItemData, 0x080177B1
.equ GetItemUseEffect, 0x0801773D
.equ VanillaBaseHeal, 0x08016FC1
.equ VanillaAddStat, 0x08016FF9
.equ ProcFind, 0x08002E9D
.equ StaffContext, 0x57534354
.equ gActionData, 0x0203A958
.equ gBattleStats, 0x0203A4D4
.equ gBattleActor, 0x0203A4EC
.equ gBattleTarget, 0x0203A56C
.equ SpellAssocPointer, 0x08078240
.equ gBanimIdx, 0x0203E182
.equ gpEkrBattleUnitLeft, 0x0203E188
.equ gBanimValid, 0x0203E1CC

.align 2

.global WSTAFF_StaffCommandTypeHook
WSTAFF_StaffCommandTypeHook:
    mov  r0, r4
    bl   .LMenu_IsStaffMenuItem
    ldr  r3, =0x08023A81
    cmp  r0, #1
    bx   r3

.align 2
.global WSTAFF_ItemUseTypeHook
.thumb_func
WSTAFF_ItemUseTypeHook:
    mov  r0, r4
    bl   .LMenu_IsStaffMenuItem
    ldr  r3, =0x080236A1
    cmp  r0, #1
    bx   r3

.align 2
.global WSTAFF_StaffItemSelect
WSTAFF_StaffItemSelect:
    push {r4-r5, lr}
    cmp  r1, #4
    bhi  .LMenu_Hidden
    ldr  r5, =gActiveUnit
    ldr  r5, [r5]
    cmp  r5, #0
    beq  .LMenu_Hidden
    lsl  r1, r1, #1
    mov  r0, r5
    add  r0, #0x1E
    ldrh r4, [r0, r1]
    mov  r0, r4
    bl   .LMenu_IsStaffMenuItem
    cmp  r0, #0
    beq  .LMenu_Hidden

    mov  r0, r5
    mov  r1, r4
    ldr  r3, =CanUnitUseItem
    bl   .LMenu_CallR3
    lsl  r0, r0, #24
    beq  .LMenu_Hidden
    mov  r0, #1
    pop  {r4-r5, pc}
.LMenu_Hidden:
    mov  r0, #3
    pop  {r4-r5, pc}

.LMenu_IsStaffMenuItem:
    push {r4, lr}
    lsl  r1, r0, #24
    beq  .LMenu_NotStaff
    mov  r4, r0
    ldr  r3, =GetItemType
    bl   .LMenu_CallR3
    cmp  r0, #4
    beq  .LMenu_IsStaff
    cmp  r0, #7
    bhi  .LMenu_NotStaff
    mov  r0, r4
    ldr  r3, =GetItemAttributes
    bl   .LMenu_CallR3
    mov  r1, #4
    tst  r0, r1
    beq  .LMenu_NotStaff
.LMenu_IsStaff:
    mov  r0, #1
    pop  {r4, pc}
.LMenu_NotStaff:
    mov  r0, #0
    pop  {r4, pc}

.LMenu_CallR3:
    bx   r3
.ltorg
.align 2

.align 2

.global WSTAFF_GetItemUseEffect
WSTAFF_GetItemUseEffect:
    push {r2, r4-r6, lr}
    mov  r4, r0
    bl   .LEffect_GetData
    mov  r5, r0
    ldrb r6, [r5, #0x1E]
    mov  r0, r4
    mov  r1, r5
    bl   .LEffect_FindStaffEntry
    cmp  r0, #0
    beq  .LEffect_DefaultEffect

    ldrb r0, [r0, #1]
    cmp  r0, #1
    blo  .LEffect_DefaultEffect
    cmp  r0, #0x50
    bls  .LEffect_EffectReturn
    cmp  r0, #0x37
    beq  .LEffect_EffectReturn
.LEffect_DefaultEffect:
    mov  r0, r6
.LEffect_EffectReturn:
    pop  {r2, r4-r6, pc}

.align 2
.global WSTAFF_GetItemEPV
WSTAFF_GetItemEPV:
    push {r2, r4-r6, lr}
    mov  r4, r0
    bl   .LEffect_GetData
    mov  r5, r0
    mov  r1, #0x22
    ldrb r6, [r5, r1]
    mov  r0, r4
    mov  r1, r5
    bl   .LEffect_FindStaffEntry
    cmp  r0, #0
    beq  .LEffect_DefaultEPV

    ldrb r1, [r0, #1]
    cmp  r1, #7
    beq  .LEffect_Silence
    cmp  r1, #8
    beq  .LEffect_Sleep
    cmp  r1, #9
    bne  .LEffect_DefaultEPV
    mov  r1, #4
    b    .LEffect_Duration
.LEffect_Silence:
    mov  r1, #3
    b    .LEffect_Duration
.LEffect_Sleep:
    mov  r1, #2
.LEffect_Duration:
    ldrb r2, [r0, #3]
    cmp  r2, #1
    blo  .LEffect_DefaultDuration
    cmp  r2, #15
    bls  .LEffect_PackStatus
.LEffect_DefaultDuration:
    mov  r2, #5
.LEffect_PackStatus:
    lsl  r2, r2, #4
    orr  r1, r2
    mov  r0, r1
    pop  {r2, r4-r6, pc}
.LEffect_DefaultEPV:
    mov  r0, r6
    pop  {r2, r4-r6, pc}

.align 2
.global WSTAFF_GetItemHealAmount
.thumb_func
WSTAFF_GetItemHealAmount:
    push {r4, lr}
    push {r5-r6}
    mov  r5, r0
    mov  r6, r1
    mov  r0, r6
    bl   .LEffect_GetData
    mov  r1, r0
    ldr  r0, [r1, #8]
    mov  r2, #4
    tst  r0, r2
    beq  .LEffect_Vanilla

    ldrb r4, [r1, #7]
    cmp  r4, #7
    bhi  .LEffect_Vanilla
    mov  r0, r6
    bl   .LEffect_FindEntry
    cmp  r0, #0
    beq  .LEffect_Auto

    ldrb r1, [r0, #2]
    cmp  r1, #1
    blo  .LEffect_CheckEffect
    cmp  r1, #81
    bhi  .LEffect_CheckEffect
    sub  r1, #1
    mov  r4, r1
    b    .LEffect_Heal

.LEffect_CheckEffect:
    ldrb r0, [r0, #1]
    cmp  r0, #1
    blo  .LEffect_Auto
    cmp  r0, #5
    bls  .LEffect_MapHeal

.LEffect_Auto:
    cmp  r4, #4
    beq  .LEffect_Vanilla
    mov  r0, r6
    ldr  r3, =GetItemUseEffect
    bl   .LEffect_CallR3
    cmp  r0, #1
    blo  .LEffect_Vanilla
    cmp  r0, #5
    bhi  .LEffect_Vanilla

.LEffect_MapHeal:
    mov  r4, #10
    cmp  r0, #2
    bne  .LEffect_Recover
    mov  r4, #20
    b    .LEffect_Heal
.LEffect_Recover:
    cmp  r0, #3
    bne  .LEffect_Heal
    mov  r4, #80
.LEffect_Heal:
    ldr  r0, =VanillaAddStat
    b    .LEffect_HealReturn

.LEffect_Vanilla:
    mov  r4, #0
    ldr  r0, =VanillaBaseHeal
.LEffect_HealReturn:
    mov  r3, r5
    mov  r2, r6
    pop  {r5-r6}
    bx   r0

.LEffect_GetData:
    mov  r1, #0xFF
    and  r0, r1
    ldr  r3, =GetItemData
    bx   r3

.LEffect_FindStaffEntry:
    ldr  r2, [r1, #8]
    mov  r3, #4
    tst  r2, r3
    beq  .LEffect_NoStaff
    ldrb r2, [r1, #7]
    cmp  r2, #7
    bhi  .LEffect_NoStaff
    b    .LEffect_FindEntry
.LEffect_NoStaff:
    mov  r0, #0
    bx   lr

.LEffect_FindEntry:
    push {r4}
    mov  r2, #0xFF
    and  r0, r2
    beq  .LEffect_NotFound
    ldr  r1, .LEffect_TablePointer
    ldr  r4, =0xFFFFFF00
    mov  r3, #255
.LEffect_FindLoop:
    ldr  r2, [r1]
    cmp  r2, r4
    beq  .LEffect_NotFound
    ldrb r2, [r1]
    cmp  r2, r0
    beq  .LEffect_Found
    add  r1, #8
    sub  r3, #1
    bne  .LEffect_FindLoop
.LEffect_NotFound:
    mov  r0, #0
    pop  {r4}
    bx   lr
.LEffect_Found:
    mov  r0, r1
    pop  {r4}
    bx   lr

.align 2
.global WSTAFF_GetItemMinRange
.thumb_func
WSTAFF_GetItemMinRange:
    push {r2, r4-r6, lr}
    mov  r6, #0
    b    .LEffect_Range

.align 2
.global WSTAFF_GetItemMaxRange
WSTAFF_GetItemMaxRange:
    push {r2, r4-r6, lr}
    mov  r6, #1

.LEffect_Range:
    mov  r4, r0
    bl   .LEffect_GetData
    mov  r5, r0
    ldr  r1, [r5, #8]
    mov  r2, #1
    tst  r1, r2
    bne  .LEffect_VanillaRange
    mov  r0, r4
    mov  r1, r5
    bl   .LEffect_FindStaffEntry
    cmp  r0, #0
    beq  .LEffect_VanillaRange
    ldrb r1, [r0, #5]
    cmp  r1, #255
    beq  .LEffect_HalfMagic
    cmp  r1, #1
    blo  .LEffect_VanillaRange
    cmp  r1, #15
    bhi  .LEffect_VanillaRange
    cmp  r6, #1
    beq  .LEffect_Maximum
    ldrb r0, [r0, #4]
    cmp  r0, #1
    bhs  .LEffect_CheckMinimum
    mov  r0, #1
.LEffect_CheckMinimum:
    cmp  r0, r1
    bls  .LEffect_RangeReturn
.LEffect_Maximum:
    mov  r0, r1
    b    .LEffect_RangeReturn
.LEffect_HalfMagic:
    mov  r0, #1
    sub  r0, r6
    b    .LEffect_RangeReturn
.LEffect_VanillaRange:
    ldrb r0, [r5, #0x19]
    cmp  r6, #1
    beq  .LEffect_VanillaMaximum
    lsr  r0, r0, #4
    b    .LEffect_RangeReturn
.LEffect_VanillaMaximum:
    mov  r1, #15
    and  r0, r1
.LEffect_RangeReturn:
    pop  {r2, r4-r6, pc}

.LEffect_CallR3:
    bx   r3
.ltorg
.align 2

.ascii "WS15CONF"
.LEffect_TablePointer:
    .word WSTAFF_ConfigTable

.align 2
.global WSTAFF_ConfigTable
WSTAFF_ConfigTable:
    .word 0xFFFFFF00, 0xFFFFFFFF

.align 2

.global WSTAFF_DualMinRange
WSTAFF_DualMinRange:
    push {r2-r6, lr}
    mov r6, #0
    b .LRange_Range

.align 2
.global WSTAFF_DualMaxRange
WSTAFF_DualMaxRange:
    push {r2-r6, lr}
    mov r6, #1

.LRange_Range:
    mov r4, r0
    mov r1, #0xFF
    and r0, r1
    beq .LRange_ReturnZero
    ldr r3, =GetItemData
    bl .LRange_CallR3
    mov r5, r0

    ldr r1, [r5, #8]
    mov r2, #4
    tst r1, r2
    beq .LRange_VanillaRange
    ldrb r0, [r5, #7]
    cmp r0, #7
    bhi .LRange_VanillaRange

    mov r2, #1
    tst r1, r2
    beq .LRange_FindRange
    mov r0, r11
    ldr r1, =StaffContext
    cmp r0, r1
    beq .LRange_FindRange

    ldr r0, [sp, #20]
    ldr r1, =0x08016CCC
    ldr r1, [r1]
    add r1, #10
    cmp r0, r1
    beq .LRange_CheckMenu
    add r1, #10
    cmp r0, r1
    bne .LRange_VanillaRange
.LRange_CheckMenu:
    ldr r0, =0x0804ED20
    ldr r0, [r0]
    ldr r3, =ProcFind
    bl .LRange_CallR3
    cmp r0, #0
    beq .LRange_VanillaRange
    ldr r0, [r0, #0x30]
    ldr r1, =0x08023B1C
    ldr r1, [r1]
    cmp r0, r1
    bne .LRange_VanillaRange

.LRange_FindRange:
    mov r0, r4
    bl .LRange_FindEntry
    cmp r0, #0
    beq .LRange_VanillaRange
    ldrb r1, [r0, #5]
    cmp r1, #255
    beq .LRange_HalfMagic
    cmp r1, #1
    blo .LRange_VanillaRange
    cmp r1, #15
    bhi .LRange_VanillaRange
    cmp r6, #1
    beq .LRange_Maximum
    ldrb r0, [r0, #4]
    cmp r0, #1
    bhs .LRange_CheckMinimum
    mov r0, #1
.LRange_CheckMinimum:
    cmp r0, r1
    bls .LRange_Return
.LRange_Maximum:
    mov r0, r1
    b .LRange_Return
.LRange_HalfMagic:
    mov r0, #1
    sub r0, r6
    b .LRange_Return
.LRange_VanillaRange:
    ldrb r0, [r5, #0x19]
    cmp r6, #1
    beq .LRange_VanillaMaximum
    lsr r0, r0, #4
    b .LRange_Return
.LRange_VanillaMaximum:
    mov r1, #15
    and r0, r1
    b .LRange_Return
.LRange_ReturnZero:
    mov r0, #0
.LRange_Return:
    pop {r2-r6, pc}

.LRange_FindEntry:
    push {r4-r6, lr}
    mov r6, #0xFF
    and r6, r0
    beq .LRange_NotFound
    ldr r0, =0x08017740
    ldr r0, [r0]
    lsr r0, r0, #1
    lsl r0, r0, #1
    ldr r1, =0x35315357
    ldr r2, =0x464E4F43
    mov r3, #128
.LRange_FindMarker:
    ldr r4, [r0]
    cmp r4, r1
    bne .LRange_NextMarker
    ldr r4, [r0, #4]
    cmp r4, r2
    beq .LRange_Table
.LRange_NextMarker:
    add r0, #4
    sub r3, #1
    bne .LRange_FindMarker
    b .LRange_NotFound
.LRange_Table:
    ldr r1, [r0, #8]
    ldr r4, =0xFFFFFF00
    mov r3, #255
.LRange_FindLoop:
    ldr r2, [r1]
    cmp r2, r4
    beq .LRange_NotFound
    ldrb r2, [r1]
    cmp r2, r6
    beq .LRange_Found
    add r1, #8
    sub r3, #1
    bne .LRange_FindLoop
.LRange_NotFound:
    mov r0, #0
    pop {r4-r6, pc}
.LRange_Found:
    mov r0, r1
    pop {r4-r6, pc}

.align 2
.global WSTAFF_DualUsability
WSTAFF_DualUsability:
    adr r3, .LRange_OldUsability
    add r3, #1
    b .LRange_Context

.align 2
.global WSTAFF_DualTargeting
.thumb_func
WSTAFF_DualTargeting:
    adr r3, .LRange_OldTargeting
    add r3, #1
    b .LRange_Context

.align 2
.global WSTAFF_DualCommandRange
WSTAFF_DualCommandRange:
    adr r3, .LRange_OldCommandRange
    add r3, #1
    b .LRange_Context

.align 2
.global WSTAFF_DualItemHover
WSTAFF_DualItemHover:
    adr r3, .LRange_OldItemHover
    add r3, #1
    b .LRange_Context

.align 2
.global WSTAFF_DualMovementRange
WSTAFF_DualMovementRange:
    adr r3, .LRange_OldMovementRange
    add r3, #1
    b .LRange_Context

.align 2
.global WSTAFF_DualFortify
WSTAFF_DualFortify:
    adr r3, .LRange_OldFortify
    add r3, #1
    b .LRange_Context

.align 2
.global WSTAFF_DualStaffAI
WSTAFF_DualStaffAI:
    adr r3, .LRange_OldStaffAI
    add r3, #1

.LRange_Context:
    push {r4, lr}
    mov r4, r11
    push {r4}
    ldr r4, =StaffContext
    mov r11, r4
    bl .LRange_CallR3
    pop {r4}
    mov r11, r4
    pop {r4, pc}

.align 2
.LRange_OldUsability:
    push {r4-r5, lr}
    mov r4, r0
    mov r5, r1
    mov r0, r5
    ldr r3, =0x08028879
    bx r3

.align 2
.LRange_OldTargeting:
    push {r4-r5, lr}
    mov r5, r0
    mov r4, r1
    ldr r3, =0x0804E885
    bl .LRange_CallR3
    ldr r3, =0x08028E6B
    bx r3

.align 2
.LRange_OldCommandRange:
    push {r4-r6, lr}
    ldr r5, =0x03004E50
    ldr r0, =0x0202E4E0
    ldr r0, [r0]
    ldr r3, =0x08023B45
    bx r3

.align 2
.LRange_OldItemHover:
    push {r4-r6, lr}
    mov r4, r1
    ldr r5, =0x03004E50
    add r4, #0x3C
    ldr r3, =0x08023C1D
    bx r3

.align 2
.LRange_OldMovementRange:
    push {lr}
    mov r1, #0
    ldr r2, =0x080167A5
    ldr r3, =0x0801ACF0
    ldr r3, [r3]
    ldr r4, =0x0801ACE1
    bx r4

.align 2
.LRange_OldFortify:
    push {r4-r7, lr}
    mov r7, r0
    ldr r4, =0x0203A958
    ldrb r0, [r4, #0xC]
    ldr r3, =0x0802F15D
    bx r3

.align 2
.LRange_OldStaffAI:
    push {r4-r7, lr}
    mov r7, r8
    push {r7}
    mov r7, r0
    ldr r3, =0x0803FA49
    bx r3

.LRange_CallR3:
    bx r3
.ltorg
.align 2

.align 2

.global WSTAFF_StaffSpellAssoc
WSTAFF_StaffSpellAssoc:
    push {r4, lr}
    bl .LAnim_AnimationItem
    lsl r0, r0, #16
    lsr r0, r0, #16
    ldr r4, =SpellAssocPointer
    ldr r4, [r4]
    ldr r3, =0x0807821D
    bx r3

.align 2
.global WSTAFF_StaffSpellId
WSTAFF_StaffSpellId:
    push {r4, lr}
    lsl r0, r0, #16
    lsr r4, r0, #16
    push {r1}
    mov r0, r1
    bl .LAnim_WeaponStaffMode
    cmp r0, #1
    pop {r0}
    beq .LAnim_AttackSpell
    bl .LAnim_AnimationItem
    cmp r1, #0
    beq .LAnim_SpellResume
.LAnim_AttackSpell:
    push {r0}
    ldr r0, =gBattleActor
    add r0, #0x7E
    ldrb r0, [r0]
    cmp r0, #0
    beq .LAnim_SpellPop
    ldr r0, =gBattleTarget
    ldr r0, [r0, #4]
    cmp r0, #0
    beq .LAnim_SpellPop
    ldrb r0, [r0, #4]
    cmp r0, #0x3C
    bne .LAnim_SpellPop
    ldr r0, =gBattleActor
    add r0, #0x4A
    ldrh r0, [r0]
    ldr r3, =GetItemUseEffect
    bl .LAnim_CallR3
    cmp r0, #7
    blo .LAnim_SpellPop
    cmp r0, #9
    bhi .LAnim_SpellPop
    pop {r1}
    mov r0, #2
    neg r0, r0
    pop {r4, pc}
.LAnim_SpellPop:
    pop {r0}
.LAnim_SpellResume:
    mov r1, r0
    lsl r1, r1, #16
    ldr r3, =0x08058001
    bx r3

.align 2
.global WSTAFF_StaffClassAnim
WSTAFF_StaffClassAnim:
    ldr r3, =gBattleActor
    cmp r0, r3
    bne .LAnim_ClassResume
    mov r0, r2
    bl .LAnim_ClassStaffItem
    mov r2, r0
    cmp r1, #0
    beq .LAnim_ClassResume
    cmp r4, #0
    beq .LAnim_ClassResume
    mov r8, r2
    mov r0, #0
    mov r10, r0
    mov r2, #4
    ldr r3, =0x08058899
    bx r3
.LAnim_ClassResume:
    lsl r2, r2, #16
    lsr r2, r2, #16
    mov r8, r2
    mov r0, #0
    ldr r3, =0x08058861
    bx r3

.align 2
.global WSTAFF_StaffClassAnimUnique
WSTAFF_StaffClassAnimUnique:
    lsr r2, r2, #16
    ldr r3, =gBattleActor
    cmp r5, r3
    bne .LAnim_UniqueResume
    mov r0, r2
    bl .LAnim_ClassStaffItem
    mov r2, r0
    cmp r1, #0
    beq .LAnim_UniqueResume
    cmp r4, #0
    beq .LAnim_UniqueResume
    mov r8, r2
    mov r0, #0
    mov r10, r0
    mov r3, #4
    ldr r2, =0x08057D01
    bx r2
.LAnim_UniqueResume:
    mov r8, r2
    mov r0, #0
    mov r10, r0
    ldr r3, =0x08057CC9
    bx r3

.align 2
.global WSTAFF_ForceMapIfNoStaffAnim
WSTAFF_ForceMapIfNoStaffAnim:
    push {r0-r2}
    ldr r0, =gBattleActor
    add r0, #0x4A
    ldrh r0, [r0]
    bl .LAnim_WeaponStaffMode
    cmp r0, #0
    beq .LAnim_MapResume
    cmp r0, #2
    beq .LAnim_ForceMap
    cmp r0, #1
    bne .LAnim_CheckCaster
    ldr r1, =gBanimValid
    ldrh r0, [r1]
    cmp r0, #1
    bne .LAnim_ForceMap
    ldrh r0, [r1, #2]
    cmp r0, #1
    bne .LAnim_ForceMap
.LAnim_CheckCaster:
    ldr r0, =gBattleActor
    ldr r1, =gpEkrBattleUnitLeft
    ldr r2, [r1]
    cmp r2, r0
    beq .LAnim_LeftActor
    ldr r2, [r1, #4]
    cmp r2, r0
    bne .LAnim_MapResume
    ldr r1, =gBanimIdx
    ldrh r0, [r1, #2]
    b .LAnim_CheckIndex
.LAnim_LeftActor:
    ldr r1, =gBanimIdx
    ldrh r0, [r1]
.LAnim_CheckIndex:
    ldr r1, =0xFFFF
    cmp r0, r1
    bne .LAnim_MapResume
.LAnim_ForceMap:
    pop {r0-r2}
    ldr r3, =0x08057C73
    bx r3
.LAnim_MapResume:
    pop {r0-r2}
    cmp r5, #1
    beq .LAnim_MapSkip
    mov r7, r9
    ldr r0, [r7, #4]
    ldr r3, =0x08057BB5
    bx r3
.LAnim_MapSkip:
    ldr r3, =0x08057BD7
    bx r3

.LAnim_ClassStaffItem:
    push {r4, lr}
    lsl r0, r0, #16
    lsr r4, r0, #16
    mov r0, r4
    bl .LAnim_WeaponStaffMode
    cmp r0, #0
    beq .LAnim_ClassAttack
    cmp r0, #1
    beq .LAnim_ClassAttack
    mov r0, r4
    bl .LAnim_AnimationItem
    cmp r2, #0
    beq .LAnim_ClassOriginal
    cmp r0, r4
    bne .LAnim_Casting
    ldr r1, =gBattleActor
    add r1, #0x4C
    ldrb r2, [r1]
    mov r3, #1
    tst r2, r3
    beq .LAnim_Casting
    ldr r3, =GetItemType
    bl .LAnim_CallR3
    cmp r0, #4
    beq .LAnim_ActualStaff
    mov r0, #0
    b .LAnim_Casting
.LAnim_ActualStaff:
    mov r0, r4
.LAnim_Casting:
    mov r1, #1
    pop {r4, pc}
.LAnim_ClassAttack:
    mov r0, r4
.LAnim_ClassOriginal:
    mov r1, #0
    pop {r4, pc}

.LAnim_WeaponStaffMode:
    push {r4-r6, lr}
    mov r4, r0
    bl .LAnim_StaffContext
    cmp r0, #0
    beq .LAnim_ModeReturn
    mov r0, r4
    ldr r3, =GetItemType
    bl .LAnim_CallR3
    cmp r0, #4
    beq .LAnim_ModeStaff
    cmp r0, #7
    bhi .LAnim_ModeStaff
    ldr r4, =gBattleActor
    mov r0, r4
    add r0, #0x7E
    ldrb r0, [r0]
    cmp r0, #0
    beq .LAnim_ModeMap
    ldr r5, =gBattleTarget
    ldrb r0, [r4, #0x10]
    ldrb r1, [r5, #0x10]
    cmp r0, #0x80
    bhs .LAnim_ModeMap
    cmp r1, #0x80
    bhs .LAnim_ModeMap
    sub r0, r0, r1
    bpl .LAnim_XDistance
    neg r0, r0
.LAnim_XDistance:
    mov r6, r0
    ldrb r0, [r4, #0x11]
    ldrb r1, [r5, #0x11]
    cmp r0, #0x80
    bhs .LAnim_ModeMap
    cmp r1, #0x80
    bhs .LAnim_ModeMap
    sub r0, r0, r1
    bpl .LAnim_YDistance
    neg r0, r0
.LAnim_YDistance:
    add r0, r0, r6
    cmp r0, #1
    blo .LAnim_ModeMap
    cmp r0, #3
    bhi .LAnim_ModeMap
    mov r6, r0
    mov r0, r4
    add r0, #0x4A
    ldrb r0, [r0]
    cmp r0, #0
    beq .LAnim_ModeMap
    ldr r3, =GetItemData
    bl .LAnim_CallR3
    cmp r0, #0
    beq .LAnim_ModeMap
    ldrb r1, [r0, #0x19]
    lsr r0, r1, #4
    cmp r0, #0
    beq .LAnim_ModeMap
    cmp r6, r0
    blo .LAnim_ModeMap
    mov r0, #15
    and r1, r0
    cmp r6, r1
    bhi .LAnim_ModeMap
    mov r0, #1
    b .LAnim_ModeReturn
.LAnim_ModeMap:
    mov r0, #2
    b .LAnim_ModeReturn
.LAnim_ModeStaff:
    mov r0, #3
.LAnim_ModeReturn:
    pop {r4-r6, pc}

.LAnim_StaffContext:
    mov r1, #0xFF
    and r1, r0
    beq .LAnim_NotStaff
    ldr r2, =gActionData
    ldrb r3, [r2, #0x11]
    cmp r3, #3
    bne .LAnim_NotStaff
    ldrb r3, [r2, #0x0C]
    ldr r2, =gBattleActor
    ldrb r0, [r2, #0x0B]
    cmp r0, r3
    bne .LAnim_NotStaff
    ldr r0, =gBattleStats
    ldrh r0, [r0]
    mov r3, #0x80
    bic r0, r3
    bne .LAnim_NotStaff
    add r2, #0x4A
    ldrb r0, [r2]
    cmp r0, r1
    bne .LAnim_NotStaff
    ldrb r0, [r2, #2]
    mov r3, #4
    tst r0, r3
    beq .LAnim_NotStaff
    mov r0, #1
    bx lr
.LAnim_NotStaff:
    mov r0, #0
    bx lr

.LAnim_AnimationItem:
    push {r4-r7, lr}
    mov r4, r0
    bl .LAnim_StaffContext
    cmp r0, #0
    beq .LAnim_Original
    mov r5, #0xFF
    and r5, r4
    ldr r6, =gBattleActor

    ldr r0, =0x08017740
    ldr r0, [r0]
    lsr r0, r0, #1
    lsl r0, r0, #1
    ldr r1, =0x35315357
    ldr r2, .LAnim_MarkerTail
    mov r3, #128
.LAnim_FindMarker:
    ldr r7, [r0]
    cmp r7, r1
    bne .LAnim_NextMarker
    ldr r7, [r0, #4]
    cmp r7, r2
    beq .LAnim_FindTable
.LAnim_NextMarker:
    add r0, #4
    sub r3, #1
    bne .LAnim_FindMarker
    b .LAnim_OriginalStaff
.LAnim_FindTable:
    ldr r1, [r0, #8]
    ldr r7, =0xFFFFFF00
    mov r3, #255
.LAnim_FindRow:
    ldr r2, [r1]
    cmp r2, r7
    beq .LAnim_OriginalStaff
    ldrb r2, [r1]
    cmp r2, r5
    beq .LAnim_FoundRow
    add r1, #8
    sub r3, #1
    bne .LAnim_FindRow
    b .LAnim_OriginalStaff
.LAnim_FoundRow:
    ldrb r5, [r1, #6]
    cmp r5, #0
    beq .LAnim_OriginalStaff

    ldr r1, =SpellAssocPointer
    ldr r1, [r1]
    mov r3, #1
    lsl r3, r3, #8
    ldr r7, =0xFFFF
.LAnim_FindDonor:
    ldrh r2, [r1]
    cmp r2, r7
    beq .LAnim_OriginalStaff
    cmp r2, r5
    beq .LAnim_FoundDonor
    add r1, #16
    sub r3, #1
    bne .LAnim_FindDonor
    b .LAnim_OriginalStaff
.LAnim_FoundDonor:
    ldrb r2, [r1, #2]
    cmp r2, #1
    beq .LAnim_Apply
    cmp r2, #2
    bne .LAnim_OriginalStaff
    mov r1, r6
    add r1, #0x7E
    ldrb r1, [r1]
    cmp r1, #0
    beq .LAnim_OriginalStaff
.LAnim_Apply:
    lsr r0, r4, #8
    lsl r0, r0, #8
    orr r0, r5
    mov r1, #1
    mov r2, #1
    pop {r4-r7, pc}
.LAnim_OriginalStaff:
    mov r0, r4
    mov r1, #0
    mov r2, #1
    pop {r4-r7, pc}
.LAnim_Original:
    mov r0, r4
    mov r1, #0
    mov r2, #0
    pop {r4-r7, pc}

.LAnim_CallR3:
    bx r3
.ltorg
.align 2
.LAnim_MarkerTail:
    .word 0x464E4F43
.align 2
