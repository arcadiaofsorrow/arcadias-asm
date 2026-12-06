
.thumb
.align 2

.macro call_abs target
    push {r3}
    ldr r3, =\target
    mov r12, r3
    pop {r3}
    bl CallR12
.endm

.global PassiveLabelHook
.type PassiveLabelHook, %function
PassiveLabelHook:
    push {r4-r7, lr}
    mov r7, r0
    ldr r4, =0x0203E7AC

    mov r0, r7
    call_abs 0x08017549
    call_abs 0x08016E21
    mov r3, r0
    mov r0, r4
    mov r1, #0
    mov r2, #8
    call_abs 0x08004481

    mov r0, r4
    mov r1, #0x2F
    mov r2, #8
    ldr r3, =0x0500
    bl InsertStringById
    mov r0, r4
    mov r1, #0x5C
    mov r2, #8
    ldr r3, =0x0502
    bl InsertStringById

    add r4, #8
    mov r0, r4
    mov r1, #0
    mov r2, #8
    ldr r3, =0x0503
    bl InsertStringById
    mov r0, r4
    mov r1, #0x2F
    mov r2, #8
    ldr r3, =0x04F4
    bl InsertStringById
    mov r0, r4
    mov r1, #0x59
    mov r2, #8
    ldr r3, =0x0501
    bl InsertStringById

    mov r0, r7
    bl GetPassiveMode
    cmp r0, #1
    beq DrawAvoidDodgeLabels
    cmp r0, #2
    beq DrawDefResLabels
    b ReturnLabels

DrawAvoidDodgeLabels:
    ldr r3, =AvoLabelTextId
    ldrh r3, [r3]
    mov r0, r4
    sub r0, #8
    mov r1, #0x88
    mov r2, #8
    bl InsertStringById
    ldr r3, =DgeLabelTextId
    ldrh r3, [r3]
    mov r0, r4
    mov r1, #0x88
    mov r2, #8
    bl InsertStringById
    b ReturnLabels

DrawDefResLabels:
    mov r0, r4
    sub r0, #8
    mov r1, #0x90
    mov r2, #8
    ldr r3, =DefLabelTextId
    ldrh r3, [r3]
    bl InsertStringById
    mov r0, r4
    mov r1, #0x90
    mov r2, #8
    ldr r3, =ResLabelTextId
    ldrh r3, [r3]
    bl InsertStringById

ReturnLabels:
    mov r0, #2
    pop {r4-r7}
    pop {r1}
    bx r1
    .ltorg

.global PassiveStatsHook
.type PassiveStatsHook, %function
PassiveStatsHook:
    push {r4-r7, lr}
    mov r5, r0
    ldr r4, =0x0203E7AC

    mov r0, r5
    call_abs 0x08016D95
    mov r3, r0
    mov r0, r4
    mov r1, #0x20
    mov r2, #7
    call_abs 0x08004481

    mov r0, r5
    call_abs 0x08016CC9
    mov r3, r0
    mov r0, r4
    mov r1, #0x43
    mov r2, #7
    call_abs 0x08004481

    mov r0, r5
    call_abs 0x0801760D
    lsl r0, r0, #24
    asr r0, r0, #24
    mov r3, r0
    mov r0, r4
    mov r1, #0x78
    mov r2, #7
    bl DrawSignedValue

    mov r6, r4
    add r6, #8

    mov r0, r5
    call_abs 0x080175DD
    lsl r0, r0, #24
    asr r0, r0, #24
    mov r3, r0
    mov r0, r6
    mov r1, #0x20
    mov r2, #7
    bl DrawSignedValue

    mov r0, r5
    call_abs 0x080175F5
    lsl r0, r0, #24
    asr r0, r0, #24
    mov r3, r0
    mov r0, r6
    mov r1, #0x4D
    mov r2, #7
    bl DrawSignedValue

    mov r0, r5
    call_abs 0x08017625
    lsl r0, r0, #24
    asr r0, r0, #24
    mov r3, r0
    mov r0, r6
    mov r1, #0x78
    mov r2, #7
    bl DrawSignedValue

    mov r0, r5
    bl GetPassiveMode
    cmp r0, #1
    beq DrawAvoidDodgeValues
    cmp r0, #2
    beq DrawDefResValues
    b ReturnStats

