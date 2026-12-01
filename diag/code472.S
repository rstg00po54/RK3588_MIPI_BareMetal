/* SPDX-License-Identifier: GPL-2.0-only */
/* RK3588 CODE472 diagnostic: stackless, position independent, UART2 inherited. */
.section .text.boot,"ax",%progbits
.global _start
_start:
    msr daifset, #0xf
    movz x19, #0xfeb5, lsl #16
    adr x0, banner
    bl puts
    adr x0, _start
    mov w1, #16
    bl hex
    adr x0, elmsg
    bl puts
    mrs x0, CurrentEL
    lsr x0, x0, #2
    mov w1, #1
    bl hex
    adr x0, newline
    bl puts
    adr x20, regs
    adr x21, regs_end
1:  cmp x20, x21
    b.hs 2f
    ldr w22, [x20], #4
    mov x0, x22
    mov w1, #8
    bl hex
    adr x0, equals
    bl puts
    /* Address is printed before the read, for fault/hang localization. */
    dsb sy
    ldr w0, [x22]
    dsb sy
    mov w1, #8
    bl hex
    adr x0, newline
    bl puts
    b 1b
2:  adr x0, done
    bl puts
3:  wfe
    b 3b
/* UART THRE bounded polling; x0 is character. Clobbers x1,x2 only. */
putc:
    mov w2, #0x8000
4:  ldr w1, [x19, #0x14]
    tbnz w1, #5, 5f
    subs w2, w2, #1
    b.ne 4b
    ret
5:  str w0, [x19]
    ret
puts:
    mov x9, x30
    mov x10, x0
6:  ldrb w0, [x10], #1
    cbz w0, 7f
    bl putc
    b 6b
7:  ret x9
/* x0 value, w1 digits (1..16). */
hex:
    mov x11, x30
    mov x12, x0
    mov w13, w1
    adr x14, digits
8:  subs w13, w13, #1
    lsl w15, w13, #2
    lsr x0, x12, x15
    and x0, x0, #15
    ldrb w0, [x14, x0]
    bl putc
    cbnz w13, 8b
    ret x11
banner: .asciz "\r\n[MIPI-CODE472] PC=0x"
elmsg: .asciz " EL="
newline: .asciz "\r\n"
equals: .asciz " = "
done: .asciz "[MIPI-CODE472] END; no display writes\r\n"
digits: .ascii "0123456789abcdef"
.balign 4
regs:
    .word 0xfd8d8150,0xfd8d8290,0xfd8d81f8
    .word 0xfd8d810c,0xfd8d8118,0xfd8d8120
    .word 0xfd7c08d4,0xfd7c08d0,0xfd7c0804
    .word 0xfd7c080c,0xfd7c0810,0xfd7f0810,0xfd7f0338
    .word 0xfd7c04c8,0xfd7c04cc,0xfd7c0ad4
    .word 0xfd7c0a0c,0xfd7c0a10,0xfd7f0a10
    /* VOP memory chain and PLL mode/M/P/S/K/lock snapshots. */
    .word 0xfd8d81f0,0xfd7c0280
    .word 0xfd7c01c0,0xfd7c01c4,0xfd7c01c8,0xfd7c01d8
    .word 0xfd7c01a0,0xfd7c01a4,0xfd7c01a8,0xfd7c01b8
    .word 0xfd7c0160,0xfd7c0164,0xfd7c0168,0xfd7c0178
    .word 0xfd7c0180,0xfd7c0184,0xfd7c0188,0xfd7c0198
regs_end:
