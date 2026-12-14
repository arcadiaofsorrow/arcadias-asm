
.thumb
.align 2

.global TerrainStat_Def
.type TerrainStat_Def, %function
TerrainStat_Def:
    push {r4-r6,lr}
    lsl r4,r0,#0
    ldr r3,=TerrainStat_OriginalDef
    ldr r3,[r3]
    bl CallR3
    lsl r5,r0,#0
    mov r1,#0
    b ApplyTerrain

.global TerrainStat_Res
.type TerrainStat_Res, %function
TerrainStat_Res:
    push {r4-r6,lr}
    lsl r4,r0,#0
    ldr r3,=TerrainStat_OriginalRes
    ldr r3,[r3]
    bl CallR3
    lsl r5,r0,#0
    mov r1,#1
ApplyTerrain:
    lsl r0,r4,#0
    bl TerrainStat_GetBonus
    cmp r0,#0
    beq ReturnUnchanged
    add r0,r0,r5
    bpl ReturnTotal
    mov r0,#0
    b ReturnTotal
ReturnUnchanged:
    lsl r0,r5,#0
ReturnTotal:
    pop {r4-r6,pc}

.global TerrainStat_GetBonus
.type TerrainStat_GetBonus, %function
TerrainStat_GetBonus:
    push {r4-r7,lr}
    lsl r4,r0,#0
    lsl r5,r1,#0
    cmp r5,#1
    bhi NoBonus
    cmp r4,#0
    beq NoBonus
    ldr r0,[r4]
    cmp r0,#0
    beq NoBonus
    ldr r0,[r4,#4]
    cmp r0,#0
    beq NoBonus
    ldrb r0,[r4,#11]
    cmp r0,#0
    beq NoBonus
    ldr r0,[r4,#12]
    ldr r1,=0x0001002C
    tst r0,r1
    bne NoBonus

    ldr r0,=0x0202BCB4
    ldrb r0,[r0]
    mov r1,#0x50
    tst r0,r1
    bne NoBonus
    ldr r0,=0x0202BD04
    ldrb r0,[r0]
    mov r1,#0x10
    tst r0,r1
    bne NoBonus

    ldr r0,=TerrainStat_MapMainProc
    ldr r0,[r0]
    ldr r3,=0x08002E9D
    bl CallR3
    cmp r0,#0
    beq NoBonus

    mov r0,#0x10
    ldsb r6,[r4,r0]
    mov r0,#0x11
    ldsb r7,[r4,r0]
    cmp r6,#0
    blt NoBonus
    cmp r7,#0
    blt NoBonus
    ldr r0,=0x0202E4D4
    ldrh r1,[r0]
    cmp r6,r1
    bhs NoBonus
    ldrh r1,[r0,#2]
    cmp r7,r1
    bhs NoBonus

    lsl r7,r7,#2
    ldr r0,=0x0202E4D8
    ldr r0,[r0]
    cmp r0,#0
    beq NoBonus
    ldr r0,[r0,r7]
    cmp r0,#0
    beq NoBonus
    ldrb r0,[r0,r6]
    ldrb r1,[r4,#11]
    cmp r0,r1
    bne NoBonus

    ldr r0,=0x0202E4DC
    ldr r0,[r0]
    cmp r0,#0
    beq NoBonus
    ldr r0,[r0,r7]
    cmp r0,#0
    beq NoBonus
    ldrb r1,[r0,r6]
    ldr r0,=TerrainStat_TerrainCount
    ldrh r0,[r0]
    cmp r1,r0
    bhs NoBonus

    ldr r0,[r4,#4]
    lsl r5,r5,#2
    add r5,#0x48
    ldr r0,[r0,r5]
    cmp r0,#0
    beq NoBonus
    ldsb r0,[r0,r1]
    pop {r4-r7,pc}
NoBonus:
    mov r0,#0
    pop {r4-r7,pc}

.type CallR3, %function
CallR3:
    bx r3

.ltorg
.align 2

.global TerrainStat_OriginalDef
.global TerrainStat_OriginalRes
.global TerrainStat_MapMainProc
.global TerrainStat_TerrainCount
