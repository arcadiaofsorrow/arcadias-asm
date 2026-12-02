.thumb

.equ ExecTonic,                      0x08FFFC01
.equ Proc_StartBlocking,             0x08002CE1
.equ ProcScr_TonicBarrierController, 0x08BA9600

TonicBarrierIERBridge:
    push {r4-r7, lr}
    mov  r7, r6
    mov  r0, r7
    ldr  r3, =ExecTonic
    mov  lr, r3
    .short 0xF800
    ldr  r0, =ProcScr_TonicBarrierController
    mov  r1, r7
    ldr  r3, =Proc_StartBlocking
    mov  lr, r3
    .short 0xF800
    pop  {r4-r7}
    pop  {r0}
    ldr  r3, =0x0802FFA3
    bx   r3
.align 2
.pool
