# 6.1 sum 1..100 (single-cycle MIPS subset)
        addi $t0, $0, 0        # sum = 0
        addi $t1, $0, 1        # i = 1
        addi $t2, $0, 101      # limit = 101
loop:   add  $t0, $t0, $t1     # sum += i
        addi $t1, $t1, 1       # i++
        beq  $t1, $t2, done    # i == 101 -> done
        j    loop
done:   add  $s1, $t0, $0      # s1 = sum (result)