DrawAvoidDodgeValues:
    mov r0, r5
    bl GetWeaponTables
    cmp r0, #0
    beq ReturnStats
    mov r1, r5
    lsl r1, r1, #24
    lsr r1, r1, #24
    ldsb r3, [r0, r1]
    mov r0, r4
    mov r1, #0xB3
    mov r2, #7
    bl DrawSignedValue

    mov r0, r5
    bl GetWeaponTables
    cmp r1, #0
    beq ReturnStats
    mov r2, r5
    lsl r2, r2, #24
    lsr r2, r2, #24
    ldsb r3, [r1, r2]
    mov r0, r6
    mov r1, #0xB3
    mov r2, #7
    bl DrawSignedValue
    b ReturnStats

DrawDefResValues:
    mov r0, r5
    call_abs 0x080164B1
    mov r3, r0
    mov r0, r4
    mov r1, #0xB3
    mov r2, #7
    bl DrawSignedValue

    mov r0, r5
    call_abs 0x080164E1
    mov r3, r0
    mov r0, r6
    mov r1, #0xB3
    mov r2, #7
    bl DrawSignedValue

ReturnStats:
    mov r0, #2
    pop {r4-r7}
    pop {r1}
    bx r1
    .ltorg

.global HelpDialog_CalcStringWidthAndHeight
.type HelpDialog_CalcStringWidthAndHeight, %function
HelpDialog_CalcStringWidthAndHeight:
    push {r4-r7, lr}
    mov r6, r0
    mov r4, r1
    mov r5, r2

    add r4, #0x0F
    mov r0, #0xF0
    and r4, r0

    mov r0, r6
    add r0, #0x4E
    ldrh r0, [r0]
    call_abs 0x080892D1
    mov r7, r0

    cmp r7, #2
    beq StaffSizing
    cmp r7, #1
    beq WeaponSizing
    cmp r7, #3
    beq SpecialItemSizing
    b StoreDimensions

WeaponSizing:
    cmp r4, #0x8F
    bhi MeasureWeaponDescription
    mov r4, #0x90

MeasureWeaponDescription:
    mov r0, r6
    add r0, #0x4C
    ldrh r0, [r0]
    call_abs 0x0800A241
    call_abs 0x08003EDD
    cmp r0, #8
    ble AddShortWeaponHeight
    add r5, #0x20
    b CheckFourthColumnWidth

AddShortWeaponHeight:
    add r5, #0x10

CheckFourthColumnWidth:
    mov r0, r6
    add r0, #0x4E
    ldrh r0, [r0]
    bl GetPassiveMode
    cmp r0, #0
    beq StoreDimensions
    cmp r4, #0xC0
    bge StoreDimensions
    mov r4, #0xC0
    b StoreDimensions

StaffSizing:
    cmp r4, #0x5F
    bhi AddStaffHeight
    mov r4, #0x60
AddStaffHeight:
    add r5, #0x10
    b StoreDimensions

SpecialItemSizing:
    mov r4, #0x80
    add r5, #0x10

StoreDimensions:
    mov r0, r6
    add r0, #0x44
    strh r4, [r0]
    add r0, #2
    strh r5, [r0]
    pop {r4-r7}
    pop {r1}
    bx r1
    .ltorg

.global GetPassiveMode
GetPassiveMode:
    push {r4-r5, lr}
    mov r4, r0

    mov r0, r4
    bl GetWeaponTables
    cmp r0, #0
    beq CheckDefRes
    mov r2, r4
    lsl r2, r2, #24
    lsr r2, r2, #24
    ldsb r3, [r0, r2]
    cmp r3, #0
    bne ReturnAvoidDodgeMode
    ldsb r3, [r1, r2]
    cmp r3, #0
    bne ReturnAvoidDodgeMode

