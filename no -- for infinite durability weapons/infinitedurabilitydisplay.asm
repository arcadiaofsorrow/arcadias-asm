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
    .short 0x3608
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
    mov r1, #8
    tst r0, r1
    bne StatScreenInfiniteDurability

    mov r0, r7
    add r0, #0x18
    mov r1, r4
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
    add r6, #1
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
.global PickUnitsDurabilityHook
.type PickUnitsDurabilityHook, %function
PickUnitsDurabilityHook:
    mov r1, r5
    push {r0-r3}
    mov r0, r4
    ldr r3, =0x0801756D
    bl PickUnitsCallR3

    mov r1, #0x08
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
