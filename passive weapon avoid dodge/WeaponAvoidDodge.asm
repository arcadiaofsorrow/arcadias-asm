.thumb
.align 2

.global WeaponAvoidDodgeDescriptor
WeaponAvoidDodgeDescriptor:
    .word 0x57414447
    .word 0x00010000
    .word WeaponAvoidTable - WeaponAvoidDodgeDescriptor
    .word WeaponDodgeTable - WeaponAvoidDodgeDescriptor

.align 2
.global NewBattleLoadAvoid
NewBattleLoadAvoid:
    push {r4, lr}
    mov r4, r0

    mov r0, r4
    add r0, #0x5E
    mov r1, #0
    ldrsh r0, [r0, r1]
    lsl r0, r0, #1

    mov r1, r4
    add r1, #0x57
    ldrb r1, [r1]
    lsl r1, r1, #24
    asr r1, r1, #24
    add r0, r1

    mov r1, #0x19
    ldsb r1, [r4, r1]
    add r0, r1

    mov r1, r4
    add r1, #0x4A
    ldrh r1, [r1]
    lsl r1, r1, #24
    lsr r1, r1, #24
    adr r2, WeaponAvoidTable
    ldsb r2, [r2, r1]
    add r0, r2

    cmp r0, #0
    bge 1f
    mov r0, #0
1:
    mov r1, r4
    add r1, #0x62
    strh r0, [r1]
    pop {r4}
    pop {r0}
    bx r0

.align 2
.global NewBattleLoadDodge
NewBattleLoadDodge:
    push {r4, lr}
    mov r4, r0

    mov r1, #0x19
    ldsb r0, [r4, r1]

    mov r1, r4
    add r1, #0x4A
    ldrh r1, [r1]
    lsl r1, r1, #24
    lsr r1, r1, #24
    adr r2, WeaponDodgeTable
    ldsb r2, [r2, r1]
    add r0, r2

    cmp r0, #0
    bge 1f
    mov r0, #0
1:
    mov r1, r4
    add r1, #0x68
    strh r0, [r1]
    pop {r4}
    pop {r0}
    bx r0


.align 2
.global WeaponAvoidTable
WeaponAvoidTable:
    .space 0x100, 0

.align 2
.global WeaponDodgeTable
WeaponDodgeTable:
    .space 0x100, 0
