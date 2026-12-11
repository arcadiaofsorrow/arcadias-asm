
.thumb
.align 2

// supply inventory
SupplyDurabilityHook:
    cmp r2, #0xFF
    beq SupplyContinue
    ldr r3, =0x08004B95
    bl SupplyCallR3
SupplyContinue:
    ldr r3, =0x08B4100D
    bx r3
SupplyCallR3:
    bx r3
.align 2
.pool

// prep inventory
PrepDurabilityHook:
    cmp r2, #0xFF
    beq PrepContinue
    ldr r3, =0x08004B95
    bl PrepCallR3
PrepContinue:
    .short 0x3608
    ldr r0, [sp, #8]
    ldr r3, =0x0809A065
    bx r3
PrepCallR3:
    bx r3
.align 2
.pool

// item use/attack menu
DrawItemMenuCommandHook:
    cmp r2, #0xFF
    beq ItemMenuSkipDurability
    ldr r3, =0x08004B95
    bl ItemMenuCallR3
ItemMenuSkipDurability:
    cmp r6, #0
    beq ItemMenuEmptyItem
    ldr r3, =0x080168C9
    bx r3
ItemMenuEmptyItem:
    ldr r3, =0x080168BD
    bx r3
ItemMenuCallR3:
    bx r3
.align 2
.pool

// stat screen
BlankStatScreenDurability:
    ldr r0, [r6, #8]
    .short 0x2108 // movs r1, #8
    tst r0, r1
    bne StatScreenInfiniteDurability

    .short 0x1C38 // adds r0, r7, #0
    .short 0x3018 // adds r0, #0x18
    .short 0x1C21 // adds r1, r4, #0
    .short 0x2216 // movs r2, #0x16
    ldr r3, =0x08016A7D
    bx r3

StatScreenInfiniteDurability:
    ldr r3, =0x08016ABD
    bx r3
.align 2
.pool

// convoy inventory
BlankConvoyDurability:
    cmp r2, #0xFF
    beq ConvoySkipDraw
    ldr r3, ConvoyDrawNumber
    bl ConvoyCallR3
ConvoySkipDraw:
    .short 0x3601 // adds r6, #1
    ldr r0, [sp, #4]
    ldr r3, ConvoyResume
    bx r3
ConvoyCallR3:
    bx r3
.align 2
ConvoyDrawNumber:
    .word 0x08004B95
ConvoyResume:
    .word 0x0809D3F1

// pick units prep screen menu
.align 2
PickUnitsDurabilityHook:
    .short 0x1C29 // adds r1, r5, #0
    push {r0-r3}
    .short 0x1C20 // adds r0, r4, #0
    ldr r3, =0x0801756D
    bl PickUnitsCallR3

    .short 0x2108 // movs r1, #0x08
    tst r0, r1
    bne PickUnitsSkipDurability

    pop {r0-r3}
    ldr r3, =0x08004B95
    bl PickUnitsCallR3
    b PickUnitsResume

PickUnitsSkipDurability:
    pop {r0-r3}

PickUnitsResume:
    .short 0x2080 // movs r0, #0x80
    ldr r3, =0x0809AAB9
    bx r3

PickUnitsCallR3:
    bx r3
.align 2
.pool

.align 2
//droppable item when inventory full
DropDurabilityHook:
    .short 0x0019 // movs r1,r3
    cmp r2,#0xff
    beq DropSkip
    ldr r3,=0x08004b95
    bl DropCall
DropSkip:
    cmp r6,#0
    ldr r3,=0x08016a09
    bx r3
DropCall:
    bx r3
.align 2
.ltorg

// small trade preview menu
TradePreviewDurabilityHook:
    .short 0x0038 // movs r0,r7
    .short 0x2102 // movs r1,#2
    cmp r2,#0xff
    beq TradeSkip
    ldr r3,=0x08004b95
    bl TradeCall
TradeSkip:
    ldr r3,=0x08034d11
    bx r3
TradeCall:
    bx r3
.align 2
.ltorg

.align 2
//long boys
LongDurability:
    cmp r2,#0xff
    beq LongInfinite
    ldr r3,=0x08004b95
    bl LongCall
    .short 0x003B // movs r3,r7
    .short 0x331A // adds r3,#0x1a
    ldr r2,=0x08016955
    bx r2
LongInfinite:
    ldr r3,=0x08016981
    bx r3
LongCall:
    bx r3
.align 2
.ltorg

// steal target list
StealDurability:
    .short 0x0029 // movs r1,r5
    cmp r2,#0xff
    beq StealSkip
    ldr r3,=0x08004b95
    bl StealCall
StealSkip:
    ldr r4,[sp,#0x1c]
    ldr r3,=0x08034e0d
    bx r3
StealCall:
    bx r3
.align 2
.ltorg

// hammerne menu
HammerneDurability:
    .short 0x0030 // movs r0,r6
    ldr r3,=0x0801756d
    bl HammerneCall
    .short 0x2108 // movs r1,#8
    tst r0,r1
    bne HammerneInfinite
    ldr r1,[sp,#0x14]
    .short 0x0048 // lsls r0,r1,#1
    add r0,r8
    .short 0x0029 // movs r1,r5
    ldr r3,=0x08034efd
    bx r3
HammerneInfinite:
    ldr r3,=0x08034f47
    bx r3
HammerneCall:
    bx r3
.align 2
.ltorg

// convoy row redraw
ConvoyRowDurability:
    .short 0x0020 // movs r0,r4
    .short 0x0029 // movs r1,r5
    cmp r2,#0xff
    beq ConvoyRowSkip
    ldr r3,=0x08004b95
    bl ConvoyRowCall
ConvoyRowSkip:
    ldr r3,=0x0809d51d
    bx r3
ConvoyRowCall:
    bx r3
.align 2
.ltorg

// bonus claim item list
BonusClaimDurability:
    .short 0x0021 // movs r1,r4
    cmp r2,#0xff
    beq BonusClaimSkip
    ldr r3,=0x08004b95
    bl BonusClaimCall
BonusClaimSkip:
    mov r0,r8
    ldr r3,=0x080b0985
    bx r3
BonusClaimCall:
    bx r3

.align 2
.ltorg
