; ============================================================================
; calc_step1.asm -- scientific calculator, step 1
;
; Fixed program, no external input.  All data are signed Q16.16 fixed point
; (value = bit pattern / 65536).  The final result is converted to a decimal
; integer scaled by 10000 and left in $v0 (r2).
;
; Extended R-type instructions (op = 000000):
;   funct   mnemonic     operation
;   0x30    qmul rd,rs,rt    rd = rs * rt
;   0x31    qdiv rd,rs,rt    rd = rs / rt
;   0x32    qpow rd,rs,rt    rd = rs ^ rt
;   0x33    qsin rd,rs       rd = sin(rs)
;   0x34    qcos rd,rs       rd = cos(rs)
;   0x35    qexp rd,rs       rd = e ^ rs
;   0x36    qln  rd,rs       rd = ln(rs)
;   0x37    qsqrt rd,rs      rd = sqrt(rs)
;
; Expression:
;   R = (sin(1)^2 + cos(1)^2) * ln(e^1) * sqrt(2^2) * (10/4) * (2*3)
;     = 1 * 1 * 2 * 2.5 * 6 = 30.0
;   display = R * 10000 = 300000  (means 30.0000)
; ============================================================================

        .text
        .org 0

; ---- constants -------------------------------------------------------------
0x00:   lui     $t0, 1              ; $t0 = 1.0
0x04:   lui     $t1, 10             ; $t1 = 10.0
0x08:   lui     $t2, 4              ; $t2 = 4.0
0x0c:   lui     $t3, 2              ; $t3 = 2.0
0x10:   lui     $t4, 3              ; $t4 = 3.0
0x14:   addi    $t5, $zero, 10000   ; $t5 = 10000 (decimal scale)

; ---- sin / cos and sin^2 + cos^2 ------------------------------------------
0x18:   qsin    $s0, $t0            ; $s0 = sin(1.0)
0x1c:   qcos    $s1, $t0            ; $s1 = cos(1.0)
0x20:   qmul    $s2, $s0, $s0       ; $s2 = sin^2(1.0)
0x24:   qmul    $s3, $s1, $s1       ; $s3 = cos^2(1.0)
0x28:   add     $s4, $s2, $s3       ; $s4 = 1.0

; ---- e / ln ----------------------------------------------------------------
0x2c:   qexp    $s5, $t0            ; $s5 = e^1
0x30:   qln     $s6, $s5            ; $s6 = ln(e^1) = 1.0

; ---- power / square root ---------------------------------------------------
0x34:   qpow    $s7, $t3, $t3       ; $s7 = 2^2 = 4.0
0x38:   qsqrt   $t7, $s7            ; $t7 = sqrt(4.0) = 2.0

; ---- division / multiplication --------------------------------------------
0x3c:   qdiv    $t8, $t1, $t2       ; $t8 = 10/4 = 2.5
0x40:   qmul    $t9, $t3, $t4       ; $t9 = 2*3 = 6.0

; ---- combine: 1 * 1 * 2 * 2.5 * 6 = 30.0 ----------------------------------
0x44:   qmul    $t6, $s4, $s6       ; 1 * 1 = 1.0
0x48:   qmul    $t6, $t6, $t7       ; * 2 = 2.0
0x4c:   qmul    $t6, $t6, $t8       ; * 2.5 = 5.0
0x50:   qmul    $t6, $t6, $t9       ; * 6 = 30.0
0x54:   qmul    $v0, $t6, $t5       ; decimal scaled: 30.0 * 10000

; ---- halt (self loop) ------------------------------------------------------
0x58:   j       0x58
0x5c:   nop

; rest of the instruction memory is padded with nop (00000000) to 64 words
