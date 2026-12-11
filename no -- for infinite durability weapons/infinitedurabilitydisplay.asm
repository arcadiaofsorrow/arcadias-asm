

.thumb
.align 2

// supply inventory
.global SupplyDurabilityHook
.type SupplyDurabilityHook, %function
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
.global PrepDurabilityHook
.type PrepDurabilityHook, %function
PrepDurabilityHook:
    cmp r2, #0xFF
    beq PrepContinue
    ldr r3, =0x08004B95
    bl PrepCallR3
PrepContinue:
    add r6, #0x8
    ldr r0, [sp, #8]
    ldr r3, =0x0809A065
    bx r3
PrepCallR3:
    bx r3

.align 2
.pool

// item use/attack menu
.global DrawItemMenuCommandHook
.type DrawItemMenuCommandHook, %function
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
.global BlankStatScreenDurability
.type BlankStatScreenDurability, %function
BlankStatScreenDurability:
    ldr r0, [r6, #8]
    mov r1, #0x8
    tst r0, r1
    bne StatScreenInfiniteDurability

    add r0, r7, #0
    add r0, #0x18
    add r1, r4, #0
    mov r2, #0x16
    ldr r3, =0x08016A7D
    bx r3

StatScreenInfiniteDurability:
    ldr r3, =0x08016ABD
    bx r3

.align 2
.pool

// convoy inventory
.global BlankConvoyDurability
.type BlankConvoyDurability, %function
BlankConvoyDurability:
    cmp r2, #0xFF
    beq ConvoySkipDraw
    ldr r3, ConvoyDrawNumber
    bl ConvoyCallR3
ConvoySkipDraw:
    add r6, #0x1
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
.global PickUnitsDurabilityHook
.type PickUnitsDurabilityHook, %function
PickUnitsDurabilityHook:
    add r1, r5, #0
    push {r0-r3}
    add r0, r4, #0
    ldr r3, =0x0801756D
    bl PickUnitsCallR3

    mov r1, #0x8
    tst r0, r1
    bne PickUnitsSkipDurability

    pop {r0-r3}
    ldr r3, =0x08004B95
    bl PickUnitsCallR3
    b PickUnitsResume

PickUnitsSkipDurability:
    pop {r0-r3}

PickUnitsResume:
    mov r0, #0x80
    ldr r3, =0x0809AAB9
    bx r3

PickUnitsCallR3:
    bx r3
.align 2
.pool

// dropped item acquisition when inventory full
.global DropDurabilityHook
.type DropDurabilityHook, %function
DropDurabilityHook:
    lsl r1, r3, #0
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

// little trade preview window
.global TradePreviewDurabilityHook
.type TradePreviewDurabilityHook, %function
TradePreviewDurabilityHook:
    lsl r0, r7, #0
    mov r1, #0x2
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

//big boys
.global LongDurability
.type LongDurability, %function
LongDurability:
    cmp r2,#0xff
    beq LongInfinite
    ldr r3,=0x08004b95
    bl LongCall
    lsl r3, r7, #0
    add r3, #0x1A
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
.global StealDurability
.type StealDurability, %function
StealDurability:
    lsl r1, r5, #0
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
.global HammerneDurability
.type HammerneDurability, %function
HammerneDurability:
    lsl r0, r6, #0
    ldr r3,=0x0801756d
    bl HammerneCall
    mov r1, #0x8
    tst r0,r1
    bne HammerneInfinite
    ldr r1,[sp,#0x14]
    lsl r0, r1, #1
    add r0,r8
    lsl r1, r5, #0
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
.global ConvoyRowDurability
.type ConvoyRowDurability, %function
ConvoyRowDurability:
    lsl r0, r4, #0
    lsl r1, r5, #0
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

// bonus claim item menu
.global BonusClaimDurability
.type BonusClaimDurability, %function
BonusClaimDurability:
    lsl r1, r4, #0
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