CheckDefRes:
    mov r0, r4
    call_abs 0x080164B1
    mov r5, r0
    mov r0, r4
    call_abs 0x080164E1
    cmp r5, #0
    bne ReturnDefResMode
    cmp r0, #0
    bne ReturnDefResMode
    mov r0, #0
    b ReturnPassiveMode

ReturnDefResMode:
    mov r0, #2
    b ReturnPassiveMode

ReturnAvoidDodgeMode:
    mov r0, #1

ReturnPassiveMode:
    pop {r4-r5}
    pop {r1}
    bx r1
    .ltorg

.global GetWeaponTables
GetWeaponTables:
    push {r4-r5, lr}
    ldr r4, =0x0802ABE4
    ldrh r0, [r4]
    ldr r1, =0x4B00
    cmp r0, r1
    bne TablesAbsent
    ldrh r0, [r4, #2]
    ldr r1, =0x4718
    cmp r0, r1
    bne TablesAbsent

    ldr r4, [r4, #4]
    mov r1, #1
    bic r4, r1
    mov r1, #3
    tst r4, r1
    bne TablesAbsent
    ldr r0, =0x08000010
    cmp r4, r0
    blo TablesAbsent
    ldr r0, =0x09FFFD00
    cmp r4, r0
    bhi TablesAbsent

    mov r1, #0x10
    sub r4, r1
    ldr r0, [r4]
    ldr r1, =0x57414447
    cmp r0, r1
    bne TablesAbsent
    ldr r0, [r4, #4]
    ldr r1, =0x00010000
    cmp r0, r1
    bne TablesAbsent

    ldr r0, [r4, #8]
    cmp r0, #0x10
    blo TablesAbsent
    ldr r1, [r4, #12]
    sub r1, r1, r0
    ldr r2, =0x100
    cmp r1, r2
    bne TablesAbsent
    add r0, r4
    cmp r0, r4
    blo TablesAbsent
    ldr r2, =0x09FFFE00
    cmp r0, r2
    bhi TablesAbsent
    mov r1, r0
    add r1, #0x80
    add r1, #0x80
    b ReturnTables
TablesAbsent:
    mov r0, #0
    mov r1, #0
ReturnTables:
    pop {r4-r5}
    pop {r2}
    bx r2
    .ltorg

.global DrawSignedValue
.type DrawSignedValue, %function
DrawSignedValue:
    push {r4-r7, lr}
    mov r4, r0
    mov r5, r1
    mov r6, r2
    mov r7, r3
    cmp r7, #0
    bge DrawMagnitude
    neg r7, r7

    ldr r0, =0x053A
    call_abs 0x0800A241
    mov r3, r0
    mov r0, r4
    mov r1, r5

    sub r1, #0x08
    cmp r7, #10
    blo DrawMinusSign
    sub r1, #0x08
    cmp r7, #100
    blo DrawMinusSign
    sub r1, #0x08

DrawMinusSign:
    mov r2, r6
    call_abs 0x08004481

DrawMagnitude:
    mov r0, r4
    mov r1, r5
    mov r2, r6
    mov r3, r7
    call_abs 0x080044A5
    pop {r4-r7}
    pop {r1}
    bx r1
    .ltorg

.global InsertStringById
.type InsertStringById, %function
InsertStringById:
    push {r4-r6, lr}
    mov r4, r0
    mov r5, r1
    mov r6, r2
    mov r0, r3
    call_abs 0x0800A241
    mov r3, r0
    mov r0, r4
    mov r1, r5
    mov r2, r6
    call_abs 0x08004481
    pop {r4-r6}
    pop {r1}
    bx r1
    .ltorg

.global AvoLabelTextId
AvoLabelTextId:
    .short 0
.global DgeLabelTextId
DgeLabelTextId:
    .short 0

.align 2
.thumb_func
CallR12:
    bx r12

.align 2
.global DefLabelTextId, ResLabelTextId
DefLabelTextId: .short 0x04EF
ResLabelTextId: .short 0x04F0
