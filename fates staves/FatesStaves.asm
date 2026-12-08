.thumb
.align 2

.equ GetUnit,           0x08019431
.equ GetDebuffs,        0x08B3DC39
.equ StaffRangeBuilder, 0x08B3DCE9
.equ StaffSelection,    0x08029CA1
.equ TargetCount,       0x0804FD29
.equ AddTarget,         0x0804F8BD
.equ AreAllied,         0x08024D8D
.equ CanCrossTerrain,   0x0801949D
.equ InitActor,         0x0802CB25
.equ InitTarget,        0x0802CBC9
.equ StaffAccuracy,     0x0802CCDD
.equ Roll1RN,           0x08000CA1
.equ FinishRound,       0x0802CC55
.equ StartAnimations,   0x0802CA15
.equ GetSpellAnimId,     0x08057FF9
.equ GetMaxHP,          0x08019191
.equ GetItemEffect,     0x0801773D
.equ GetItemIndex,      0x080174ED
.equ ProcGotoScript,    0x08002F5D
.equ gAction,          0x0203A958
.equ gActor,           0x0203A4EC
.equ gTarget,          0x0203A56C
.equ gHitPointer,      0x0203A608
.equ gHitArray,        0x0203AAC0
.equ gSubject,         0x02033F3C
.equ gMapSize,         0x0202E4D4
.equ gMapUnit,         0x0202E4D8
.equ gMapTerrain,      0x0202E4DC
.equ gMapHidden,       0x0202E4EC
.equ gClock,           0x03000014
.equ gManimSt,        0x0203E1F0
.equ MODE_HEX,         0
.equ MODE_ENFEEBLE,    1
.equ MODE_ENTRAP,      2

.macro call addr
    ldr r3, =\addr
    bl .Lbx3
.endm

.global HexRodUsability
.type HexRodUsability,%function
HexRodUsability:
    lsl r0,r4,#0
    lsl r2,r5,#0
    bl HexRange
    call TargetCount
    cmp r0,#0
    beq 1f
    mov r0,#1
1:  ldr r3,=0x08028C07
    bx r3

.global HexRodTargeting
.type HexRodTargeting,%function
HexRodTargeting:
    lsl r0,r5,#0
    lsl r2,r4,#0
    ldr r1,=HexRange
    call StaffSelection
    ldr r3,=0x08029063
    bx r3

.global HexRodEffect
.type HexRodEffect,%function
HexRodEffect:
    lsl r0,r6,#0
    mov r1,#MODE_HEX
    bl .Lexecute
    ldr r3,=0x0802FFA3
    bx r3

.global EnfeebleUsability
.type EnfeebleUsability,%function
EnfeebleUsability:
    lsl r0,r4,#0
    lsl r2,r5,#0
    bl EnfeebleRange
    call TargetCount
    cmp r0,#0
    beq 1f
    mov r0,#1
1:  ldr r3,=0x08028C07
    bx r3

.global EnfeebleTargeting
.type EnfeebleTargeting,%function
EnfeebleTargeting:
    lsl r0,r5,#0
    lsl r2,r4,#0
    ldr r1,=EnfeebleRange
    call StaffSelection
    ldr r3,=0x08029063
    bx r3

.global EnfeebleEffect
.type EnfeebleEffect,%function
EnfeebleEffect:
    lsl r0,r6,#0
    mov r1,#MODE_ENFEEBLE
    bl .Lexecute
    ldr r3,=0x0802FFA3
    bx r3

.global EntrapUsability
.type EntrapUsability,%function
EntrapUsability:
    lsl r0,r4,#0
    lsl r2,r5,#0
    bl EntrapRange
    call TargetCount
    cmp r0,#0
    beq 1f
    mov r0,#1
1:  ldr r3,=0x08028C07
    bx r3

.global EntrapTargeting
.type EntrapTargeting,%function
EntrapTargeting:
    lsl r0,r5,#0
    lsl r2,r4,#0
    ldr r1,=EntrapRange
    call StaffSelection
    ldr r3,=0x08029063
    bx r3

.global EntrapEffect
.type EntrapEffect,%function
EntrapEffect:
    lsl r0,r6,#0
    mov r1,#MODE_ENTRAP
    bl .Lexecute
    ldr r3,=0x0802FFA3
    bx r3

.align 2
.ltorg

.global HexRange
.type HexRange,%function
HexRange:
    ldr r1,=HexCandidate
    ldr r3,=StaffRangeBuilder
    bx r3

.global EnfeebleRange
.type EnfeebleRange,%function
EnfeebleRange:
    ldr r1,=EnfeebleCandidate
    ldr r3,=StaffRangeBuilder
    bx r3

.global EntrapRange
.type EntrapRange,%function
EntrapRange:
    ldr r1,=EntrapCandidate
    ldr r3,=StaffRangeBuilder
    bx r3

.global HexCandidate
.type HexCandidate,%function
HexCandidate:
    mov r1,#MODE_HEX
    b .Lcandidate

.global EnfeebleCandidate
.type EnfeebleCandidate,%function
EnfeebleCandidate:
    mov r1,#MODE_ENFEEBLE
    b .Lcandidate

.global EntrapCandidate
.type EntrapCandidate,%function
EntrapCandidate:
    mov r1,#MODE_ENTRAP
.Lcandidate:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    ldr r6,=gSubject
    ldr r6,[r6]
    ldrb r0,[r6,#0xB]
    ldrb r1,[r4,#0xB]
    call AreAllied
    cmp r0,#0
    bne .LcandidateEnd

    cmp r5,#MODE_HEX
    bne .LcandidateEntrap
    lsl r0,r4,#0
    call GetDebuffs
    ldrb r0,[r0,#4]
    mov r1,#0x80
    tst r0,r1
    bne .LcandidateEnd
    b .Ladd
.LcandidateEntrap:
    cmp r5,#MODE_ENTRAP
    bne .Ladd
    lsl r0,r6,#0
    lsl r1,r4,#0
    bl FindEntrapTile
    cmp r0,#0
    blt .LcandidateEnd
.Ladd:
    ldrb r0,[r4,#0x10]
    ldrb r1,[r4,#0x11]
    ldrb r2,[r4,#0xB]
    mov r3,#0
    ldr r4,=AddTarget
    bl .Lbx4
.LcandidateEnd:
    pop {r4-r6,pc}

.align 2
.ltorg

.global FindEntrapTile
.type FindEntrapTile,%function
FindEntrapTile:
    push {r4-r7,lr}
    sub sp,#8
    lsl r4,r0,#0
    lsl r5,r1,#0
    ldr r0,[r5,#0xC]
    ldr r1,=0x00000830
    tst r0,r1
    bne .LnoTile
    mov r6,#0
.LtileLoop:
    ldrb r0,[r4,#0x10]
    ldrb r1,[r4,#0x11]
    cmp r6,#0
    bne 1f
    sub r1,#1
    b 4f
1:  cmp r6,#1
    bne 2f
    add r0,#1
    b 4f
2:  cmp r6,#2
    bne 3f
    add r1,#1
    b 4f
3:  sub r0,#1
4:  cmp r0,#0
    blt .LnextTile
    cmp r1,#0
    blt .LnextTile
    ldr r2,=gMapSize
    ldrh r3,[r2]
    cmp r0,r3
    bge .LnextTile
    ldrh r3,[r2,#2]
    cmp r1,r3
    bge .LnextTile
    str r0,[sp]
    str r1,[sp,#4]
    lsl r7,r1,#2
    ldr r2,=gMapUnit
    ldr r2,[r2]
    ldr r2,[r2,r7]
    ldrb r2,[r2,r0]
    cmp r2,#0
    bne .LnextTile
    ldr r2,=gMapHidden
    ldr r2,[r2]
    ldr r2,[r2,r7]
    ldrb r2,[r2,r0]
    mov r3,#1
    tst r2,r3
    bne .LnextTile
    ldr r2,=gMapTerrain
    ldr r2,[r2]
    ldr r2,[r2,r7]
    ldrb r1,[r2,r0]
    lsl r0,r5,#0
    call CanCrossTerrain
    cmp r0,#0
    beq .LnextTile
    ldr r0,[sp]
    ldr r1,[sp,#4]
    lsl r1,r1,#8
    orr r0,r1
    b .LtileEnd
.LnextTile:
    add r6,#1
    cmp r6,#4
    blo .LtileLoop
.LnoTile:
    mov r0,#0
    mvn r0,r0
.LtileEnd:
    add sp,#8
    pop {r4-r7,pc}

.align 2
.ltorg

.Lexecute:
    push {r4-r7,lr}
    sub sp,#8
    str r0,[sp]
    str r1,[sp,#4]
    ldr r7,=gAction
    ldrb r0,[r7,#0xC]
    call GetUnit
    lsl r4,r0,#0
    ldrb r1,[r7,#0x12]
    call InitActor
    ldrb r0,[r7,#0xD]
    call GetUnit
    lsl r5,r0,#0
    call InitTarget
    lsl r0,r4,#0
    lsl r1,r5,#0
    call StaffAccuracy
    ldr r6,=gActor
    add r6,#0x64
    strh r0,[r6]
    call Roll1RN
    cmp r0,#0
    beq .Lmiss
    ldr r0,[sp,#4]
    cmp r0,#MODE_HEX
    bne .LnotHex
    lsl r0,r5,#0
    bl ApplyHexRod
    b .Lfinish
.LnotHex:
    cmp r0,#MODE_ENFEEBLE
    bne .Lentrap
    lsl r0,r5,#0
    bl ApplyEnfeeble
    b .Lfinish
.Lentrap:
    lsl r0,r4,#0
    lsl r1,r5,#0
    bl FindEntrapTile
    cmp r0,#0
    blt .Lmiss

    strb r0,[r5,#0x10]
    lsr r1,r0,#8
    strb r1,[r5,#0x11]
    ldr r2,=gTarget+0x73
    strb r0,[r2]
    strb r1,[r2,#1]
    b .Lfinish
.Lmiss:
    ldr r0,=gHitPointer
    ldr r0,[r0]
    ldr r1,[r0]
    mov r2,#2
    orr r1,r2
    str r1,[r0]
.Lfinish:
    ldr r0,=gTarget+0x6F
    mov r1,#0xFF
    strb r1,[r0]
    ldr r0,[sp]
    call FinishRound
    bl FSStartStaffAnimations
    add sp,#8
    pop {r4-r7,pc}

.align 2
.ltorg

.global FSStartStaffAnimations
.type FSStartStaffAnimations,%function
FSStartStaffAnimations:
    push {lr}
    ldr r0,=FSConfig
    ldrb r0,[r0,#2]
    cmp r0,#0
    beq .LstartMapAnimations
    ldr r2,=gActor
    ldr r0,[r2,#4]
    ldrb r0,[r0,#4]
    mov r1,#0x4A
    ldrh r1,[r2,r1]
    call GetSpellAnimId
    lsl r0,r0,#16
    asr r0,r0,#16
    cmp r0,#0
    ble .LstartMapAnimations
    call StartAnimations
    pop {pc}
.LstartMapAnimations:
    ldr r0,=0x02023CA8
    mov r1,#0
    call 0x08001221
    mov r0,#4
    call 0x08001FAD
    ldr r1,=0x020228A8
    mov r0,#0
    strh r0,[r1]
    call 0x08001F95
    call 0x08019C3D
    call 0x080790A5
    call 0x08019C3D
    call 0x0807B855
    ldr r0,=0x0203A4D4
    ldrh r1,[r0]
    mov r2,#0x80
    orr r1,r2
    strh r1,[r0]
    pop {pc}

.align 2
.ltorg

.global ApplyHexRod
.type ApplyHexRod,%function
ApplyHexRod:
    push {r4-r5,lr}
    lsl r4,r0,#0
    call GetDebuffs
    ldrb r1,[r0,#4]
    mov r2,#0x80
    orr r1,r2
    strb r1,[r0,#4]
    lsl r0,r4,#0
    call GetMaxHP
    ldrb r1,[r4,#0x13]
    cmp r1,r0
    bls 1f
    lsl r1,r0,#0
    strb r1,[r4,#0x13]
1:  ldr r5,=gTarget
    strb r0,[r5,#0x12]
    strb r1,[r5,#0x13]
    add r5,#0x72
    strb r1,[r5]
    pop {r4-r5,pc}

.global HexHPModifier
.type HexHPModifier,%function
HexHPModifier:
    push {r4-r6,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    lsl r6,r2,#0
    lsl r0,r5,#0
    call GetDebuffs
    ldrb r0,[r0,#4]
    mov r1,#0x80
    tst r0,r1
    beq 1f
    asr r4,r4,#1
    cmp r4,#1
    bge 1f
    mov r4,#1
1:  lsl r0,r4,#0
    lsl r1,r5,#0
    lsl r2,r6,#0
    pop {r4-r6,pc}

.global ApplyEnfeeble
.type ApplyEnfeeble,%function
ApplyEnfeeble:
    push {r4-r5,lr}
    call GetDebuffs
    lsl r4,r0,#0
    mov r5,#0
.LnibbleLoop:
    ldrb r0,[r4,r5]
    mov r1,#0xF
    and r1,r0
    cmp r1,#4
    bhs 1f
    mov r1,#4
1:  lsr r0,r0,#4
    cmp r0,#4
    bhs 2f
    mov r0,#4
2:  lsl r0,r0,#4
    orr r0,r1
    strb r0,[r4,r5]
    add r5,#1
    cmp r5,#3
    blo .LnibbleLoop
    ldrb r0,[r4,#5]
    mov r1,#0xF
    and r1,r0
    cmp r1,#4
    bhs 3f
    mov r1,#0xF0
    and r0,r1
    add r0,#4
    strb r0,[r4,#5]
3:  ldrb r0,[r4,#6]
    mov r1,#0xF0
    and r0,r1
    add r0,#4
    strb r0,[r4,#6]
    pop {r4-r5,pc}

.global DebuffTickTail
.type DebuffTickTail,%function
DebuffTickTail:
    ldrb r0,[r3,#5]
    mov r1,#0xF
    and r0,r1
    cmp r0,#0
    beq 1f
    sub r0,#1
1:  strb r0,[r3,#5]
    ldrb r0,[r3,#6]
    mov r1,#0xF
    and r1,r0
    cmp r1,#0
    beq 2f
    sub r1,#1
    mov r2,#0xF0
    and r0,r2
    orr r0,r1
    strb r0,[r3,#6]
2:  ldr r3,=0x080188E1
    bx r3

.align 2
.ltorg

.global FSGetStatuses
.type FSGetStatuses,%function
FSGetStatuses:
    push {lr}
    call GetDebuffs
    ldrb r1,[r0,#6]
    mov r2,#0xF
    and r1,r2
    ldrb r0,[r0,#4]
    mov r2,#0x80
    and r0,r2
    ldr r2,=FSConfig
    ldrb r2,[r2,#11]
    mov r3,#1
    tst r2,r3
    bne 1f
    mov r0,#0
1:  mov r3,#2
    tst r2,r3
    bne 2f
    mov r1,#0
2:  pop {pc}

.global StatusTile
.type StatusTile,%function
StatusTile:
    push {r4,lr}
    bl FSGetStatuses
    cmp r0,#0
    beq .LiconEnf
    cmp r1,#0
    beq .LiconHex
    ldr r0,=gClock
    ldr r0,[r0]
    mov r2,#0x20
    tst r0,r2
    bne .LiconEnf
.LiconHex:
    ldr r0,=FSConfig
    ldrb r0,[r0,#0]
    b .LiconTile
.LiconEnf:
    cmp r1,#0
    beq .LiconNone
    ldr r0,=FSConfig
    ldrb r0,[r0,#1]
.LiconTile:
    mov r1,#8
    lsl r1,r1,#8
    orr r0,r1
.LiconNone:
    pop {r4,pc}

.global FSIconDisplayInstalled
.type FSIconDisplayInstalled,%function
FSIconDisplayInstalled:
    ldr r0,=0x080279B0
    ldr r1,[r0]
    ldr r2,=0x47184B00
    cmp r1,r2
    bne 1f
    ldr r0,[r0,#4]
    mov r2,#1
    tst r0,r2
    beq 1f
    sub r0,#1
    lsr r1,r0,#25
    cmp r1,#4
    bne 1f
    ldr r1,[r0]
    ldr r2,=0x7912B570
    cmp r1,r2
    bne 1f
    ldr r0,=0x080279E8
    ldr r1,[r0]
    ldr r2,=0xF0A94B01
    cmp r1,r2
    bne 1f
    ldr r1,[r0,#4]
    ldr r2,=0xE001FF6F
    cmp r1,r2
    bne 1f
    ldr r0,[r0,#8]
    mov r2,#1
    tst r0,r2
    beq 1f
    sub r0,#1
    lsr r1,r0,#25
    cmp r1,#4
    bne 1f
    ldr r1,[r0]
    ldr r2,=0x4924B570
    cmp r1,r2
    bne 1f
    mov r0,#1
    bx lr
1:  mov r0,#0
    bx lr

.global StatusBossPriority
.type StatusBossPriority,%function
StatusBossPriority:
    push {lr}
    bl FSIconDisplayInstalled
    cmp r0,#0
    beq .LbossVanilla
    lsl r0,r4,#0
    bl StatusTile
    cmp r0,#0
    beq .LbossVanilla
    pop {r3}
    mov lr,r3
    mov r1,#0x10
    ldr r3,=0x080279B9
    bx r3
.LbossVanilla:
    pop {r3}
    mov lr,r3
    mov r1,#0xB
    ldsb r1,[r4,r1]
    mov r0,#0xC0
    and r1,r0
    ldr r3,=0x08027939
    bx r3

.global StatusDrawTile
.type StatusDrawTile,%function
StatusDrawTile:
    push {r4,lr}
    lsl r4,r3,#0
    push {r0-r1}
    bl FSIconDisplayInstalled
    cmp r0,#0
    beq .LdrawVanilla
    mov r0,r8
    call GetUnit
    cmp r0,#0
    beq .LdrawOriginal
    bl StatusTile
    cmp r0,#0
    beq .LdrawOriginal
    lsl r4,r0,#0
    b .LdrawOriginal
.LdrawVanilla:
    ldr r4,=0x811
.LdrawOriginal:
    pop {r0-r1}
    lsl r3,r4,#0
    ldr r2,=0x08590F44
    ldr r4,=0x08002BB9
    bl .Lbx4
    pop {r4}
    pop {r3}
    mov lr,r3
    ldr r3,=0x080279FD
    bx r3

.align 2
.ltorg

.global EntrapMapAnimSwitch
.type EntrapMapAnimSwitch,%function
EntrapMapAnimSwitch:
    push {lr}
    lsl r1,r0,#0
    ldr r0,=0x08081274
    ldr r0,[r0]
    call 0x08002CE1
    pop {pc}

.global EntrapMapAnimFinish
.type EntrapMapAnimFinish,%function
EntrapMapAnimFinish:
    push {r4,lr}
    ldr r4,=gManimSt
    add r4,#0x5A
    ldrh r0,[r4]
    mov r1,#2
    tst r0,r1
    bne 1f
    ldr r4,=gManimSt+0x14
    ldr r0,[r4]
    cmp r0,#0
    beq 1f
    ldr r3,=gTarget+0x73
    ldrb r1,[r3]
    ldrb r2,[r3,#1]
    strb r1,[r0,#0x10]
    strb r2,[r0,#0x11]
    ldr r0,[r4,#8]
    cmp r0,#0
    beq 1f
    lsl r1,r1,#4
    lsl r2,r2,#4
    call 0x080797E5
1:  pop {r4,pc}

.align 2
.ltorg

.global StaffMissRoundScript
.type StaffMissRoundScript,%function
StaffMissRoundScript:
    push {lr}
    ldr r0,=gManimSt
    add r0,#0x50
    ldrh r1,[r0,#0xA]
    mov r2,#2
    tst r1,r2
    beq .LroundOriginal
    ldrb r1,[r0,#8]
    cmp r1,#0
    bne .LroundOriginal
    ldr r0,=gManimSt
    ldr r1,[r0,#4]
    ldr r2,=gActor
    cmp r1,r2
    bne .LroundOriginal
    ldr r0,=gAction
    ldrb r0,[r0,#0x11]
    cmp r0,#3
    bne .LroundOriginal
    ldr r0,=gActor+0x4A
    ldrh r0,[r0]
    call GetItemEffect
    ldr r1,=FSConfig
    ldrb r3,[r1,#11]
    mov r2,#1
    tst r3,r2
    beq 1f
    ldrb r2,[r1,#8]
    cmp r0,r2
    beq .LroundMiss
1:  mov r2,#4
    tst r3,r2
    beq .LroundOriginal
    ldrb r2,[r1,#10]
    cmp r0,r2
    bne .LroundOriginal
.LroundMiss:
    ldr r0,=0x08081274
    ldr r0,[r0]
    pop {pc}
.LroundOriginal:
    ldr r0,=gManimSt
    ldr r0,[r0,#0x54]
    cmp r0,#0
    bne 1f
    ldr r0,=0x08081274
    ldr r0,[r0]
1:  pop {pc}

.align 2
.ltorg

.global StaffAnimAssociation
.type StaffAnimAssociation,%function
StaffAnimAssociation:
    push {r4,lr}
    lsl r4,r0,#0
    ldr r0,=gAction
    ldrb r0,[r0,#0x11]
    cmp r0,#3
    bne .LvanillaAnim
    lsl r0,r4,#0
    call GetItemEffect
    ldr r1,=FSConfig
    ldrb r3,[r1,#11]
    mov r2,#1
    tst r3,r2
    beq 1f
    ldrb r2,[r1,#8]
    cmp r0,r2
    beq .LhexAnim
1:  mov r2,#2
    tst r3,r2
    beq 2f
    ldrb r2,[r1,#9]
    cmp r0,r2
    beq .LhexAnim
2:  mov r2,#4
    tst r3,r2
    beq .LvanillaAnim
    ldrb r2,[r1,#10]
    cmp r0,r2
    beq .LentrapAnim
.LvanillaAnim:
    lsl r0,r4,#0
    lsl r0,r0,#16
    lsr r0,r0,#16
    ldr r4,=0x08078240
    ldr r4,[r4]
    ldr r3,=0x0807821D
    bx r3
.LhexAnim:
    ldr r0,=FSStatusAnimEntry
    pop {r4,pc}
.LentrapAnim:
    ldr r0,=FSEntrapAnimEntry
    pop {r4,pc}

.Lbx3:
    bx r3
.Lbx4:
    bx r4

.align 2
.ltorg

.global FSConfig
.global FSStatusAnimEntry
.global FSEntrapAnimEntry

.global StatusConditionInfo
.type StatusConditionInfo,%function
StatusConditionInfo:
    push {r4-r6,lr}
    lsl r4,r0,#0
    mov r1,#0x30
    ldrb r6,[r4,r1]
    mov r1,#0xF
    tst r6,r1
    bne .LcondVanilla
    bl FSGetStatuses
    lsl r5,r1,#0
    cmp r5,#0
    bne .LcondEnfeeble
    cmp r0,#0
    beq .LcondVanilla
    ldr r0,=FSConfig
    ldrh r0,[r0,#12]
    cmp r0,#0
    bne .LcondCustom
    ldr r0,=.LhexName
    b .LcondDone
.LcondEnfeeble:
    ldr r0,=FSConfig
    ldrh r0,[r0,#14]
    cmp r0,#0
    bne .LcondCustom
    ldr r0,=.LenfName
    b .LcondDone
.LcondCustom:
    call 0x0800A241
    b .LcondDone
.LcondVanilla:
    lsl r0,r4,#0
    call 0x08019415
    lsr r5,r6,#4
.LcondDone:
    lsl r1,r5,#0
    pop {r4-r6,pc}

.align 2
.ltorg

.LhexName: .asciz "Hexed"
.LenfName: .asciz "Feeble"

.align 2

.global StatusConditionDraw
.type StatusConditionDraw,%function
StatusConditionDraw:
    push {r4-r7,lr}
    mov r0,r8
    bl StatusConditionInfo
    lsl r6,r1,#0
    lsl r3,r0,#0
    lsl r0,r7,#0
    sub r0,#8
    mov r1,#0x16
    mov r2,#2

    ldr r4,=0x08004481
    bl .Lbx4
    cmp r6,#0
    beq .LcondDrawEnd
    ldr r0,=FSConfig
    ldr r0,[r0,#20]
    mov r1,#0
    lsl r2,r6,#0
    call 0x08004BE5
.LcondDrawEnd:
    pop {r4-r7}
    pop {r3}
    mov lr,r3
    sub r4,#8
    ldr r3,=FSConfig
    ldr r3,[r3,#16]
    bx r3

.align 2
.ltorg

.global StatusHPBarMax
.type StatusHPBarMax,%function
StatusHPBarMax:
    push {lr}
    lsl r0,r4,#0
    call GetMaxHP
    mov r1,#0x13
    ldsb r2,[r4,r1]
    pop {r3}
    mov lr,r3
    ldr r3,=FSConfig
    ldr r3,[r3,#24]
    bx r3

.align 2
.ltorg

.global StatusConditionRText
.type StatusConditionRText,%function
StatusConditionRText:
    push {r4,lr}
    lsl r4,r0,#0
    ldr r0,=0x02003BFC
    ldr r0,[r0,#12]
    cmp r0,#0
    beq .LrtNoUnit
    mov r1,#0x30
    ldrb r2,[r0,r1]
    mov r1,#0xF
    tst r2,r1
    bne .LrtVanilla
    bl FSGetStatuses
    cmp r1,#0
    bne .LrtFeeble
    cmp r0,#0
    beq .LrtVanilla
    ldr r0,=FSConfig
    ldrh r0,[r0,#28]
    b .LrtChosen
.LrtFeeble:
    ldr r0,=FSConfig
    ldrh r0,[r0,#30]
.LrtChosen:
    cmp r0,#0
    beq .LrtVanilla
    mov r1,#0x4C
    strh r0,[r4,r1]
.LrtNoUnit:
    pop {r4,pc}
.LrtVanilla:
    lsl r0,r4,#0
    ldr r3,=FSConfig
    ldr r3,[r3,#32]
    bl .Lbx3
    pop {r4,pc}

.align 2
.ltorg

.global FSAssignedMapAnimStart
.type FSAssignedMapAnimStart,%function
FSAssignedMapAnimStart:
    push {r4,lr}
    lsl r4,r0,#0
    ldr r0,=gManimSt+0x5A
    ldrh r0,[r0]
    mov r1,#2
    tst r0,r1
    bne .LassignedDefault
    ldr r0,=gActor+0x4A
    ldrb r0,[r0]
    ldr r2,=0x08078240
    ldr r2,[r2]
    ldr r3,=0xFFFF
.LassignedLoop:
    ldrh r1,[r2]
    cmp r1,r3
    beq .LassignedDefault
    cmp r1,r0
    beq .LassignedFound
    add r2,#16
    b .LassignedLoop
.LassignedFound:
    ldr r0,[r2,#8]
    cmp r0,#0
    bne .LassignedStart
.LassignedDefault:
    ldr r0,=0x08081274
    ldr r0,[r0]
.LassignedStart:
    lsl r1,r4,#0
    ldr r3,=0x08002CE1
    mov lr,r3
    .short 0xF800
    pop {r4,pc}

.align 2
.ltorg

.global FSPrepareEntrapMapDestination
.type FSPrepareEntrapMapDestination,%function
FSPrepareEntrapMapDestination:
    ldr r0,=gManimSt+0x60
    ldr r1,=gTarget+0x73
    ldrb r2,[r1]
    strb r2,[r0]
    ldrb r2,[r1,#1]
    strb r2,[r0,#1]
    bx lr

.align 2
.ltorg
