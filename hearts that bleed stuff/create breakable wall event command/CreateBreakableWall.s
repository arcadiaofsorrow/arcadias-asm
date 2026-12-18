
.thumb
.align 2

.equ gEventSlots,   0x030004B8
.equ gBmMapSize,    0x0202E4D4
.equ gBmMapUnit,    0x0202E4D8
.equ gBmMapTerrain, 0x0202E4DC
.equ gTrapArray,    0x0203A614
.equ gTrapEnd,      0x0203A814
.equ AddTrap,       0x0802E2B8

.equ TargetTerrainHook, 0x0802C910
.equ BreakAnimHook,     0x08081784
.equ RomStart,          0x08000000
.equ RomLastWord,       0x09FFFFFC

.global CBW_CreateBreakableWallImpl
.type CBW_CreateBreakableWallImpl, %function
CBW_CreateBreakableWallImpl:
 push {r4-r7,lr}
 ldr r7, =gEventSlots
 ldr r4,[r7,#4]  @ slot 1: X
 ldr r5,[r7,#8]  @ slot 2: Y
 ldr r6,[r7,#12] @ slot 3: HP
 mov r0,#1
 cmp r4,#255
 bhi Exit
 cmp r5,#255
 bhi Exit
 ldr r1,=gBmMapSize
 ldrh r2,[r1]
 cmp r4,r2
 bhs Exit
 ldrh r2,[r1,#2]
 cmp r5,r2
 bhs Exit
 mov r0,#2
 cmp r6,#0
 beq Exit
 cmp r6,#127
 bhi Exit
 ldr r1,=gBmMapTerrain
 ldr r1,[r1]
 lsl r2,r5,#2
 ldr r1,[r1,r2]
 ldrb r0,[r1,r4]
 bl IsBreakableTerrain
 cmp r0,#0
 bne TerrainOK
 mov r0,#3
 b Exit

TerrainOK:
 mov r0,#6
 ldr r1,=gBmMapUnit
 ldr r1,[r1]
 lsl r2,r5,#2
 ldr r1,[r1,r2]
 ldrb r2,[r1,r4]
 cmp r2,#0
 bne Exit
 ldr r1,=gTrapArray
 ldr r2,=gTrapEnd
 mov r3,#0

TrapLoop:
 ldrb r0,[r1,#2]
 cmp r0,#0
 bne OccupiedTrap
 mov r3,#1
 b NextTrap

OccupiedTrap:
 ldrb r0,[r1]
 cmp r0,r4
 bne NextTrap
 ldrb r0,[r1,#1]
 cmp r0,r5
 bne NextTrap
 mov r0,#4
 b Exit

NextTrap:
 add r1,#8
 cmp r1,r2
 blo TrapLoop
 mov r0,#5
 cmp r3,#0
 beq Exit
 ldr r0,=AddTrap
 mov lr,r0
 lsl r0,r4,#0
 lsl r1,r5,#0
 mov r2,#2
 lsl r3,r6,#0
 .short 0xF800
 mov r0,#0

Exit:
 str r0,[r7,#48]e
 pop {r4-r7}
 pop {r0}
 bx r0

.size CBW_CreateBreakableWallImpl, .-CBW_CreateBreakableWallImpl

.type IsBreakableTerrain, %function
IsBreakableTerrain:
 push {r4-r5,lr}
 lsl r4,r0,#0
 ldr r0,=TargetTerrainHook
 ldr r1,=0x78114A0C
 ldr r2,=0xD0122900
 mov r3,#0x34
 bl ReadTerrainListPointer
 cmp r0,#0
 bne CheckTerrainList
 ldr r0,=BreakAnimHook
 ldr r1,=0x78114A05
 ldr r2,=0xD0052900
 mov r3,#0x18
 bl ReadTerrainListPointer
 cmp r0,#0
 bne CheckTerrainList

 cmp r4,#0x1B
 beq IsBreakable
 cmp r4,#0x33
 beq IsBreakable
 b IsNotBreakable

CheckTerrainList:
 mov r2,#1
 lsl r2,r2,#8
 ldr r5,=RomLastWord
TerrainLoop:
 cmp r0,r5
 bhi IsNotBreakable
 ldrb r1,[r0]
 cmp r1,#0
 beq IsNotBreakable
 cmp r1,r4
 beq IsBreakable
 add r0,#4
 sub r2,#1
 bne TerrainLoop
IsNotBreakable:
 mov r0,#0
 b TerrainReturn
IsBreakable:
 mov r0,#1
TerrainReturn:
 pop {r4-r5}
 pop {r1}
 bx r1
.size IsBreakableTerrain, .-IsBreakableTerrain

.type ReadTerrainListPointer, %function
ReadTerrainListPointer:
 push {r4-r6}
 ldr r4,[r0]
 ldr r5,=0x47184B00
 cmp r4,r5
 bne NoTable
 ldr r4,[r0,#4]
 lsl r5,r4,#0
 lsl r5,r5,#30
 ldr r6,=0x40000000
 cmp r5,r6
 bne NoTable
 sub r4,#1
 ldr r5,=RomStart
 cmp r4,r5
 blo NoTable
 ldr r6,=0x09FFFFC8
 cmp r4,r6
 bhi NoTable

 ldr r6,[r4]
 cmp r6,r1
 bne NoTable
 ldr r6,[r4,#4]
 cmp r6,r2
 bne NoTable
 ldr r6,[r4,#8]
 ldr r1,=0xD0014288
 cmp r6,r1
 bne NoTable
 ldr r6,[r4,#12]
 ldr r1,=0xE7F83204
 cmp r6,r1
 bne NoTable

 ldr r0,[r4,r3]
 lsl r6,r0,#30
 bne NoTable
 cmp r0,r5
 blo NoTable
 ldr r6,=RomLastWord
 cmp r0,r6
 bhi NoTable
 b TableReturn
NoTable:
 mov r0,#0
TableReturn:
 pop {r4-r6}
 bx lr
.size ReadTerrainListPointer, .-ReadTerrainListPointer

.align 2
.ltorg
