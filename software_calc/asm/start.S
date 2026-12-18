    .set noreorder
    .section .text.start,"ax",@progbits
    .globl _start
    .ent _start
_start:
    li      $sp, 0x80001F00
    la      $k0, __bss_start
    la      $k1, __bss_end

1:  beq     $k0, $k1, 2f
    nop
    sw      $zero, 0($k0)
    addiu   $k0, $k0, 4
    j       1b
    nop

2:  jal     main
    nop

3:  j       3b
    nop
    .end _start
