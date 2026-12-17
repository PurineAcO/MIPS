# 6.2 bubble sort of 10 numbers (each <= 31), single-cycle MIPS subset
# a[0..9] = {17,5,23,1,30,12,8,27,3,19}, stored in dmem at 0x00..0x24

# ---- initialize the array
        addi $t0, $0, 17
        sw   $t0, 0($0)
        addi $t0, $0, 5
        sw   $t0, 4($0)
        addi $t0, $0, 23
        sw   $t0, 8($0)
        addi $t0, $0, 1
        sw   $t0, 12($0)
        addi $t0, $0, 30
        sw   $t0, 16($0)
        addi $t0, $0, 12
        sw   $t0, 20($0)
        addi $t0, $0, 8
        sw   $t0, 24($0)
        addi $t0, $0, 27
        sw   $t0, 28($0)
        addi $t0, $0, 3
        sw   $t0, 32($0)
        addi $t0, $0, 19
        sw   $t0, 36($0)

# ---- bubble sort
        addi $t0, $0, 0         # pass = 0
        addi $t6, $0, 9         # N-1 = 9
outer:  addi $t1, $0, 0         # p = 0 (byte offset)
        addi $t2, $0, 9         # inner count = 9
inner:  lw   $t3, 0($t1)        # t3 = a[j]
        lw   $t4, 4($t1)        # t4 = a[j+1]
        slt  $t5, $t4, $t3      # a[j+1] < a[j] ?
        beq  $t5, $0, noswap    # no -> skip swap
        sw   $t4, 0($t1)        # swap
        sw   $t3, 4($t1)
noswap: addi $t1, $t1, 4        # p += 4
        addi $t2, $t2, -1       # count--
        bne  $t2, $0, inner
        # refresh the 10 display registers once per pass
        lw   $s0, 0($0)
        lw   $s1, 4($0)
        lw   $s2, 8($0)
        lw   $s3, 12($0)
        lw   $s4, 16($0)
        lw   $s5, 20($0)
        lw   $s6, 24($0)
        lw   $s7, 28($0)
        lw   $t8, 32($0)
        lw   $t9, 36($0)
        addi $t0, $t0, 1        # pass++
        bne  $t0, $t6, outer    # pass != 9 -> next pass
done:   j    done               # stay at the result
