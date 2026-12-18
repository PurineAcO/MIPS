	.text
	.section	.mdebug.abi32,"",@progbits
	.nan	legacy
	.text
	.file	"mips_calc.c"
	.globl	main                            # -- Begin function main
	.p2align	2
	.type	main,@function
	.set	nomicromips
	.set	nomips16
	.ent	main
main:                                   # @main
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	jal	init_math_tables
	nop
	jal	reset_all
	nop
	j	$BB0_1
	nop
$BB0_1:                                 # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	j	$BB0_2
	nop
$BB0_2:                                 #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	jal	hw_key_available
	nop
	bnez	$2, $BB0_5
	nop
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=2
	j	$BB0_4
	nop
$BB0_4:                                 #   in Loop: Header=BB0_2 Depth=2
	j	$BB0_2
	nop
$BB0_5:                                 #   in Loop: Header=BB0_1 Depth=1
	jal	hw_key_read
	nop
	move	$4, $2
	jal	calc_handle_key
	nop
	j	$BB0_1
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	main
$func_end0:
	.size	main, ($func_end0)-main
                                        # -- End function
	.p2align	2                               # -- Begin function init_math_tables
	.type	init_math_tables,@function
	.set	nomicromips
	.set	nomips16
	.ent	init_math_tables
init_math_tables:                       # @init_math_tables
	.frame	$fp,8,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -8
	sw	$ra, 4($sp)                     # 4-byte Folded Spill
	sw	$fp, 0($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(atan_q20)
	lui	$2, 12
	ori	$2, $2, 37118
	sw	$2, %lo(atan_q20)($1)
	addiu	$4, $1, %lo(atan_q20)
	lui	$1, 7
	ori	$1, $1, 27418
	sw	$1, 4($4)
	lui	$1, 3
	ori	$1, $1, 60271
	sw	$1, 8($4)
	lui	$3, 1
	ori	$1, $3, 64860
	sw	$1, 12($4)
	ori	$1, $zero, 65451
	sw	$1, 16($4)
	addiu	$1, $zero, 32757
	sw	$1, 20($4)
	addiu	$1, $zero, 16383
	sw	$1, 24($4)
	addiu	$1, $zero, 8192
	sw	$1, 28($4)
	addiu	$2, $zero, 4096
	sw	$2, 32($4)
	addiu	$2, $zero, 2048
	sw	$2, 36($4)
	addiu	$2, $zero, 1024
	sw	$2, 40($4)
	addiu	$2, $zero, 512
	sw	$2, 44($4)
	addiu	$2, $zero, 256
	sw	$2, 48($4)
	addiu	$2, $zero, 128
	sw	$2, 52($4)
	addiu	$2, $zero, 64
	sw	$2, 56($4)
	addiu	$2, $zero, 32
	sw	$2, 60($4)
	addiu	$2, $zero, 16
	sw	$2, 64($4)
	addiu	$2, $zero, 8
	sw	$2, 68($4)
	addiu	$2, $zero, 4
	sw	$2, 72($4)
	addiu	$2, $zero, 2
	sw	$2, 76($4)
	addiu	$2, $zero, 1
	sw	$2, 80($4)
	lui	$2, %hi(recip)
	sw	$zero, %lo(recip)($2)
	addiu	$2, $2, %lo(recip)
	sw	$3, 4($2)
	ori	$3, $zero, 32768
	sw	$3, 8($2)
	addiu	$3, $zero, 21845
	sw	$3, 12($2)
	addiu	$3, $zero, 16384
	sw	$3, 16($2)
	addiu	$3, $zero, 13107
	sw	$3, 20($2)
	addiu	$3, $zero, 10923
	sw	$3, 24($2)
	addiu	$3, $zero, 9362
	sw	$3, 28($2)
	sw	$1, 32($2)
	addiu	$1, $zero, 7282
	sw	$1, 36($2)
	addiu	$1, $zero, 6554
	sw	$1, 40($2)
	addiu	$1, $zero, 5958
	sw	$1, 44($2)
	move	$sp, $fp
	lw	$fp, 0($sp)                     # 4-byte Folded Reload
	lw	$ra, 4($sp)                     # 4-byte Folded Reload
	addiu	$sp, $sp, 8
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	init_math_tables
$func_end1:
	.size	init_math_tables, ($func_end1)-init_math_tables
                                        # -- End function
	.p2align	2                               # -- Begin function reset_all
	.type	reset_all,@function
	.set	nomicromips
	.set	nomips16
	.ent	reset_all
reset_all:                              # @reset_all
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	jal	clear_input
	nop
	lui	$1, %hi(calc_state)
	sw	$zero, %lo(calc_state)($1)
	lui	$1, %hi(parsed_is_eq)
	sw	$zero, %lo(parsed_is_eq)($1)
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	addiu	$6, $zero, 0
	move	$4, $6
	move	$5, $6
	jal	put_result
	nop
	jal	hw_key_flush
	nop
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	reset_all
$func_end2:
	.size	reset_all, ($func_end2)-reset_all
                                        # -- End function
	.p2align	2                               # -- Begin function hw_key_available
	.type	hw_key_available,@function
	.set	nomicromips
	.set	nomips16
	.ent	hw_key_available
hw_key_available:                       # @hw_key_available
	.frame	$fp,8,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -8
	sw	$ra, 4($sp)                     # 4-byte Folded Spill
	sw	$fp, 0($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, 65535
	lw	$1, 0($1)
	nop
	andi	$2, $1, 1
	move	$sp, $fp
	lw	$fp, 0($sp)                     # 4-byte Folded Reload
	lw	$ra, 4($sp)                     # 4-byte Folded Reload
	addiu	$sp, $sp, 8
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	hw_key_available
$func_end3:
	.size	hw_key_available, ($func_end3)-hw_key_available
                                        # -- End function
	.p2align	2                               # -- Begin function calc_handle_key
	.type	calc_handle_key,@function
	.set	nomicromips
	.set	nomips16
	.ent	calc_handle_key
calc_handle_key:                        # @calc_handle_key
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 20($fp)
	lw	$1, 20($fp)
	addiu	$2, $zero, 28
	bne	$1, $2, $BB4_3
	nop
# %bb.1:
	j	$BB4_2
	nop
$BB4_2:
	jal	reset_all
	nop
	j	$BB4_21
	nop
$BB4_3:
	lw	$1, 20($fp)
	nop
	slt	$k0, $1, $zero
	bne	$k0, $zero, $BB4_7
	nop
# %bb.4:
	j	$BB4_5
	nop
$BB4_5:
	lw	$1, 20($fp)
	nop
	slti	$1, $1, 32
	bnez	$1, $BB4_8
	nop
# %bb.6:
	j	$BB4_7
	nop
$BB4_7:
	j	$BB4_21
	nop
$BB4_8:
	lui	$1, %hi(calc_state)
	lw	$1, %lo(calc_state)($1)
	addiu	$2, $zero, 2
	bne	$1, $2, $BB4_11
	nop
# %bb.9:
	j	$BB4_10
	nop
$BB4_10:
	j	$BB4_21
	nop
$BB4_11:
	lui	$1, %hi(calc_state)
	lw	$1, %lo(calc_state)($1)
	addiu	$2, $zero, 3
	bne	$1, $2, $BB4_17
	nop
# %bb.12:
	j	$BB4_13
	nop
$BB4_13:
	lw	$1, 20($fp)
	addiu	$2, $zero, 12
	bne	$1, $2, $BB4_16
	nop
# %bb.14:
	j	$BB4_15
	nop
$BB4_15:
	j	$BB4_21
	nop
$BB4_16:
	jal	clear_input
	nop
	lui	$1, %hi(calc_state)
	sw	$zero, %lo(calc_state)($1)
	j	$BB4_17
	nop
$BB4_17:
	lui	$1, %hi(calc_state)
	lw	$1, %lo(calc_state)($1)
	addiu	$2, $zero, 1
	bne	$1, $2, $BB4_20
	nop
# %bb.18:
	j	$BB4_19
	nop
$BB4_19:
	lw	$4, 20($fp)
	nop
	jal	process_init_key
	nop
	j	$BB4_21
	nop
$BB4_20:
	lw	$4, 20($fp)
	nop
	jal	process_input_key
	nop
	j	$BB4_21
	nop
$BB4_21:
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	calc_handle_key
$func_end4:
	.size	calc_handle_key, ($func_end4)-calc_handle_key
                                        # -- End function
	.p2align	2                               # -- Begin function hw_key_read
	.type	hw_key_read,@function
	.set	nomicromips
	.set	nomips16
	.ent	hw_key_read
hw_key_read:                            # @hw_key_read
	.frame	$fp,8,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -8
	sw	$ra, 4($sp)                     # 4-byte Folded Spill
	sw	$fp, 0($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, 65535
	ori	$1, $1, 4
	lw	$1, 0($1)
	nop
	andi	$2, $1, 31
	move	$sp, $fp
	lw	$fp, 0($sp)                     # 4-byte Folded Reload
	lw	$ra, 4($sp)                     # 4-byte Folded Reload
	addiu	$sp, $sp, 8
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	hw_key_read
$func_end5:
	.size	hw_key_read, ($func_end5)-hw_key_read
                                        # -- End function
	.p2align	2                               # -- Begin function clear_input
	.type	clear_input,@function
	.set	nomicromips
	.set	nomips16
	.ent	clear_input
clear_input:                            # @clear_input
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(tok_count)
	sw	$zero, %lo(tok_count)($1)
	lui	$1, %hi(rpn_count)
	sw	$zero, %lo(rpn_count)($1)
	lui	$1, %hi(lex_bad)
	sw	$zero, %lo(lex_bad)($1)
	lui	$1, %hi(init_neg)
	sw	$zero, %lo(init_neg)($1)
	jal	num_reset
	nop
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	clear_input
$func_end6:
	.size	clear_input, ($func_end6)-clear_input
                                        # -- End function
	.p2align	2                               # -- Begin function put_result
	.type	put_result,@function
	.set	nomicromips
	.set	nomips16
	.ent	put_result
put_result:                             # @put_result
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 12($fp)
	sw	$5, 8($fp)
	sw	$6, 4($fp)
	lw	$1, 12($fp)
	lui	$2, %hi(out_re)
	sw	$1, %lo(out_re)($2)
	lw	$1, 8($fp)
	lui	$2, %hi(out_im)
	sw	$1, %lo(out_im)($2)
	lw	$1, 4($fp)
	nop
	andi	$1, $1, 3
	lui	$2, %hi(out_status)
	sw	$1, %lo(out_status)($2)
	lw	$1, 12($fp)
	lui	$2, 65535
	ori	$3, $2, 16
	sw	$1, 0($3)
	lw	$1, 8($fp)
	ori	$3, $2, 20
	sw	$1, 0($3)
	lw	$1, 4($fp)
	nop
	andi	$1, $1, 3
	ori	$2, $2, 24
	sw	$1, 0($2)
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	put_result
$func_end7:
	.size	put_result, ($func_end7)-put_result
                                        # -- End function
	.p2align	2                               # -- Begin function hw_key_flush
	.type	hw_key_flush,@function
	.set	nomicromips
	.set	nomips16
	.ent	hw_key_flush
hw_key_flush:                           # @hw_key_flush
	.frame	$fp,8,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -8
	sw	$ra, 4($sp)                     # 4-byte Folded Spill
	sw	$fp, 0($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, 65535
	ori	$2, $1, 12
	addiu	$1, $zero, 1
	sw	$1, 0($2)
	move	$sp, $fp
	lw	$fp, 0($sp)                     # 4-byte Folded Reload
	lw	$ra, 4($sp)                     # 4-byte Folded Reload
	addiu	$sp, $sp, 8
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	hw_key_flush
$func_end8:
	.size	hw_key_flush, ($func_end8)-hw_key_flush
                                        # -- End function
	.p2align	2                               # -- Begin function num_reset
	.type	num_reset,@function
	.set	nomicromips
	.set	nomips16
	.ent	num_reset
num_reset:                              # @num_reset
	.frame	$fp,8,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -8
	sw	$ra, 4($sp)                     # 4-byte Folded Spill
	sw	$fp, 0($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(num_active)
	sw	$zero, %lo(num_active)($1)
	lui	$1, %hi(num_seen_dot)
	sw	$zero, %lo(num_seen_dot)($1)
	lui	$1, %hi(num_has_digit)
	sw	$zero, %lo(num_has_digit)($1)
	lui	$1, %hi(num_digit_count)
	sw	$zero, %lo(num_digit_count)($1)
	lui	$1, %hi(num_frac_count)
	sw	$zero, %lo(num_frac_count)($1)
	lui	$1, %hi(num_mantissa)
	sw	$zero, %lo(num_mantissa)($1)
	move	$sp, $fp
	lw	$fp, 0($sp)                     # 4-byte Folded Reload
	lw	$ra, 4($sp)                     # 4-byte Folded Reload
	addiu	$sp, $sp, 8
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	num_reset
$func_end9:
	.size	num_reset, ($func_end9)-num_reset
                                        # -- End function
	.p2align	2                               # -- Begin function process_init_key
	.type	process_init_key,@function
	.set	nomicromips
	.set	nomips16
	.ent	process_init_key
process_init_key:                       # @process_init_key
	.frame	$fp,40,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -40
	sw	$ra, 36($sp)                    # 4-byte Folded Spill
	sw	$fp, 32($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 28($fp)
	lw	$4, 28($fp)
	addiu	$5, $fp, 20
	jal	map_key
	nop
	sw	$2, 24($fp)
	lw	$1, 24($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB10_3
	nop
# %bb.1:
	j	$BB10_2
	nop
$BB10_2:
	j	$BB10_47
	nop
$BB10_3:
	lw	$1, 24($fp)
	nop
	bnez	$1, $BB10_9
	nop
# %bb.4:
	j	$BB10_5
	nop
$BB10_5:
	lw	$4, 20($fp)
	nop
	jal	handle_digit
	nop
	bnez	$2, $BB10_8
	nop
# %bb.6:
	j	$BB10_7
	nop
$BB10_7:
	jal	enter_error
	nop
	j	$BB10_8
	nop
$BB10_8:
	j	$BB10_47
	nop
$BB10_9:
	lw	$1, 24($fp)
	addiu	$2, $zero, 1
	bne	$1, $2, $BB10_12
	nop
# %bb.10:
	j	$BB10_11
	nop
$BB10_11:
	jal	handle_dot
	nop
	j	$BB10_47
	nop
$BB10_12:
	lw	$1, 24($fp)
	addiu	$2, $zero, 4
	bne	$1, $2, $BB10_28
	nop
# %bb.13:
	j	$BB10_14
	nop
$BB10_14:
	lw	$1, 20($fp)
	addiu	$2, $zero, 5
	bne	$1, $2, $BB10_27
	nop
# %bb.15:
	j	$BB10_16
	nop
$BB10_16:
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	bnez	$1, $BB10_25
	nop
# %bb.17:
	j	$BB10_18
	nop
$BB10_18:
	lui	$1, %hi(num_has_digit)
	lw	$1, %lo(num_has_digit)($1)
	nop
	bnez	$1, $BB10_25
	nop
# %bb.19:
	j	$BB10_20
	nop
$BB10_20:
	lui	$1, %hi(num_seen_dot)
	lw	$1, %lo(num_seen_dot)($1)
	nop
	bnez	$1, $BB10_25
	nop
# %bb.21:
	j	$BB10_22
	nop
$BB10_22:
	lui	$1, %hi(init_neg)
	lw	$1, %lo(init_neg)($1)
	nop
	bnez	$1, $BB10_25
	nop
# %bb.23:
	j	$BB10_24
	nop
$BB10_24:
	lui	$2, %hi(init_neg)
	addiu	$1, $zero, 1
	sw	$1, %lo(init_neg)($2)
	j	$BB10_26
	nop
$BB10_25:
	lui	$2, %hi(lex_bad)
	addiu	$1, $zero, 1
	sw	$1, %lo(lex_bad)($2)
	j	$BB10_26
	nop
$BB10_26:
	j	$BB10_27
	nop
$BB10_27:
	j	$BB10_47
	nop
$BB10_28:
	lw	$1, 24($fp)
	addiu	$2, $zero, 2
	bne	$1, $2, $BB10_47
	nop
# %bb.29:
	j	$BB10_30
	nop
$BB10_30:
	lui	$1, %hi(lex_bad)
	lw	$1, %lo(lex_bad)($1)
	nop
	bnez	$1, $BB10_36
	nop
# %bb.31:
	j	$BB10_32
	nop
$BB10_32:
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	beqz	$1, $BB10_36
	nop
# %bb.33:
	j	$BB10_34
	nop
$BB10_34:
	lui	$1, %hi(num_has_digit)
	lw	$1, %lo(num_has_digit)($1)
	nop
	bnez	$1, $BB10_37
	nop
# %bb.35:
	j	$BB10_36
	nop
$BB10_36:
	jal	enter_error
	nop
	j	$BB10_47
	nop
$BB10_37:
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	addiu	$4, $fp, 16
	jal	finalize_number
	nop
	bnez	$2, $BB10_40
	nop
# %bb.38:
	j	$BB10_39
	nop
$BB10_39:
	jal	enter_error
	nop
	j	$BB10_47
	nop
$BB10_40:
	lui	$1, %hi(init_neg)
	lw	$1, %lo(init_neg)($1)
	nop
	beqz	$1, $BB10_46
	nop
# %bb.41:
	j	$BB10_42
	nop
$BB10_42:
	lw	$4, 16($fp)
	nop
	jal	fix_neg
	nop
	sw	$2, 16($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB10_45
	nop
# %bb.43:
	j	$BB10_44
	nop
$BB10_44:
	jal	enter_error
	nop
	j	$BB10_47
	nop
$BB10_45:
	j	$BB10_46
	nop
$BB10_46:
	lw	$4, 16($fp)
	nop
	jal	solve_equation
	nop
	j	$BB10_47
	nop
$BB10_47:
	move	$sp, $fp
	lw	$fp, 32($sp)                    # 4-byte Folded Reload
	lw	$ra, 36($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 40
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	process_init_key
$func_end10:
	.size	process_init_key, ($func_end10)-process_init_key
                                        # -- End function
	.p2align	2                               # -- Begin function process_input_key
	.type	process_input_key,@function
	.set	nomicromips
	.set	nomips16
	.ent	process_input_key
process_input_key:                      # @process_input_key
	.frame	$fp,56,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -56
	sw	$ra, 52($sp)                    # 4-byte Folded Spill
	sw	$fp, 48($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 44($fp)
	lw	$4, 44($fp)
	addiu	$5, $fp, 36
	jal	map_key
	nop
	sw	$2, 40($fp)
	lw	$1, 40($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB11_3
	nop
# %bb.1:
	j	$BB11_2
	nop
$BB11_2:
	j	$BB11_48
	nop
$BB11_3:
	lw	$1, 40($fp)
	nop
	bnez	$1, $BB11_9
	nop
# %bb.4:
	j	$BB11_5
	nop
$BB11_5:
	lw	$4, 36($fp)
	nop
	jal	handle_digit
	nop
	bnez	$2, $BB11_8
	nop
# %bb.6:
	j	$BB11_7
	nop
$BB11_7:
	jal	enter_error
	nop
	j	$BB11_8
	nop
$BB11_8:
	j	$BB11_48
	nop
$BB11_9:
	lw	$1, 40($fp)
	addiu	$2, $zero, 1
	bne	$1, $2, $BB11_12
	nop
# %bb.10:
	j	$BB11_11
	nop
$BB11_11:
	jal	handle_dot
	nop
	j	$BB11_48
	nop
$BB11_12:
	lw	$1, 40($fp)
	addiu	$2, $zero, 2
	bne	$1, $2, $BB11_30
	nop
# %bb.13:
	j	$BB11_14
	nop
$BB11_14:
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	beqz	$1, $BB11_26
	nop
# %bb.15:
	j	$BB11_16
	nop
$BB11_16:
	lui	$1, %hi(g_err)
	sw	$1, 24($fp)                     # 4-byte Folded Spill
	sw	$zero, %lo(g_err)($1)
	addiu	$4, $fp, 28
	jal	finalize_number
	nop
	lw	$1, 24($fp)                     # 4-byte Folded Reload
	sw	$2, 32($fp)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB11_19
	nop
# %bb.17:
	j	$BB11_18
	nop
$BB11_18:
	jal	enter_error
	nop
	j	$BB11_48
	nop
$BB11_19:
	lw	$1, 32($fp)
	nop
	beqz	$1, $BB11_25
	nop
# %bb.20:
	j	$BB11_21
	nop
$BB11_21:
	lw	$5, 28($fp)
	addiu	$4, $zero, 0
	jal	append_token
	nop
	bnez	$2, $BB11_24
	nop
# %bb.22:
	j	$BB11_23
	nop
$BB11_23:
	jal	enter_error
	nop
	j	$BB11_48
	nop
$BB11_24:
	j	$BB11_25
	nop
$BB11_25:
	j	$BB11_26
	nop
$BB11_26:
	lui	$1, %hi(lex_bad)
	lw	$1, %lo(lex_bad)($1)
	nop
	beqz	$1, $BB11_29
	nop
# %bb.27:
	j	$BB11_28
	nop
$BB11_28:
	jal	enter_error
	nop
	j	$BB11_48
	nop
$BB11_29:
	jal	parse_and_run
	nop
	j	$BB11_48
	nop
$BB11_30:
	lw	$1, 40($fp)
	addiu	$2, $zero, 4
	bne	$1, $2, $BB11_48
	nop
# %bb.31:
	j	$BB11_32
	nop
$BB11_32:
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	beqz	$1, $BB11_44
	nop
# %bb.33:
	j	$BB11_34
	nop
$BB11_34:
	lui	$1, %hi(g_err)
	sw	$1, 20($fp)                     # 4-byte Folded Spill
	sw	$zero, %lo(g_err)($1)
	addiu	$4, $fp, 28
	jal	finalize_number
	nop
	lw	$1, 20($fp)                     # 4-byte Folded Reload
	sw	$2, 32($fp)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB11_37
	nop
# %bb.35:
	j	$BB11_36
	nop
$BB11_36:
	jal	enter_error
	nop
	j	$BB11_48
	nop
$BB11_37:
	lw	$1, 32($fp)
	nop
	beqz	$1, $BB11_43
	nop
# %bb.38:
	j	$BB11_39
	nop
$BB11_39:
	lw	$5, 28($fp)
	addiu	$4, $zero, 0
	jal	append_token
	nop
	bnez	$2, $BB11_42
	nop
# %bb.40:
	j	$BB11_41
	nop
$BB11_41:
	jal	enter_error
	nop
	j	$BB11_48
	nop
$BB11_42:
	j	$BB11_43
	nop
$BB11_43:
	j	$BB11_44
	nop
$BB11_44:
	lw	$4, 36($fp)
	addiu	$5, $zero, 0
	jal	append_token
	nop
	bnez	$2, $BB11_47
	nop
# %bb.45:
	j	$BB11_46
	nop
$BB11_46:
	jal	enter_error
	nop
	j	$BB11_48
	nop
$BB11_47:
	j	$BB11_48
	nop
$BB11_48:
	move	$sp, $fp
	lw	$fp, 48($sp)                    # 4-byte Folded Reload
	lw	$ra, 52($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 56
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	process_input_key
$func_end11:
	.size	process_input_key, ($func_end11)-process_input_key
                                        # -- End function
	.p2align	2                               # -- Begin function map_key
	.type	map_key,@function
	.set	nomicromips
	.set	nomips16
	.ent	map_key
map_key:                                # @map_key
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 8($fp)
	sw	$5, 4($fp)
	lw	$1, 8($fp)
	nop
	slt	$k0, $1, $zero
	bne	$k0, $zero, $BB12_5
	nop
# %bb.1:
	j	$BB12_2
	nop
$BB12_2:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 3
	beqz	$1, $BB12_5
	nop
# %bb.3:
	j	$BB12_4
	nop
$BB12_4:
	lw	$1, 8($fp)
	nop
	addiu	$1, $1, 1
	lw	$2, 4($fp)
	nop
	sw	$1, 0($2)
	sw	$zero, 12($fp)
	j	$BB12_75
	nop
$BB12_5:
	lw	$1, 8($fp)
	addiu	$2, $zero, 3
	bne	$1, $2, $BB12_8
	nop
# %bb.6:
	j	$BB12_7
	nop
$BB12_7:
	lw	$2, 4($fp)
	addiu	$1, $zero, 4
	sw	$1, 0($2)
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_8:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 4
	bnez	$1, $BB12_13
	nop
# %bb.9:
	j	$BB12_10
	nop
$BB12_10:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 7
	beqz	$1, $BB12_13
	nop
# %bb.11:
	j	$BB12_12
	nop
$BB12_12:
	lw	$1, 8($fp)
	lw	$2, 4($fp)
	nop
	sw	$1, 0($2)
	sw	$zero, 12($fp)
	j	$BB12_75
	nop
$BB12_13:
	lw	$1, 8($fp)
	addiu	$2, $zero, 7
	bne	$1, $2, $BB12_16
	nop
# %bb.14:
	j	$BB12_15
	nop
$BB12_15:
	lw	$2, 4($fp)
	addiu	$1, $zero, 5
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_16:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 8
	bnez	$1, $BB12_21
	nop
# %bb.17:
	j	$BB12_18
	nop
$BB12_18:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 11
	beqz	$1, $BB12_21
	nop
# %bb.19:
	j	$BB12_20
	nop
$BB12_20:
	lw	$1, 8($fp)
	nop
	addiu	$1, $1, -1
	lw	$2, 4($fp)
	nop
	sw	$1, 0($2)
	sw	$zero, 12($fp)
	j	$BB12_75
	nop
$BB12_21:
	lw	$1, 8($fp)
	addiu	$2, $zero, 11
	bne	$1, $2, $BB12_24
	nop
# %bb.22:
	j	$BB12_23
	nop
$BB12_23:
	lw	$2, 4($fp)
	addiu	$1, $zero, 6
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_24:
	lw	$1, 8($fp)
	addiu	$2, $zero, 12
	bne	$1, $2, $BB12_27
	nop
# %bb.25:
	j	$BB12_26
	nop
$BB12_26:
	addiu	$1, $zero, 2
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_27:
	lw	$1, 8($fp)
	addiu	$2, $zero, 13
	bne	$1, $2, $BB12_30
	nop
# %bb.28:
	j	$BB12_29
	nop
$BB12_29:
	lw	$1, 4($fp)
	nop
	sw	$zero, 0($1)
	sw	$zero, 12($fp)
	j	$BB12_75
	nop
$BB12_30:
	lw	$1, 8($fp)
	addiu	$2, $zero, 14
	bne	$1, $2, $BB12_33
	nop
# %bb.31:
	j	$BB12_32
	nop
$BB12_32:
	addiu	$1, $zero, 1
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_33:
	lw	$1, 8($fp)
	addiu	$2, $zero, 15
	bne	$1, $2, $BB12_36
	nop
# %bb.34:
	j	$BB12_35
	nop
$BB12_35:
	lw	$2, 4($fp)
	addiu	$1, $zero, 7
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_36:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 16
	bnez	$1, $BB12_41
	nop
# %bb.37:
	j	$BB12_38
	nop
$BB12_38:
	lw	$1, 8($fp)
	nop
	slti	$1, $1, 21
	beqz	$1, $BB12_41
	nop
# %bb.39:
	j	$BB12_40
	nop
$BB12_40:
	lw	$1, 8($fp)
	nop
	addiu	$1, $1, -7
	lw	$2, 4($fp)
	nop
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_41:
	lw	$1, 8($fp)
	addiu	$2, $zero, 21
	bne	$1, $2, $BB12_44
	nop
# %bb.42:
	j	$BB12_43
	nop
$BB12_43:
	lw	$2, 4($fp)
	addiu	$1, $zero, 18
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_44:
	lw	$1, 8($fp)
	addiu	$2, $zero, 22
	bne	$1, $2, $BB12_47
	nop
# %bb.45:
	j	$BB12_46
	nop
$BB12_46:
	lw	$2, 4($fp)
	addiu	$1, $zero, 19
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_47:
	lw	$1, 8($fp)
	addiu	$2, $zero, 23
	bne	$1, $2, $BB12_50
	nop
# %bb.48:
	j	$BB12_49
	nop
$BB12_49:
	lw	$2, 4($fp)
	addiu	$1, $zero, 14
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_50:
	lw	$1, 8($fp)
	addiu	$2, $zero, 24
	bne	$1, $2, $BB12_53
	nop
# %bb.51:
	j	$BB12_52
	nop
$BB12_52:
	lw	$2, 4($fp)
	addiu	$1, $zero, 15
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_53:
	lw	$1, 8($fp)
	addiu	$2, $zero, 25
	bne	$1, $2, $BB12_56
	nop
# %bb.54:
	j	$BB12_55
	nop
$BB12_55:
	lw	$2, 4($fp)
	addiu	$1, $zero, 16
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_56:
	lw	$1, 8($fp)
	addiu	$2, $zero, 26
	bne	$1, $2, $BB12_59
	nop
# %bb.57:
	j	$BB12_58
	nop
$BB12_58:
	lw	$2, 4($fp)
	addiu	$1, $zero, 17
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_59:
	lw	$1, 8($fp)
	addiu	$2, $zero, 27
	bne	$1, $2, $BB12_62
	nop
# %bb.60:
	j	$BB12_61
	nop
$BB12_61:
	lw	$2, 4($fp)
	addiu	$1, $zero, 1
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_62:
	lw	$1, 8($fp)
	addiu	$2, $zero, 28
	bne	$1, $2, $BB12_65
	nop
# %bb.63:
	j	$BB12_64
	nop
$BB12_64:
	addiu	$1, $zero, 3
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_65:
	lw	$1, 8($fp)
	addiu	$2, $zero, 29
	bne	$1, $2, $BB12_68
	nop
# %bb.66:
	j	$BB12_67
	nop
$BB12_67:
	lw	$2, 4($fp)
	addiu	$1, $zero, 2
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_68:
	lw	$1, 8($fp)
	addiu	$2, $zero, 30
	bne	$1, $2, $BB12_71
	nop
# %bb.69:
	j	$BB12_70
	nop
$BB12_70:
	lw	$2, 4($fp)
	addiu	$1, $zero, 3
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_71:
	lw	$1, 8($fp)
	addiu	$2, $zero, 31
	bne	$1, $2, $BB12_74
	nop
# %bb.72:
	j	$BB12_73
	nop
$BB12_73:
	lw	$2, 4($fp)
	addiu	$1, $zero, 20
	sw	$1, 0($2)
	addiu	$1, $zero, 4
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_74:
	addiu	$1, $zero, -1
	sw	$1, 12($fp)
	j	$BB12_75
	nop
$BB12_75:
	lw	$2, 12($fp)
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	map_key
$func_end12:
	.size	map_key, ($func_end12)-map_key
                                        # -- End function
	.p2align	2                               # -- Begin function handle_digit
	.type	handle_digit,@function
	.set	nomicromips
	.set	nomips16
	.ent	handle_digit
handle_digit:                           # @handle_digit
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 0($fp)
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	beqz	$1, $BB13_9
	nop
# %bb.1:
	j	$BB13_2
	nop
$BB13_2:
	lui	$1, %hi(num_digit_count)
	lw	$1, %lo(num_digit_count)($1)
	nop
	slti	$1, $1, 9
	bnez	$1, $BB13_5
	nop
# %bb.3:
	j	$BB13_4
	nop
$BB13_4:
	sw	$zero, 4($fp)
	j	$BB13_11
	nop
$BB13_5:
	lui	$2, %hi(num_mantissa)
	lw	$3, %lo(num_mantissa)($2)
	nop
	sll	$1, $3, 3
	sll	$3, $3, 1
	addu	$1, $1, $3
	lw	$3, 0($fp)
	nop
	addu	$1, $1, $3
	sw	$1, %lo(num_mantissa)($2)
	lui	$2, %hi(num_digit_count)
	lw	$1, %lo(num_digit_count)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(num_digit_count)($2)
	lui	$2, %hi(num_has_digit)
	addiu	$1, $zero, 1
	sw	$1, %lo(num_has_digit)($2)
	lui	$1, %hi(num_seen_dot)
	lw	$1, %lo(num_seen_dot)($1)
	nop
	beqz	$1, $BB13_8
	nop
# %bb.6:
	j	$BB13_7
	nop
$BB13_7:
	lui	$2, %hi(num_frac_count)
	lw	$1, %lo(num_frac_count)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(num_frac_count)($2)
	j	$BB13_8
	nop
$BB13_8:
	j	$BB13_10
	nop
$BB13_9:
	lui	$2, %hi(num_active)
	addiu	$1, $zero, 1
	sw	$1, %lo(num_active)($2)
	lui	$2, %hi(num_seen_dot)
	sw	$zero, %lo(num_seen_dot)($2)
	lui	$2, %hi(num_has_digit)
	sw	$1, %lo(num_has_digit)($2)
	lui	$2, %hi(num_digit_count)
	sw	$1, %lo(num_digit_count)($2)
	lui	$1, %hi(num_frac_count)
	sw	$zero, %lo(num_frac_count)($1)
	lw	$1, 0($fp)
	lui	$2, %hi(num_mantissa)
	sw	$1, %lo(num_mantissa)($2)
	j	$BB13_10
	nop
$BB13_10:
	addiu	$1, $zero, 1
	sw	$1, 4($fp)
	j	$BB13_11
	nop
$BB13_11:
	lw	$2, 4($fp)
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	handle_digit
$func_end13:
	.size	handle_digit, ($func_end13)-handle_digit
                                        # -- End function
	.p2align	2                               # -- Begin function enter_error
	.type	enter_error,@function
	.set	nomicromips
	.set	nomips16
	.ent	enter_error
enter_error:                            # @enter_error
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lui	$2, %hi(calc_state)
	addiu	$1, $zero, 2
	sw	$1, %lo(calc_state)($2)
	addiu	$4, $zero, 3
	jal	set_status
	nop
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	enter_error
$func_end14:
	.size	enter_error, ($func_end14)-enter_error
                                        # -- End function
	.p2align	2                               # -- Begin function handle_dot
	.type	handle_dot,@function
	.set	nomicromips
	.set	nomips16
	.ent	handle_dot
handle_dot:                             # @handle_dot
	.frame	$fp,8,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -8
	sw	$ra, 4($sp)                     # 4-byte Folded Spill
	sw	$fp, 0($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	bnez	$1, $BB15_3
	nop
# %bb.1:
	j	$BB15_2
	nop
$BB15_2:
	lui	$2, %hi(num_active)
	addiu	$1, $zero, 1
	sw	$1, %lo(num_active)($2)
	lui	$2, %hi(num_seen_dot)
	sw	$1, %lo(num_seen_dot)($2)
	lui	$1, %hi(num_has_digit)
	sw	$zero, %lo(num_has_digit)($1)
	lui	$1, %hi(num_digit_count)
	sw	$zero, %lo(num_digit_count)($1)
	lui	$1, %hi(num_frac_count)
	sw	$zero, %lo(num_frac_count)($1)
	lui	$1, %hi(num_mantissa)
	sw	$zero, %lo(num_mantissa)($1)
	j	$BB15_8
	nop
$BB15_3:
	lui	$1, %hi(num_seen_dot)
	lw	$1, %lo(num_seen_dot)($1)
	nop
	bnez	$1, $BB15_6
	nop
# %bb.4:
	j	$BB15_5
	nop
$BB15_5:
	lui	$2, %hi(num_seen_dot)
	addiu	$1, $zero, 1
	sw	$1, %lo(num_seen_dot)($2)
	j	$BB15_7
	nop
$BB15_6:
	lui	$2, %hi(lex_bad)
	addiu	$1, $zero, 1
	sw	$1, %lo(lex_bad)($2)
	j	$BB15_7
	nop
$BB15_7:
	j	$BB15_8
	nop
$BB15_8:
	move	$sp, $fp
	lw	$fp, 0($sp)                     # 4-byte Folded Reload
	lw	$ra, 4($sp)                     # 4-byte Folded Reload
	addiu	$sp, $sp, 8
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	handle_dot
$func_end15:
	.size	handle_dot, ($func_end15)-handle_dot
                                        # -- End function
	.p2align	2                               # -- Begin function finalize_number
	.type	finalize_number,@function
	.set	nomicromips
	.set	nomips16
	.ent	finalize_number
finalize_number:                        # @finalize_number
	.frame	$fp,48,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -48
	sw	$ra, 44($sp)                    # 4-byte Folded Spill
	sw	$fp, 40($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 32($fp)
	lui	$1, %hi(num_active)
	lw	$1, %lo(num_active)($1)
	nop
	bnez	$1, $BB16_3
	nop
# %bb.1:
	j	$BB16_2
	nop
$BB16_2:
	sw	$zero, 36($fp)
	j	$BB16_15
	nop
$BB16_3:
	lui	$1, %hi(num_has_digit)
	lw	$1, %lo(num_has_digit)($1)
	nop
	bnez	$1, $BB16_6
	nop
# %bb.4:
	j	$BB16_5
	nop
$BB16_5:
	lui	$2, %hi(lex_bad)
	addiu	$1, $zero, 1
	sw	$1, %lo(lex_bad)($2)
	jal	num_reset
	nop
	sw	$zero, 36($fp)
	j	$BB16_15
	nop
$BB16_6:
	addiu	$1, $zero, 1
	sw	$1, 28($fp)
	sw	$zero, 20($fp)
	j	$BB16_7
	nop
$BB16_7:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 20($fp)
	lui	$2, %hi(num_frac_count)
	lw	$2, %lo(num_frac_count)($2)
	nop
	slt	$1, $1, $2
	beqz	$1, $BB16_11
	nop
# %bb.8:                                #   in Loop: Header=BB16_7 Depth=1
	j	$BB16_9
	nop
$BB16_9:                                #   in Loop: Header=BB16_7 Depth=1
	lw	$2, 28($fp)
	nop
	sll	$1, $2, 3
	sll	$2, $2, 1
	addu	$1, $1, $2
	sw	$1, 28($fp)
	j	$BB16_10
	nop
$BB16_10:                               #   in Loop: Header=BB16_7 Depth=1
	lw	$1, 20($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 20($fp)
	j	$BB16_7
	nop
$BB16_11:
	lui	$1, %hi(g_err)
	sw	$1, 16($fp)                     # 4-byte Folded Spill
	sw	$zero, %lo(g_err)($1)
	lui	$1, %hi(num_mantissa)
	lw	$4, %lo(num_mantissa)($1)
	lw	$5, 28($fp)
	nop
	jal	fix_div
	nop
	lw	$1, 16($fp)                     # 4-byte Folded Reload
	sw	$2, 24($fp)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB16_14
	nop
# %bb.12:
	j	$BB16_13
	nop
$BB16_13:
	jal	num_reset
	nop
	sw	$zero, 36($fp)
	j	$BB16_15
	nop
$BB16_14:
	lw	$1, 24($fp)
	lw	$2, 32($fp)
	nop
	sw	$1, 0($2)
	jal	num_reset
	nop
	addiu	$1, $zero, 1
	sw	$1, 36($fp)
	j	$BB16_15
	nop
$BB16_15:
	lw	$2, 36($fp)
	move	$sp, $fp
	lw	$fp, 40($sp)                    # 4-byte Folded Reload
	lw	$ra, 44($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 48
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	finalize_number
$func_end16:
	.size	finalize_number, ($func_end16)-finalize_number
                                        # -- End function
	.p2align	2                               # -- Begin function fix_neg
	.type	fix_neg,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_neg
fix_neg:                                # @fix_neg
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 0($fp)
	lw	$1, 0($fp)
	lui	$2, 32768
	bne	$1, $2, $BB17_3
	nop
# %bb.1:
	j	$BB17_2
	nop
$BB17_2:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lui	$1, 32768
	sw	$1, 4($fp)
	j	$BB17_4
	nop
$BB17_3:
	lw	$1, 0($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 4($fp)
	j	$BB17_4
	nop
$BB17_4:
	lw	$2, 4($fp)
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_neg
$func_end17:
	.size	fix_neg, ($func_end17)-fix_neg
                                        # -- End function
	.p2align	2                               # -- Begin function solve_equation
	.type	solve_equation,@function
	.set	nomicromips
	.set	nomips16
	.ent	solve_equation
solve_equation:                         # @solve_equation
	.frame	$fp,80,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -80
	sw	$ra, 76($sp)                    # 4-byte Folded Spill
	sw	$fp, 72($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 68($fp)
	lw	$1, 68($fp)
	nop
	sw	$1, 64($fp)
	lw	$4, 64($fp)
	addiu	$5, $zero, 0
	addiu	$6, $zero, 2
	jal	put_result
	nop
	sw	$zero, 16($fp)
	j	$BB18_1
	nop
$BB18_1:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 16($fp)
	nop
	slti	$1, $1, 50
	beqz	$1, $BB18_52
	nop
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	j	$BB18_3
	nop
$BB18_3:                                #   in Loop: Header=BB18_1 Depth=1
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	lw	$4, 64($fp)
	addiu	$5, $fp, 24
	addiu	$6, $fp, 20
	jal	eval_rpn
	nop
	bnez	$2, $BB18_6
	nop
# %bb.4:
	j	$BB18_5
	nop
$BB18_5:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_6:                                #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 20($fp)
	nop
	beqz	$1, $BB18_9
	nop
# %bb.7:
	j	$BB18_8
	nop
$BB18_8:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_9:                                #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 24($fp)
	nop
	sw	$1, 52($fp)
	lw	$4, 64($fp)
	addiu	$5, $zero, 256
	jal	fix_add
	nop
	sw	$2, 60($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB18_12
	nop
# %bb.10:
	j	$BB18_11
	nop
$BB18_11:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_12:                               #   in Loop: Header=BB18_1 Depth=1
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	lw	$4, 60($fp)
	addiu	$5, $fp, 24
	addiu	$6, $fp, 20
	jal	eval_rpn
	nop
	bnez	$2, $BB18_15
	nop
# %bb.13:
	j	$BB18_14
	nop
$BB18_14:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_15:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 20($fp)
	nop
	beqz	$1, $BB18_18
	nop
# %bb.16:
	j	$BB18_17
	nop
$BB18_17:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_18:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 24($fp)
	nop
	sw	$1, 48($fp)
	lw	$4, 64($fp)
	addiu	$5, $zero, 256
	jal	fix_sub
	nop
	sw	$2, 56($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB18_21
	nop
# %bb.19:
	j	$BB18_20
	nop
$BB18_20:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_21:                               #   in Loop: Header=BB18_1 Depth=1
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	lw	$4, 56($fp)
	addiu	$5, $fp, 24
	addiu	$6, $fp, 20
	jal	eval_rpn
	nop
	bnez	$2, $BB18_24
	nop
# %bb.22:
	j	$BB18_23
	nop
$BB18_23:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_24:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 20($fp)
	nop
	beqz	$1, $BB18_27
	nop
# %bb.25:
	j	$BB18_26
	nop
$BB18_26:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_27:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 24($fp)
	nop
	sw	$1, 44($fp)
	lw	$4, 48($fp)
	lw	$5, 44($fp)
	nop
	jal	fix_sub
	nop
	sw	$2, 40($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB18_30
	nop
# %bb.28:
	j	$BB18_29
	nop
$BB18_29:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_30:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$4, 40($fp)
	addiu	$5, $zero, 512
	jal	fix_div
	nop
	sw	$2, 36($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB18_33
	nop
# %bb.31:
	j	$BB18_32
	nop
$BB18_32:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_33:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 36($fp)
	nop
	bnez	$1, $BB18_36
	nop
# %bb.34:
	j	$BB18_35
	nop
$BB18_35:
	lw	$4, 64($fp)
	addiu	$6, $zero, 0
	move	$5, $6
	jal	put_result
	nop
	lui	$2, %hi(calc_state)
	addiu	$1, $zero, 3
	sw	$1, %lo(calc_state)($2)
	j	$BB18_53
	nop
$BB18_36:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$4, 52($fp)
	lw	$5, 36($fp)
	nop
	jal	fix_div
	nop
	sw	$2, 32($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB18_39
	nop
# %bb.37:
	j	$BB18_38
	nop
$BB18_38:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_39:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$4, 64($fp)
	lw	$5, 32($fp)
	nop
	jal	fix_sub
	nop
	sw	$2, 28($fp)
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB18_42
	nop
# %bb.40:
	j	$BB18_41
	nop
$BB18_41:
	jal	enter_error
	nop
	j	$BB18_53
	nop
$BB18_42:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$4, 28($fp)
	addiu	$5, $zero, 0
	addiu	$6, $zero, 2
	jal	put_result
	nop
	lw	$1, 32($fp)
	nop
	slti	$1, $1, -16
	bnez	$1, $BB18_47
	nop
# %bb.43:                               #   in Loop: Header=BB18_1 Depth=1
	j	$BB18_44
	nop
$BB18_44:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 32($fp)
	nop
	slti	$1, $1, 17
	beqz	$1, $BB18_47
	nop
# %bb.45:
	j	$BB18_46
	nop
$BB18_46:
	lw	$4, 28($fp)
	addiu	$6, $zero, 0
	move	$5, $6
	jal	put_result
	nop
	lui	$2, %hi(calc_state)
	addiu	$1, $zero, 3
	sw	$1, %lo(calc_state)($2)
	j	$BB18_53
	nop
$BB18_47:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 16($fp)
	addiu	$2, $zero, 49
	bne	$1, $2, $BB18_50
	nop
# %bb.48:
	j	$BB18_49
	nop
$BB18_49:
	lw	$4, 28($fp)
	addiu	$6, $zero, 0
	move	$5, $6
	jal	put_result
	nop
	lui	$2, %hi(calc_state)
	addiu	$1, $zero, 3
	sw	$1, %lo(calc_state)($2)
	j	$BB18_53
	nop
$BB18_50:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 28($fp)
	nop
	sw	$1, 64($fp)
	j	$BB18_51
	nop
$BB18_51:                               #   in Loop: Header=BB18_1 Depth=1
	lw	$1, 16($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 16($fp)
	j	$BB18_1
	nop
$BB18_52:
	lw	$4, 64($fp)
	addiu	$6, $zero, 0
	move	$5, $6
	jal	put_result
	nop
	lui	$2, %hi(calc_state)
	addiu	$1, $zero, 3
	sw	$1, %lo(calc_state)($2)
	j	$BB18_53
	nop
$BB18_53:
	move	$sp, $fp
	lw	$fp, 72($sp)                    # 4-byte Folded Reload
	lw	$ra, 76($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 80
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	solve_equation
$func_end18:
	.size	solve_equation, ($func_end18)-solve_equation
                                        # -- End function
	.p2align	2                               # -- Begin function set_status
	.type	set_status,@function
	.set	nomicromips
	.set	nomips16
	.ent	set_status
set_status:                             # @set_status
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 4($fp)
	lw	$1, 4($fp)
	nop
	andi	$1, $1, 3
	lui	$2, %hi(out_status)
	sw	$1, %lo(out_status)($2)
	lw	$1, 4($fp)
	nop
	andi	$1, $1, 3
	lui	$2, 65535
	ori	$2, $2, 24
	sw	$1, 0($2)
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	set_status
$func_end19:
	.size	set_status, ($func_end19)-set_status
                                        # -- End function
	.p2align	2                               # -- Begin function fix_div
	.type	fix_div,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_div
fix_div:                                # @fix_div
	.frame	$fp,88,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -88
	sw	$ra, 84($sp)                    # 4-byte Folded Spill
	sw	$fp, 80($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 72($fp)
	sw	$5, 68($fp)
	lw	$1, 68($fp)
	nop
	bnez	$1, $BB20_3
	nop
# %bb.1:
	j	$BB20_2
	nop
$BB20_2:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 76($fp)
	j	$BB20_29
	nop
$BB20_3:
	lw	$1, 72($fp)
	lw	$2, 68($fp)
	nop
	xor	$1, $1, $2
	srl	$1, $1, 31
	sw	$1, 64($fp)
	lw	$4, 72($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 60($fp)
	lw	$4, 68($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 56($fp)
	lw	$4, 60($fp)
	lw	$5, 56($fp)
	addiu	$6, $fp, 48
	jal	udiv32
	nop
	sw	$2, 52($fp)
	lw	$1, 48($fp)
	nop
	sw	$1, 36($fp)
	sw	$zero, 32($fp)
	sw	$zero, 44($fp)
	sw	$zero, 28($fp)
	j	$BB20_4
	nop
$BB20_4:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 28($fp)
	nop
	slti	$1, $1, 16
	beqz	$1, $BB20_13
	nop
# %bb.5:                                #   in Loop: Header=BB20_4 Depth=1
	j	$BB20_6
	nop
$BB20_6:                                #   in Loop: Header=BB20_4 Depth=1
	lw	$1, 32($fp)
	lw	$2, 36($fp)
	nop
	srl	$3, $2, 31
	sll	$1, $1, 1
	or	$1, $1, $3
	sll	$2, $2, 1
	sw	$2, 36($fp)
	sw	$1, 32($fp)
	lw	$1, 44($fp)
	nop
	sll	$1, $1, 1
	sw	$1, 44($fp)
	lw	$1, 32($fp)
	lw	$2, 36($fp)
	lw	$3, 56($fp)
	nop
	sltu	$2, $2, $3
	sw	$2, 20($fp)                     # 4-byte Folded Spill
	sltu	$1, $zero, $1
	addiu	$2, $zero, 0
	sw	$2, 24($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB20_8
	nop
# %bb.7:                                #   in Loop: Header=BB20_4 Depth=1
	lw	$1, 20($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 24($fp)                     # 4-byte Folded Spill
$BB20_8:                                #   in Loop: Header=BB20_4 Depth=1
	lw	$1, 24($fp)                     # 4-byte Folded Reload
	nop
	bnez	$1, $BB20_11
	nop
# %bb.9:                                #   in Loop: Header=BB20_4 Depth=1
	j	$BB20_10
	nop
$BB20_10:                               #   in Loop: Header=BB20_4 Depth=1
	lw	$3, 56($fp)
	lw	$1, 32($fp)
	lw	$2, 36($fp)
	nop
	sltu	$4, $2, $3
	subu	$1, $1, $4
	subu	$2, $2, $3
	sw	$2, 36($fp)
	sw	$1, 32($fp)
	lw	$1, 44($fp)
	nop
	ori	$1, $1, 1
	sw	$1, 44($fp)
	j	$BB20_11
	nop
$BB20_11:                               #   in Loop: Header=BB20_4 Depth=1
	j	$BB20_12
	nop
$BB20_12:                               #   in Loop: Header=BB20_4 Depth=1
	lw	$1, 28($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 28($fp)
	j	$BB20_4
	nop
$BB20_13:
	lw	$2, 52($fp)
	ori	$1, $zero, 32768
	sltu	$1, $1, $2
	bnez	$1, $BB20_21
	nop
# %bb.14:
	j	$BB20_15
	nop
$BB20_15:
	lw	$1, 52($fp)
	ori	$2, $zero, 32768
	bne	$1, $2, $BB20_25
	nop
# %bb.16:
	j	$BB20_17
	nop
$BB20_17:
	lw	$1, 64($fp)
	nop
	beqz	$1, $BB20_21
	nop
# %bb.18:
	j	$BB20_19
	nop
$BB20_19:
	lw	$1, 44($fp)
	nop
	beqz	$1, $BB20_25
	nop
# %bb.20:
	j	$BB20_21
	nop
$BB20_21:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lw	$1, 64($fp)
	nop
	beqz	$1, $BB20_24
	nop
# %bb.22:
	j	$BB20_23
	nop
$BB20_23:
	lui	$1, 32768
	sw	$1, 76($fp)
	j	$BB20_29
	nop
$BB20_24:
	lui	$1, 32767
	ori	$1, $1, 65535
	sw	$1, 76($fp)
	j	$BB20_29
	nop
$BB20_25:
	lw	$1, 52($fp)
	nop
	sll	$1, $1, 16
	lw	$2, 44($fp)
	nop
	or	$1, $1, $2
	sw	$1, 40($fp)
	lw	$1, 64($fp)
	nop
	beqz	$1, $BB20_28
	nop
# %bb.26:
	j	$BB20_27
	nop
$BB20_27:
	lw	$1, 40($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 76($fp)
	j	$BB20_29
	nop
$BB20_28:
	lw	$1, 40($fp)
	nop
	sw	$1, 76($fp)
	j	$BB20_29
	nop
$BB20_29:
	lw	$2, 76($fp)
	move	$sp, $fp
	lw	$fp, 80($sp)                    # 4-byte Folded Reload
	lw	$ra, 84($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 88
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_div
$func_end20:
	.size	fix_div, ($func_end20)-fix_div
                                        # -- End function
	.p2align	2                               # -- Begin function abs_u32
	.type	abs_u32,@function
	.set	nomicromips
	.set	nomips16
	.ent	abs_u32
abs_u32:                                # @abs_u32
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 0($fp)
	lw	$1, 0($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB21_3
	nop
# %bb.1:
	j	$BB21_2
	nop
$BB21_2:
	lw	$1, 0($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 4($fp)
	j	$BB21_4
	nop
$BB21_3:
	lw	$1, 0($fp)
	nop
	sw	$1, 4($fp)
	j	$BB21_4
	nop
$BB21_4:
	lw	$2, 4($fp)
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	abs_u32
$func_end21:
	.size	abs_u32, ($func_end21)-abs_u32
                                        # -- End function
	.p2align	2                               # -- Begin function udiv32
	.type	udiv32,@function
	.set	nomicromips
	.set	nomips16
	.ent	udiv32
udiv32:                                 # @udiv32
	.frame	$fp,48,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -48
	sw	$ra, 44($sp)                    # 4-byte Folded Spill
	sw	$fp, 40($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 36($fp)
	sw	$5, 32($fp)
	sw	$6, 28($fp)
	sw	$zero, 24($fp)
	sw	$zero, 20($fp)
	sw	$zero, 16($fp)
	addiu	$1, $zero, 31
	sw	$1, 12($fp)
	j	$BB22_1
	nop
$BB22_1:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 12($fp)
	nop
	slt	$k0, $1, $zero
	bne	$k0, $zero, $BB22_10
	nop
# %bb.2:                                #   in Loop: Header=BB22_1 Depth=1
	j	$BB22_3
	nop
$BB22_3:                                #   in Loop: Header=BB22_1 Depth=1
	lw	$2, 16($fp)
	lw	$1, 20($fp)
	nop
	srl	$3, $1, 31
	sll	$2, $2, 1
	or	$2, $2, $3
	sll	$1, $1, 1
	lw	$3, 36($fp)
	lw	$4, 12($fp)
	nop
	srlv	$3, $3, $4
	andi	$3, $3, 1
	or	$1, $1, $3
	sw	$2, 16($fp)
	sw	$1, 20($fp)
	lw	$1, 16($fp)
	lw	$2, 20($fp)
	lw	$3, 32($fp)
	nop
	sltu	$2, $2, $3
	sw	$2, 4($fp)                      # 4-byte Folded Spill
	sltu	$1, $zero, $1
	addiu	$2, $zero, 0
	sw	$2, 8($fp)                      # 4-byte Folded Spill
	bnez	$1, $BB22_5
	nop
# %bb.4:                                #   in Loop: Header=BB22_1 Depth=1
	lw	$1, 4($fp)                      # 4-byte Folded Reload
	nop
	sw	$1, 8($fp)                      # 4-byte Folded Spill
$BB22_5:                                #   in Loop: Header=BB22_1 Depth=1
	lw	$1, 8($fp)                      # 4-byte Folded Reload
	nop
	bnez	$1, $BB22_8
	nop
# %bb.6:                                #   in Loop: Header=BB22_1 Depth=1
	j	$BB22_7
	nop
$BB22_7:                                #   in Loop: Header=BB22_1 Depth=1
	lw	$3, 32($fp)
	lw	$1, 16($fp)
	lw	$2, 20($fp)
	nop
	sltu	$4, $2, $3
	subu	$1, $1, $4
	subu	$2, $2, $3
	sw	$2, 20($fp)
	sw	$1, 16($fp)
	lw	$2, 12($fp)
	addiu	$1, $zero, 1
	sllv	$2, $1, $2
	lw	$1, 24($fp)
	nop
	or	$1, $1, $2
	sw	$1, 24($fp)
	j	$BB22_8
	nop
$BB22_8:                                #   in Loop: Header=BB22_1 Depth=1
	j	$BB22_9
	nop
$BB22_9:                                #   in Loop: Header=BB22_1 Depth=1
	lw	$1, 12($fp)
	nop
	addiu	$1, $1, -1
	sw	$1, 12($fp)
	j	$BB22_1
	nop
$BB22_10:
	lw	$1, 20($fp)
	lw	$2, 28($fp)
	nop
	sw	$1, 0($2)
	lw	$2, 24($fp)
	move	$sp, $fp
	lw	$fp, 40($sp)                    # 4-byte Folded Reload
	lw	$ra, 44($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 48
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	udiv32
$func_end22:
	.size	udiv32, ($func_end22)-udiv32
                                        # -- End function
	.p2align	2                               # -- Begin function eval_rpn
	.type	eval_rpn,@function
	.set	nomicromips
	.set	nomips16
	.ent	eval_rpn
eval_rpn:                               # @eval_rpn
	.frame	$fp,152,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -152
	sw	$ra, 148($sp)                   # 4-byte Folded Spill
	sw	$fp, 144($sp)                   # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 136($fp)
	sw	$5, 132($fp)
	sw	$6, 128($fp)
	lw	$1, 136($fp)
	lui	$2, %hi(eval_x)
	sw	$1, %lo(eval_x)($2)
	lui	$1, %hi(vsp)
	sw	$zero, %lo(vsp)($1)
	sw	$zero, 124($fp)
	j	$BB23_1
	nop
$BB23_1:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 124($fp)
	lui	$2, %hi(rpn_count)
	lw	$2, %lo(rpn_count)($2)
	nop
	slt	$1, $1, $2
	beqz	$1, $BB23_116
	nop
# %bb.2:                                #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_3
	nop
$BB23_3:                                #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 124($fp)
	nop
	sll	$2, $1, 2
	lui	$1, %hi(rpn_type)
	addiu	$1, $1, %lo(rpn_type)
	addu	$1, $1, $2
	lw	$1, 0($1)
	nop
	sw	$1, 120($fp)
	lw	$1, 120($fp)
	nop
	bnez	$1, $BB23_9
	nop
# %bb.4:                                #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_5
	nop
$BB23_5:                                #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 64
	bnez	$1, $BB23_8
	nop
# %bb.6:
	j	$BB23_7
	nop
$BB23_7:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_8:                                #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 124($fp)
	nop
	sll	$2, $1, 2
	lui	$1, %hi(rpn_val)
	addiu	$1, $1, %lo(rpn_val)
	addu	$1, $1, $2
	lw	$1, 0($1)
	lui	$2, %hi(vsp)
	lw	$4, %lo(vsp)($2)
	lui	$3, %hi(vst_re)
	addiu	$3, $3, %lo(vst_re)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$3, %lo(vsp)($2)
	lui	$1, %hi(vst_im)
	addiu	$1, $1, %lo(vst_im)
	sll	$3, $3, 2
	addu	$1, $1, $3
	sw	$zero, 0($1)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(vsp)($2)
	j	$BB23_111
	nop
$BB23_9:                                #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 1
	bne	$1, $2, $BB23_15
	nop
# %bb.10:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_11
	nop
$BB23_11:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 64
	bnez	$1, $BB23_14
	nop
# %bb.12:
	j	$BB23_13
	nop
$BB23_13:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_14:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$2, %hi(vsp)
	lw	$3, %lo(vsp)($2)
	lui	$1, %hi(vst_re)
	addiu	$1, $1, %lo(vst_re)
	sll	$3, $3, 2
	addu	$3, $1, $3
	lui	$1, 3
	ori	$1, $1, 9279
	sw	$1, 0($3)
	lw	$3, %lo(vsp)($2)
	lui	$1, %hi(vst_im)
	addiu	$1, $1, %lo(vst_im)
	sll	$3, $3, 2
	addu	$1, $1, $3
	sw	$zero, 0($1)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(vsp)($2)
	j	$BB23_110
	nop
$BB23_15:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 2
	bne	$1, $2, $BB23_21
	nop
# %bb.16:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_17
	nop
$BB23_17:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 64
	bnez	$1, $BB23_20
	nop
# %bb.18:
	j	$BB23_19
	nop
$BB23_19:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_20:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$2, %hi(vsp)
	lw	$3, %lo(vsp)($2)
	lui	$1, %hi(vst_re)
	addiu	$1, $1, %lo(vst_re)
	sll	$3, $3, 2
	addu	$1, $1, $3
	sw	$zero, 0($1)
	lw	$3, %lo(vsp)($2)
	lui	$1, %hi(vst_im)
	addiu	$1, $1, %lo(vst_im)
	sll	$3, $3, 2
	addu	$3, $1, $3
	lui	$1, 1
	sw	$1, 0($3)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(vsp)($2)
	j	$BB23_109
	nop
$BB23_21:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 3
	bne	$1, $2, $BB23_27
	nop
# %bb.22:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_23
	nop
$BB23_23:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 64
	bnez	$1, $BB23_26
	nop
# %bb.24:
	j	$BB23_25
	nop
$BB23_25:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_26:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(eval_x)
	lw	$1, %lo(eval_x)($1)
	lui	$2, %hi(vsp)
	lw	$4, %lo(vsp)($2)
	lui	$3, %hi(vst_re)
	addiu	$3, $3, %lo(vst_re)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$3, %lo(vsp)($2)
	lui	$1, %hi(vst_im)
	addiu	$1, $1, %lo(vst_im)
	sll	$3, $3, 2
	addu	$1, $1, $3
	sw	$zero, 0($1)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(vsp)($2)
	j	$BB23_108
	nop
$BB23_27:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 4
	beq	$1, $2, $BB23_31
	nop
# %bb.28:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_29
	nop
$BB23_29:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 5
	bne	$1, $2, $BB23_39
	nop
# %bb.30:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_31
	nop
$BB23_31:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 2
	beqz	$1, $BB23_34
	nop
# %bb.32:
	j	$BB23_33
	nop
$BB23_33:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_34:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$2, %lo(vsp)($1)
	nop
	sll	$2, $2, 2
	lui	$3, %hi(vst_re)
	addiu	$4, $3, %lo(vst_re)
	addu	$2, $2, $4
	lw	$2, -8($2)
	nop
	sw	$2, 116($fp)
	lw	$2, %lo(vsp)($1)
	nop
	sll	$3, $2, 2
	lui	$2, %hi(vst_im)
	addiu	$2, $2, %lo(vst_im)
	addu	$3, $3, $2
	lw	$3, -8($3)
	nop
	sw	$3, 112($fp)
	lw	$3, %lo(vsp)($1)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $4
	lw	$3, -4($3)
	nop
	sw	$3, 108($fp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	addu	$1, $1, $2
	lw	$1, -4($1)
	nop
	sw	$1, 104($fp)
	lw	$1, 120($fp)
	addiu	$2, $zero, 4
	bne	$1, $2, $BB23_37
	nop
# %bb.35:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_36
	nop
$BB23_36:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$4, 116($fp)
	lw	$5, 108($fp)
	nop
	jal	fix_add
	nop
	sw	$2, 84($fp)
	lw	$4, 112($fp)
	lw	$5, 104($fp)
	nop
	jal	fix_add
	nop
	sw	$2, 80($fp)
	j	$BB23_38
	nop
$BB23_37:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$4, 116($fp)
	lw	$5, 108($fp)
	nop
	jal	fix_sub
	nop
	sw	$2, 84($fp)
	lw	$4, 112($fp)
	lw	$5, 104($fp)
	nop
	jal	fix_sub
	nop
	sw	$2, 80($fp)
	j	$BB23_38
	nop
$BB23_38:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 84($fp)
	lui	$2, %hi(vsp)
	lw	$3, %lo(vsp)($2)
	nop
	sll	$3, $3, 2
	lui	$4, %hi(vst_re)
	addiu	$4, $4, %lo(vst_re)
	addu	$3, $3, $4
	sw	$1, -8($3)
	lw	$1, 80($fp)
	lw	$3, %lo(vsp)($2)
	nop
	sll	$3, $3, 2
	lui	$4, %hi(vst_im)
	addiu	$4, $4, %lo(vst_im)
	addu	$3, $3, $4
	sw	$1, -8($3)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, -1
	sw	$1, %lo(vsp)($2)
	j	$BB23_107
	nop
$BB23_39:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 8
	bne	$1, $2, $BB23_45
	nop
# %bb.40:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_41
	nop
$BB23_41:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	bgtz	$1, $BB23_44
	nop
# %bb.42:
	j	$BB23_43
	nop
$BB23_43:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_44:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	sw	$1, 64($fp)                     # 4-byte Folded Spill
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	sw	$2, 56($fp)                     # 4-byte Folded Spill
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_neg
	nop
	lw	$1, 64($fp)                     # 4-byte Folded Reload
	sw	$2, 84($fp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_im)
	addiu	$2, $2, %lo(vst_im)
	sw	$2, 60($fp)                     # 4-byte Folded Spill
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_neg
	nop
	lw	$5, 56($fp)                     # 4-byte Folded Reload
	lw	$3, 60($fp)                     # 4-byte Folded Reload
	move	$1, $2
	lw	$2, 64($fp)                     # 4-byte Folded Reload
	sw	$1, 80($fp)
	lw	$1, 84($fp)
	lw	$4, %lo(vsp)($2)
	nop
	sll	$4, $4, 2
	addu	$4, $4, $5
	sw	$1, -4($4)
	lw	$1, 80($fp)
	lw	$2, %lo(vsp)($2)
	nop
	sll	$2, $2, 2
	addu	$2, $2, $3
	sw	$1, -4($2)
	j	$BB23_106
	nop
$BB23_45:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 6
	bne	$1, $2, $BB23_51
	nop
# %bb.46:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_47
	nop
$BB23_47:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 2
	beqz	$1, $BB23_50
	nop
# %bb.48:
	j	$BB23_49
	nop
$BB23_49:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_50:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	sw	$1, 52($fp)                     # 4-byte Folded Spill
	lw	$2, %lo(vsp)($1)
	nop
	sll	$2, $2, 2
	lui	$3, %hi(vst_re)
	addiu	$4, $3, %lo(vst_re)
	sw	$4, 44($fp)                     # 4-byte Folded Spill
	addu	$2, $2, $4
	lw	$2, -8($2)
	nop
	sw	$2, 116($fp)
	lw	$2, %lo(vsp)($1)
	nop
	sll	$3, $2, 2
	lui	$2, %hi(vst_im)
	addiu	$2, $2, %lo(vst_im)
	sw	$2, 48($fp)                     # 4-byte Folded Spill
	addu	$3, $3, $2
	lw	$3, -8($3)
	nop
	sw	$3, 112($fp)
	lw	$3, %lo(vsp)($1)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $4
	lw	$3, -4($3)
	nop
	sw	$3, 108($fp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	addu	$1, $1, $2
	lw	$1, -4($1)
	nop
	sw	$1, 104($fp)
	lw	$4, 116($fp)
	lw	$5, 108($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 100($fp)
	lw	$4, 112($fp)
	lw	$5, 104($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 96($fp)
	lw	$4, 100($fp)
	lw	$5, 96($fp)
	nop
	jal	fix_sub
	nop
	sw	$2, 84($fp)
	lw	$4, 116($fp)
	lw	$5, 104($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 92($fp)
	lw	$4, 112($fp)
	lw	$5, 108($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 88($fp)
	lw	$4, 92($fp)
	lw	$5, 88($fp)
	nop
	jal	fix_add
	nop
	lw	$5, 44($fp)                     # 4-byte Folded Reload
	lw	$4, 48($fp)                     # 4-byte Folded Reload
	move	$1, $2
	lw	$2, 52($fp)                     # 4-byte Folded Reload
	sw	$1, 80($fp)
	lw	$1, 84($fp)
	lw	$3, %lo(vsp)($2)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $5
	sw	$1, -8($3)
	lw	$1, 80($fp)
	lw	$3, %lo(vsp)($2)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $4
	sw	$1, -8($3)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, -1
	sw	$1, %lo(vsp)($2)
	j	$BB23_105
	nop
$BB23_51:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 7
	bne	$1, $2, $BB23_57
	nop
# %bb.52:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_53
	nop
$BB23_53:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	slti	$1, $1, 2
	beqz	$1, $BB23_56
	nop
# %bb.54:
	j	$BB23_55
	nop
$BB23_55:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_56:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	sw	$1, 40($fp)                     # 4-byte Folded Spill
	lw	$2, %lo(vsp)($1)
	nop
	sll	$2, $2, 2
	lui	$3, %hi(vst_re)
	addiu	$4, $3, %lo(vst_re)
	sw	$4, 32($fp)                     # 4-byte Folded Spill
	addu	$2, $2, $4
	lw	$2, -8($2)
	nop
	sw	$2, 116($fp)
	lw	$2, %lo(vsp)($1)
	nop
	sll	$3, $2, 2
	lui	$2, %hi(vst_im)
	addiu	$2, $2, %lo(vst_im)
	sw	$2, 36($fp)                     # 4-byte Folded Spill
	addu	$3, $3, $2
	lw	$3, -8($3)
	nop
	sw	$3, 112($fp)
	lw	$3, %lo(vsp)($1)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $4
	lw	$3, -4($3)
	nop
	sw	$3, 108($fp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	addu	$1, $1, $2
	lw	$1, -4($1)
	nop
	sw	$1, 104($fp)
	lw	$5, 108($fp)
	nop
	move	$4, $5
	jal	fix_mul
	nop
	sw	$2, 20($fp)                     # 4-byte Folded Spill
	lw	$5, 104($fp)
	nop
	move	$4, $5
	jal	fix_mul
	nop
	lw	$4, 20($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 76($fp)
	lw	$4, 116($fp)
	lw	$5, 108($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 24($fp)                     # 4-byte Folded Spill
	lw	$4, 112($fp)
	lw	$5, 104($fp)
	nop
	jal	fix_mul
	nop
	lw	$4, 24($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 72($fp)
	lw	$4, 112($fp)
	lw	$5, 108($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 28($fp)                     # 4-byte Folded Spill
	lw	$4, 116($fp)
	lw	$5, 104($fp)
	nop
	jal	fix_mul
	nop
	lw	$4, 28($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_sub
	nop
	sw	$2, 68($fp)
	lw	$4, 72($fp)
	lw	$5, 76($fp)
	nop
	jal	fix_div
	nop
	sw	$2, 84($fp)
	lw	$4, 68($fp)
	lw	$5, 76($fp)
	nop
	jal	fix_div
	nop
	lw	$5, 32($fp)                     # 4-byte Folded Reload
	lw	$4, 36($fp)                     # 4-byte Folded Reload
	move	$1, $2
	lw	$2, 40($fp)                     # 4-byte Folded Reload
	sw	$1, 80($fp)
	lw	$1, 84($fp)
	lw	$3, %lo(vsp)($2)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $5
	sw	$1, -8($3)
	lw	$1, 80($fp)
	lw	$3, %lo(vsp)($2)
	nop
	sll	$3, $3, 2
	addu	$3, $3, $4
	sw	$1, -8($3)
	lw	$1, %lo(vsp)($2)
	nop
	addiu	$1, $1, -1
	sw	$1, %lo(vsp)($2)
	j	$BB23_104
	nop
$BB23_57:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$4, 120($fp)
	nop
	jal	is_func_type
	nop
	beqz	$2, $BB23_102
	nop
# %bb.58:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_59
	nop
$BB23_59:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	bgtz	$1, $BB23_62
	nop
# %bb.60:
	j	$BB23_61
	nop
$BB23_61:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_62:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_im)
	addiu	$2, $2, %lo(vst_im)
	addu	$1, $1, $2
	lw	$1, -4($1)
	nop
	beqz	$1, $BB23_65
	nop
# %bb.63:
	j	$BB23_64
	nop
$BB23_64:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_65:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 9
	bne	$1, $2, $BB23_68
	nop
# %bb.66:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_67
	nop
$BB23_67:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_sin
	nop
	sw	$2, 84($fp)
	j	$BB23_101
	nop
$BB23_68:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 10
	bne	$1, $2, $BB23_71
	nop
# %bb.69:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_70
	nop
$BB23_70:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_cos
	nop
	sw	$2, 84($fp)
	j	$BB23_100
	nop
$BB23_71:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 11
	bne	$1, $2, $BB23_74
	nop
# %bb.72:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_73
	nop
$BB23_73:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_tan
	nop
	sw	$2, 84($fp)
	j	$BB23_99
	nop
$BB23_74:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 12
	bne	$1, $2, $BB23_77
	nop
# %bb.75:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_76
	nop
$BB23_76:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_exp
	nop
	sw	$2, 84($fp)
	j	$BB23_98
	nop
$BB23_77:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 13
	bne	$1, $2, $BB23_80
	nop
# %bb.78:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_79
	nop
$BB23_79:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_ln
	nop
	sw	$2, 84($fp)
	j	$BB23_97
	nop
$BB23_80:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 14
	bne	$1, $2, $BB23_83
	nop
# %bb.81:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_82
	nop
$BB23_82:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_sqrt
	nop
	sw	$2, 84($fp)
	j	$BB23_96
	nop
$BB23_83:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 15
	bne	$1, $2, $BB23_86
	nop
# %bb.84:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_85
	nop
$BB23_85:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_asin
	nop
	sw	$2, 84($fp)
	j	$BB23_95
	nop
$BB23_86:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 16
	bne	$1, $2, $BB23_89
	nop
# %bb.87:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_88
	nop
$BB23_88:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_acos
	nop
	sw	$2, 84($fp)
	j	$BB23_94
	nop
$BB23_89:                               #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 120($fp)
	addiu	$2, $zero, 17
	bne	$1, $2, $BB23_92
	nop
# %bb.90:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_91
	nop
$BB23_91:                               #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_re)
	addiu	$2, $2, %lo(vst_re)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	fix_atan
	nop
	sw	$2, 84($fp)
	j	$BB23_93
	nop
$BB23_92:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_93:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_94
	nop
$BB23_94:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_95
	nop
$BB23_95:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_96
	nop
$BB23_96:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_97
	nop
$BB23_97:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_98
	nop
$BB23_98:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_99
	nop
$BB23_99:                               #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_100
	nop
$BB23_100:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_101
	nop
$BB23_101:                              #   in Loop: Header=BB23_1 Depth=1
	lw	$2, 84($fp)
	lui	$1, %hi(vsp)
	lw	$3, %lo(vsp)($1)
	nop
	sll	$3, $3, 2
	lui	$4, %hi(vst_re)
	addiu	$4, $4, %lo(vst_re)
	addu	$3, $3, $4
	sw	$2, -4($3)
	lw	$1, %lo(vsp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(vst_im)
	addiu	$2, $2, %lo(vst_im)
	addu	$1, $1, $2
	sw	$zero, -4($1)
	j	$BB23_103
	nop
$BB23_102:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_103:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_104
	nop
$BB23_104:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_105
	nop
$BB23_105:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_106
	nop
$BB23_106:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_107
	nop
$BB23_107:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_108
	nop
$BB23_108:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_109
	nop
$BB23_109:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_110
	nop
$BB23_110:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_111
	nop
$BB23_111:                              #   in Loop: Header=BB23_1 Depth=1
	lui	$1, %hi(g_err)
	lw	$1, %lo(g_err)($1)
	nop
	beqz	$1, $BB23_114
	nop
# %bb.112:
	j	$BB23_113
	nop
$BB23_113:
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_114:                              #   in Loop: Header=BB23_1 Depth=1
	j	$BB23_115
	nop
$BB23_115:                              #   in Loop: Header=BB23_1 Depth=1
	lw	$1, 124($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 124($fp)
	j	$BB23_1
	nop
$BB23_116:
	lui	$1, %hi(vsp)
	lw	$1, %lo(vsp)($1)
	addiu	$2, $zero, 1
	beq	$1, $2, $BB23_119
	nop
# %bb.117:
	j	$BB23_118
	nop
$BB23_118:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 140($fp)
	j	$BB23_120
	nop
$BB23_119:
	lui	$1, %hi(vst_re)
	lw	$1, %lo(vst_re)($1)
	lw	$2, 132($fp)
	nop
	sw	$1, 0($2)
	lui	$1, %hi(vst_im)
	lw	$1, %lo(vst_im)($1)
	lw	$2, 128($fp)
	nop
	sw	$1, 0($2)
	addiu	$1, $zero, 1
	sw	$1, 140($fp)
	j	$BB23_120
	nop
$BB23_120:
	lw	$2, 140($fp)
	move	$sp, $fp
	lw	$fp, 144($sp)                   # 4-byte Folded Reload
	lw	$ra, 148($sp)                   # 4-byte Folded Reload
	addiu	$sp, $sp, 152
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	eval_rpn
$func_end23:
	.size	eval_rpn, ($func_end23)-eval_rpn
                                        # -- End function
	.p2align	2                               # -- Begin function fix_add
	.type	fix_add,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_add
fix_add:                                # @fix_add
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 16($fp)
	sw	$5, 12($fp)
	lw	$1, 16($fp)
	lw	$2, 12($fp)
	nop
	addu	$1, $1, $2
	sw	$1, 8($fp)
	lw	$1, 8($fp)
	nop
	sw	$1, 4($fp)
	lw	$1, 16($fp)
	lw	$2, 12($fp)
	nop
	xor	$1, $1, $2
	lui	$2, 32768
	and	$1, $1, $2
	bnez	$1, $BB24_6
	nop
# %bb.1:
	j	$BB24_2
	nop
$BB24_2:
	lw	$1, 16($fp)
	lw	$2, 4($fp)
	nop
	xor	$1, $1, $2
	lui	$2, 32768
	and	$1, $1, $2
	beqz	$1, $BB24_5
	nop
# %bb.3:
	j	$BB24_4
	nop
$BB24_4:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lw	$1, 16($fp)
	nop
	sra	$1, $1, 31
	lui	$2, 32767
	ori	$2, $2, 65535
	xor	$1, $1, $2
	sw	$1, 20($fp)
	j	$BB24_7
	nop
$BB24_5:
	j	$BB24_6
	nop
$BB24_6:
	lw	$1, 4($fp)
	nop
	sw	$1, 20($fp)
	j	$BB24_7
	nop
$BB24_7:
	lw	$2, 20($fp)
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_add
$func_end24:
	.size	fix_add, ($func_end24)-fix_add
                                        # -- End function
	.p2align	2                               # -- Begin function fix_sub
	.type	fix_sub,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_sub
fix_sub:                                # @fix_sub
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 16($fp)
	sw	$5, 12($fp)
	lw	$1, 16($fp)
	lw	$2, 12($fp)
	nop
	subu	$1, $1, $2
	sw	$1, 8($fp)
	lw	$1, 8($fp)
	nop
	sw	$1, 4($fp)
	lw	$1, 16($fp)
	lw	$2, 12($fp)
	nop
	xor	$1, $1, $2
	lui	$2, 32768
	and	$1, $1, $2
	beqz	$1, $BB25_6
	nop
# %bb.1:
	j	$BB25_2
	nop
$BB25_2:
	lw	$1, 16($fp)
	lw	$2, 4($fp)
	nop
	xor	$1, $1, $2
	lui	$2, 32768
	and	$1, $1, $2
	beqz	$1, $BB25_5
	nop
# %bb.3:
	j	$BB25_4
	nop
$BB25_4:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lw	$1, 16($fp)
	nop
	sra	$1, $1, 31
	lui	$2, 32767
	ori	$2, $2, 65535
	xor	$1, $1, $2
	sw	$1, 20($fp)
	j	$BB25_7
	nop
$BB25_5:
	j	$BB25_6
	nop
$BB25_6:
	lw	$1, 4($fp)
	nop
	sw	$1, 20($fp)
	j	$BB25_7
	nop
$BB25_7:
	lw	$2, 20($fp)
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_sub
$func_end25:
	.size	fix_sub, ($func_end25)-fix_sub
                                        # -- End function
	.p2align	2                               # -- Begin function fix_mul
	.type	fix_mul,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_mul
fix_mul:                                # @fix_mul
	.frame	$fp,96,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -96
	sw	$ra, 92($sp)                    # 4-byte Folded Spill
	sw	$fp, 88($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 80($fp)
	sw	$5, 76($fp)
	lw	$1, 80($fp)
	nop
	beqz	$1, $BB26_4
	nop
# %bb.1:
	j	$BB26_2
	nop
$BB26_2:
	lw	$1, 76($fp)
	nop
	bnez	$1, $BB26_5
	nop
# %bb.3:
	j	$BB26_4
	nop
$BB26_4:
	sw	$zero, 84($fp)
	j	$BB26_19
	nop
$BB26_5:
	lw	$1, 80($fp)
	lw	$2, 76($fp)
	nop
	xor	$1, $1, $2
	srl	$1, $1, 31
	sw	$1, 36($fp)
	lw	$4, 80($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 72($fp)
	lw	$4, 76($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 68($fp)
	lw	$4, 72($fp)
	lw	$5, 68($fp)
	nop
	jal	mul_u32
	nop
	sw	$3, 60($fp)
	sw	$2, 56($fp)
	lw	$2, 56($fp)
	lw	$3, 60($fp)
	ori	$1, $zero, 32768
	addu	$1, $3, $1
	sltu	$3, $1, $3
	addu	$2, $2, $3
	srl	$1, $1, 16
	sll	$3, $2, 16
	or	$1, $1, $3
	srl	$2, $2, 16
	sw	$2, 48($fp)
	sw	$1, 52($fp)
	lw	$1, 36($fp)
	nop
	sltu	$1, $zero, $1
	lui	$2, 32767
	ori	$2, $2, 65535
	sw	$2, 28($fp)                     # 4-byte Folded Spill
	lui	$2, 32768
	sw	$2, 32($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB26_7
	nop
# %bb.6:
	lw	$1, 28($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 32($fp)                     # 4-byte Folded Spill
$BB26_7:
	lw	$1, 32($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 44($fp)
	sw	$zero, 40($fp)
	lw	$4, 52($fp)
	lw	$1, 48($fp)
	lw	$2, 44($fp)
	lw	$3, 40($fp)
	nop
	sltu	$5, $3, $1
	xori	$5, $5, 1
	sw	$5, 20($fp)                     # 4-byte Folded Spill
	sltu	$2, $2, $4
	xori	$2, $2, 1
	xor	$1, $1, $3
	sltiu	$1, $1, 1
	sw	$2, 24($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB26_9
	nop
# %bb.8:
	lw	$1, 20($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 24($fp)                     # 4-byte Folded Spill
$BB26_9:
	lw	$1, 24($fp)                     # 4-byte Folded Reload
	nop
	bnez	$1, $BB26_15
	nop
# %bb.10:
	j	$BB26_11
	nop
$BB26_11:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lw	$1, 36($fp)
	nop
	beqz	$1, $BB26_14
	nop
# %bb.12:
	j	$BB26_13
	nop
$BB26_13:
	lui	$1, 32768
	sw	$1, 84($fp)
	j	$BB26_19
	nop
$BB26_14:
	lui	$1, 32767
	ori	$1, $1, 65535
	sw	$1, 84($fp)
	j	$BB26_19
	nop
$BB26_15:
	lw	$1, 52($fp)
	nop
	sw	$1, 64($fp)
	lw	$1, 36($fp)
	nop
	beqz	$1, $BB26_18
	nop
# %bb.16:
	j	$BB26_17
	nop
$BB26_17:
	lw	$1, 64($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 84($fp)
	j	$BB26_19
	nop
$BB26_18:
	lw	$1, 64($fp)
	nop
	sw	$1, 84($fp)
	j	$BB26_19
	nop
$BB26_19:
	lw	$2, 84($fp)
	move	$sp, $fp
	lw	$fp, 88($sp)                    # 4-byte Folded Reload
	lw	$ra, 92($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 96
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_mul
$func_end26:
	.size	fix_mul, ($func_end26)-fix_mul
                                        # -- End function
	.p2align	2                               # -- Begin function is_func_type
	.type	is_func_type,@function
	.set	nomicromips
	.set	nomips16
	.ent	is_func_type
is_func_type:                           # @is_func_type
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 4($fp)
	lw	$1, 4($fp)
	nop
	slti	$1, $1, 9
	addiu	$2, $zero, 0
	sw	$2, 0($fp)                      # 4-byte Folded Spill
	bnez	$1, $BB27_3
	nop
# %bb.1:
	j	$BB27_2
	nop
$BB27_2:
	lw	$1, 4($fp)
	nop
	slti	$1, $1, 18
	sw	$1, 0($fp)                      # 4-byte Folded Spill
	j	$BB27_3
	nop
$BB27_3:
	lw	$1, 0($fp)                      # 4-byte Folded Reload
	nop
	andi	$2, $1, 1
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	is_func_type
$func_end27:
	.size	is_func_type, ($func_end27)-is_func_type
                                        # -- End function
	.p2align	2                               # -- Begin function fix_sin
	.type	fix_sin,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_sin
fix_sin:                                # @fix_sin
	.frame	$fp,40,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -40
	sw	$ra, 36($sp)                    # 4-byte Folded Spill
	sw	$fp, 32($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 28($fp)
	lw	$4, 28($fp)
	addiu	$5, $fp, 24
	addiu	$6, $fp, 20
	jal	fix_sincos
	nop
	lw	$2, 24($fp)
	move	$sp, $fp
	lw	$fp, 32($sp)                    # 4-byte Folded Reload
	lw	$ra, 36($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 40
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_sin
$func_end28:
	.size	fix_sin, ($func_end28)-fix_sin
                                        # -- End function
	.p2align	2                               # -- Begin function fix_cos
	.type	fix_cos,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_cos
fix_cos:                                # @fix_cos
	.frame	$fp,40,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -40
	sw	$ra, 36($sp)                    # 4-byte Folded Spill
	sw	$fp, 32($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 28($fp)
	lw	$4, 28($fp)
	addiu	$5, $fp, 24
	addiu	$6, $fp, 20
	jal	fix_sincos
	nop
	lw	$2, 20($fp)
	move	$sp, $fp
	lw	$fp, 32($sp)                    # 4-byte Folded Reload
	lw	$ra, 36($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 40
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_cos
$func_end29:
	.size	fix_cos, ($func_end29)-fix_cos
                                        # -- End function
	.p2align	2                               # -- Begin function fix_tan
	.type	fix_tan,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_tan
fix_tan:                                # @fix_tan
	.frame	$fp,40,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -40
	sw	$ra, 36($sp)                    # 4-byte Folded Spill
	sw	$fp, 32($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 24($fp)
	lw	$4, 24($fp)
	addiu	$5, $fp, 20
	addiu	$6, $fp, 16
	jal	fix_sincos
	nop
	lw	$1, 16($fp)
	nop
	bnez	$1, $BB30_3
	nop
# %bb.1:
	j	$BB30_2
	nop
$BB30_2:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lw	$1, 20($fp)
	nop
	sra	$1, $1, 31
	lui	$2, 32767
	ori	$2, $2, 65535
	xor	$1, $1, $2
	sw	$1, 28($fp)
	j	$BB30_4
	nop
$BB30_3:
	lw	$4, 20($fp)
	lw	$5, 16($fp)
	nop
	jal	fix_div
	nop
	sw	$2, 28($fp)
	j	$BB30_4
	nop
$BB30_4:
	lw	$2, 28($fp)
	move	$sp, $fp
	lw	$fp, 32($sp)                    # 4-byte Folded Reload
	lw	$ra, 36($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 40
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_tan
$func_end30:
	.size	fix_tan, ($func_end30)-fix_tan
                                        # -- End function
	.p2align	2                               # -- Begin function fix_exp
	.type	fix_exp,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_exp
fix_exp:                                # @fix_exp
	.frame	$fp,112,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -112
	sw	$ra, 108($sp)                   # 4-byte Folded Spill
	sw	$fp, 104($sp)                   # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 96($fp)
	lw	$1, 96($fp)
	lui	$2, 13
	ori	$2, $2, 56553
	slt	$1, $1, $2
	bnez	$1, $BB31_3
	nop
# %bb.1:
	j	$BB31_2
	nop
$BB31_2:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lui	$1, 32767
	ori	$1, $1, 65535
	sw	$1, 100($fp)
	j	$BB31_43
	nop
$BB31_3:
	lw	$2, 96($fp)
	lui	$1, 65522
	ori	$1, $1, 8983
	slt	$1, $1, $2
	bnez	$1, $BB31_6
	nop
# %bb.4:
	j	$BB31_5
	nop
$BB31_5:
	sw	$zero, 100($fp)
	j	$BB31_43
	nop
$BB31_6:
	lw	$1, 96($fp)
	nop
	srl	$1, $1, 31
	sw	$1, 44($fp)
	lw	$4, 96($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 92($fp)
	lw	$4, 92($fp)
	ori	$5, $zero, 45426
	addiu	$6, $fp, 88
	jal	udiv32
	nop
	sw	$2, 84($fp)
	lw	$1, 84($fp)
	nop
	sw	$1, 80($fp)
	lw	$1, 88($fp)
	nop
	sltiu	$1, $1, 22713
	bnez	$1, $BB31_9
	nop
# %bb.7:
	j	$BB31_8
	nop
$BB31_8:
	lw	$1, 80($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 80($fp)
	j	$BB31_9
	nop
$BB31_9:
	lw	$1, 44($fp)
	nop
	beqz	$1, $BB31_12
	nop
# %bb.10:
	j	$BB31_11
	nop
$BB31_11:
	lw	$1, 80($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 36($fp)                     # 4-byte Folded Spill
	j	$BB31_13
	nop
$BB31_12:
	lw	$1, 80($fp)
	nop
	sw	$1, 36($fp)                     # 4-byte Folded Spill
	j	$BB31_13
	nop
$BB31_13:
	lw	$1, 36($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 76($fp)
	lw	$1, 76($fp)
	nop
	sll	$4, $1, 16
	ori	$5, $zero, 45426
	jal	fix_mul
	nop
	sw	$2, 72($fp)
	lw	$4, 96($fp)
	lw	$5, 72($fp)
	nop
	jal	fix_sub
	nop
	sw	$2, 68($fp)
	lui	$1, 1
	sw	$1, 64($fp)
	sw	$1, 60($fp)
	addiu	$1, $zero, 1
	sw	$1, 40($fp)
	j	$BB31_14
	nop
$BB31_14:                               # =>This Inner Loop Header: Depth=1
	lw	$1, 40($fp)
	nop
	slti	$1, $1, 9
	beqz	$1, $BB31_18
	nop
# %bb.15:                               #   in Loop: Header=BB31_14 Depth=1
	j	$BB31_16
	nop
$BB31_16:                               #   in Loop: Header=BB31_14 Depth=1
	lw	$4, 60($fp)
	lw	$5, 68($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 60($fp)
	lw	$4, 60($fp)
	lw	$2, 40($fp)
	lui	$1, %hi(recip)
	addiu	$1, $1, %lo(recip)
	sll	$2, $2, 2
	addu	$1, $1, $2
	lw	$5, 0($1)
	nop
	jal	fix_mul
	nop
	sw	$2, 60($fp)
	lw	$4, 64($fp)
	lw	$5, 60($fp)
	nop
	jal	fix_add
	nop
	sw	$2, 64($fp)
	j	$BB31_17
	nop
$BB31_17:                               #   in Loop: Header=BB31_14 Depth=1
	lw	$1, 40($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 40($fp)
	j	$BB31_14
	nop
$BB31_18:
	lw	$1, 64($fp)
	nop
	sw	$1, 52($fp)
	sw	$zero, 48($fp)
	lw	$1, 76($fp)
	nop
	slt	$k0, $1, $zero
	bne	$k0, $zero, $BB31_31
	nop
# %bb.19:
	j	$BB31_20
	nop
$BB31_20:
	sw	$zero, 40($fp)
	j	$BB31_21
	nop
$BB31_21:                               # =>This Inner Loop Header: Depth=1
	lw	$1, 40($fp)
	lw	$2, 76($fp)
	nop
	slt	$1, $1, $2
	beqz	$1, $BB31_30
	nop
# %bb.22:                               #   in Loop: Header=BB31_21 Depth=1
	j	$BB31_23
	nop
$BB31_23:                               #   in Loop: Header=BB31_21 Depth=1
	lw	$1, 48($fp)
	lw	$3, 52($fp)
	addiu	$2, $zero, -1
	slt	$2, $2, $3
	sw	$2, 28($fp)                     # 4-byte Folded Spill
	sltu	$1, $zero, $1
	addiu	$2, $zero, 0
	sw	$2, 32($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB31_25
	nop
# %bb.24:                               #   in Loop: Header=BB31_21 Depth=1
	lw	$1, 28($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 32($fp)                     # 4-byte Folded Spill
$BB31_25:                               #   in Loop: Header=BB31_21 Depth=1
	lw	$1, 32($fp)                     # 4-byte Folded Reload
	nop
	bnez	$1, $BB31_28
	nop
# %bb.26:
	j	$BB31_27
	nop
$BB31_27:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lui	$1, 32767
	ori	$1, $1, 65535
	sw	$1, 100($fp)
	j	$BB31_43
	nop
$BB31_28:                               #   in Loop: Header=BB31_21 Depth=1
	lw	$1, 48($fp)
	lw	$2, 52($fp)
	nop
	srl	$3, $2, 31
	sll	$1, $1, 1
	or	$1, $1, $3
	sll	$2, $2, 1
	sw	$2, 52($fp)
	sw	$1, 48($fp)
	j	$BB31_29
	nop
$BB31_29:                               #   in Loop: Header=BB31_21 Depth=1
	lw	$1, 40($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 40($fp)
	j	$BB31_21
	nop
$BB31_30:
	j	$BB31_37
	nop
$BB31_31:
	sw	$zero, 40($fp)
	j	$BB31_32
	nop
$BB31_32:                               # =>This Inner Loop Header: Depth=1
	lw	$1, 40($fp)
	lw	$2, 76($fp)
	addiu	$3, $zero, 0
	negu	$2, $2
	slt	$1, $1, $2
	beqz	$1, $BB31_36
	nop
# %bb.33:                               #   in Loop: Header=BB31_32 Depth=1
	j	$BB31_34
	nop
$BB31_34:                               #   in Loop: Header=BB31_32 Depth=1
	lw	$1, 52($fp)
	lw	$2, 48($fp)
	nop
	sll	$3, $2, 31
	srl	$1, $1, 1
	or	$1, $1, $3
	srl	$2, $2, 1
	sw	$2, 48($fp)
	sw	$1, 52($fp)
	j	$BB31_35
	nop
$BB31_35:                               #   in Loop: Header=BB31_32 Depth=1
	lw	$1, 40($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 40($fp)
	j	$BB31_32
	nop
$BB31_36:
	j	$BB31_37
	nop
$BB31_37:
	lw	$1, 48($fp)
	lw	$3, 52($fp)
	addiu	$2, $zero, -1
	slt	$2, $2, $3
	sw	$2, 20($fp)                     # 4-byte Folded Spill
	sltu	$1, $zero, $1
	addiu	$2, $zero, 0
	sw	$2, 24($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB31_39
	nop
# %bb.38:
	lw	$1, 20($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 24($fp)                     # 4-byte Folded Spill
$BB31_39:
	lw	$1, 24($fp)                     # 4-byte Folded Reload
	nop
	bnez	$1, $BB31_42
	nop
# %bb.40:
	j	$BB31_41
	nop
$BB31_41:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	lui	$1, 32767
	ori	$1, $1, 65535
	sw	$1, 100($fp)
	j	$BB31_43
	nop
$BB31_42:
	lw	$1, 52($fp)
	nop
	sw	$1, 56($fp)
	lw	$1, 56($fp)
	nop
	sw	$1, 100($fp)
	j	$BB31_43
	nop
$BB31_43:
	lw	$2, 100($fp)
	move	$sp, $fp
	lw	$fp, 104($sp)                   # 4-byte Folded Reload
	lw	$ra, 108($sp)                   # 4-byte Folded Reload
	addiu	$sp, $sp, 112
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_exp
$func_end31:
	.size	fix_exp, ($func_end31)-fix_exp
                                        # -- End function
	.p2align	2                               # -- Begin function fix_ln
	.type	fix_ln,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_ln
fix_ln:                                 # @fix_ln
	.frame	$fp,96,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -96
	sw	$ra, 92($sp)                    # 4-byte Folded Spill
	sw	$fp, 88($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 80($fp)
	lw	$1, 80($fp)
	nop
	bgtz	$1, $BB32_3
	nop
# %bb.1:
	j	$BB32_2
	nop
$BB32_2:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 84($fp)
	j	$BB32_12
	nop
$BB32_3:
	lw	$1, 80($fp)
	nop
	sw	$1, 76($fp)
	addiu	$1, $zero, 31
	sw	$1, 44($fp)
	j	$BB32_4
	nop
$BB32_4:                                # =>This Inner Loop Header: Depth=1
	addiu	$k0, $fp, 76
	andi	$k1, $k0, 3
	xori	$k1, $k1, 3
	sll	$k1, $k1, 3
	andi	$k0, $k0, 0xfffc
	lw	$k0, 0($k0)
	srlv	$1, $k0, $k1
	andi	$1, $1, 0xff
	nop
	andi	$1, $1, 128
	bnez	$1, $BB32_7
	nop
# %bb.5:                                #   in Loop: Header=BB32_4 Depth=1
	j	$BB32_6
	nop
$BB32_6:                                #   in Loop: Header=BB32_4 Depth=1
	lw	$1, 76($fp)
	nop
	sll	$1, $1, 1
	sw	$1, 76($fp)
	lw	$1, 44($fp)
	nop
	addiu	$1, $1, -1
	sw	$1, 44($fp)
	j	$BB32_4
	nop
$BB32_7:
	lw	$1, 44($fp)
	nop
	addiu	$1, $1, -16
	sw	$1, 40($fp)
	lw	$1, 40($fp)
	nop
	slt	$k0, $1, $zero
	bne	$k0, $zero, $BB32_10
	nop
# %bb.8:
	j	$BB32_9
	nop
$BB32_9:
	lw	$1, 80($fp)
	lw	$2, 40($fp)
	nop
	srlv	$1, $1, $2
	sw	$1, 72($fp)
	j	$BB32_11
	nop
$BB32_10:
	lw	$1, 80($fp)
	lw	$2, 40($fp)
	addiu	$3, $zero, 0
	negu	$2, $2
	sllv	$1, $1, $2
	sw	$1, 72($fp)
	j	$BB32_11
	nop
$BB32_11:
	lw	$1, 72($fp)
	lui	$2, 65535
	addu	$4, $1, $2
	lui	$2, 1
	addu	$5, $1, $2
	jal	fix_div
	nop
	sw	$2, 68($fp)
	lw	$5, 68($fp)
	nop
	move	$4, $5
	jal	fix_mul
	nop
	sw	$2, 64($fp)
	lw	$1, 68($fp)
	nop
	sw	$1, 56($fp)
	lw	$1, 68($fp)
	nop
	sw	$1, 60($fp)
	lw	$4, 60($fp)
	lw	$5, 64($fp)
	nop
	jal	fix_mul
	nop
	sw	$2, 60($fp)
	lw	$1, 56($fp)
	nop
	sw	$1, 16($fp)                     # 4-byte Folded Spill
	lw	$4, 60($fp)
	lui	$1, %hi(recip)
	addiu	$1, $1, %lo(recip)
	sw	$1, 32($fp)                     # 4-byte Folded Spill
	lw	$5, 12($1)
	nop
	jal	fix_mul
	nop
	lw	$4, 16($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 56($fp)
	lw	$4, 60($fp)
	lw	$5, 64($fp)
	nop
	jal	fix_mul
	nop
	lw	$1, 32($fp)                     # 4-byte Folded Reload
	sw	$2, 60($fp)
	lw	$2, 56($fp)
	nop
	sw	$2, 20($fp)                     # 4-byte Folded Spill
	lw	$4, 60($fp)
	lw	$5, 20($1)
	nop
	jal	fix_mul
	nop
	lw	$4, 20($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 56($fp)
	lw	$4, 60($fp)
	lw	$5, 64($fp)
	nop
	jal	fix_mul
	nop
	lw	$1, 32($fp)                     # 4-byte Folded Reload
	sw	$2, 60($fp)
	lw	$2, 56($fp)
	nop
	sw	$2, 24($fp)                     # 4-byte Folded Spill
	lw	$4, 60($fp)
	lw	$5, 28($1)
	nop
	jal	fix_mul
	nop
	lw	$4, 24($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 56($fp)
	lw	$4, 60($fp)
	lw	$5, 64($fp)
	nop
	jal	fix_mul
	nop
	lw	$1, 32($fp)                     # 4-byte Folded Reload
	sw	$2, 60($fp)
	lw	$2, 56($fp)
	nop
	sw	$2, 28($fp)                     # 4-byte Folded Spill
	lw	$4, 60($fp)
	lw	$5, 36($1)
	nop
	jal	fix_mul
	nop
	lw	$4, 28($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 56($fp)
	lw	$4, 60($fp)
	lw	$5, 64($fp)
	nop
	jal	fix_mul
	nop
	lw	$1, 32($fp)                     # 4-byte Folded Reload
	sw	$2, 60($fp)
	lw	$2, 56($fp)
	nop
	sw	$2, 36($fp)                     # 4-byte Folded Spill
	lw	$4, 60($fp)
	lw	$5, 44($1)
	nop
	jal	fix_mul
	nop
	lw	$4, 36($fp)                     # 4-byte Folded Reload
	move	$5, $2
	jal	fix_add
	nop
	sw	$2, 56($fp)
	lw	$5, 56($fp)
	nop
	move	$4, $5
	jal	fix_add
	nop
	sw	$2, 52($fp)
	lw	$1, 40($fp)
	nop
	sll	$4, $1, 16
	ori	$5, $zero, 45426
	jal	fix_mul
	nop
	sw	$2, 48($fp)
	lw	$4, 52($fp)
	lw	$5, 48($fp)
	nop
	jal	fix_add
	nop
	sw	$2, 84($fp)
	j	$BB32_12
	nop
$BB32_12:
	lw	$2, 84($fp)
	move	$sp, $fp
	lw	$fp, 88($sp)                    # 4-byte Folded Reload
	lw	$ra, 92($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 96
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_ln
$func_end32:
	.size	fix_ln, ($func_end32)-fix_ln
                                        # -- End function
	.p2align	2                               # -- Begin function fix_sqrt
	.type	fix_sqrt,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_sqrt
fix_sqrt:                               # @fix_sqrt
	.frame	$fp,56,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -56
	sw	$ra, 52($sp)                    # 4-byte Folded Spill
	sw	$fp, 48($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 40($fp)
	lw	$1, 40($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB33_3
	nop
# %bb.1:
	j	$BB33_2
	nop
$BB33_2:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 44($fp)
	j	$BB33_23
	nop
$BB33_3:
	lw	$1, 40($fp)
	nop
	bnez	$1, $BB33_6
	nop
# %bb.4:
	j	$BB33_5
	nop
$BB33_5:
	sw	$zero, 44($fp)
	j	$BB33_23
	nop
$BB33_6:
	lw	$2, 40($fp)
	nop
	srl	$1, $2, 16
	sll	$2, $2, 16
	sw	$2, 36($fp)
	sw	$1, 32($fp)
	sw	$zero, 28($fp)
	sw	$zero, 24($fp)
	addiu	$1, $zero, 16384
	sw	$1, 16($fp)
	sw	$zero, 20($fp)
	j	$BB33_7
	nop
$BB33_7:                                # =>This Inner Loop Header: Depth=1
	lw	$4, 20($fp)
	lw	$1, 16($fp)
	lw	$2, 36($fp)
	lw	$3, 32($fp)
	nop
	sltu	$5, $3, $1
	xori	$5, $5, 1
	sw	$5, 8($fp)                      # 4-byte Folded Spill
	sltu	$2, $2, $4
	xori	$2, $2, 1
	xor	$1, $1, $3
	sltiu	$1, $1, 1
	sw	$2, 12($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB33_9
	nop
# %bb.8:                                #   in Loop: Header=BB33_7 Depth=1
	lw	$1, 8($fp)                      # 4-byte Folded Reload
	nop
	sw	$1, 12($fp)                     # 4-byte Folded Spill
$BB33_9:                                #   in Loop: Header=BB33_7 Depth=1
	lw	$1, 12($fp)                     # 4-byte Folded Reload
	nop
	bnez	$1, $BB33_12
	nop
# %bb.10:                               #   in Loop: Header=BB33_7 Depth=1
	j	$BB33_11
	nop
$BB33_11:                               #   in Loop: Header=BB33_7 Depth=1
	lw	$1, 20($fp)
	lw	$2, 16($fp)
	nop
	sll	$3, $2, 30
	srl	$1, $1, 2
	or	$1, $1, $3
	srl	$2, $2, 2
	sw	$2, 16($fp)
	sw	$1, 20($fp)
	j	$BB33_7
	nop
$BB33_12:
	j	$BB33_13
	nop
$BB33_13:                               # =>This Inner Loop Header: Depth=1
	lw	$2, 16($fp)
	lw	$1, 20($fp)
	nop
	or	$1, $1, $2
	beqz	$1, $BB33_22
	nop
# %bb.14:                               #   in Loop: Header=BB33_13 Depth=1
	j	$BB33_15
	nop
$BB33_15:                               #   in Loop: Header=BB33_13 Depth=1
	lw	$2, 36($fp)
	lw	$1, 32($fp)
	lw	$5, 28($fp)
	lw	$4, 24($fp)
	lw	$3, 20($fp)
	lw	$6, 16($fp)
	nop
	addu	$4, $4, $6
	addu	$3, $5, $3
	sltu	$5, $3, $5
	addu	$4, $4, $5
	sltu	$5, $1, $4
	sw	$5, 0($fp)                      # 4-byte Folded Spill
	xor	$1, $1, $4
	sltiu	$1, $1, 1
	sltu	$2, $2, $3
	sw	$2, 4($fp)                      # 4-byte Folded Spill
	bnez	$1, $BB33_17
	nop
# %bb.16:                               #   in Loop: Header=BB33_13 Depth=1
	lw	$1, 0($fp)                      # 4-byte Folded Reload
	nop
	sw	$1, 4($fp)                      # 4-byte Folded Spill
$BB33_17:                               #   in Loop: Header=BB33_13 Depth=1
	lw	$1, 4($fp)                      # 4-byte Folded Reload
	nop
	bnez	$1, $BB33_20
	nop
# %bb.18:                               #   in Loop: Header=BB33_13 Depth=1
	j	$BB33_19
	nop
$BB33_19:                               #   in Loop: Header=BB33_13 Depth=1
	lw	$2, 28($fp)
	lw	$1, 24($fp)
	lw	$3, 20($fp)
	lw	$4, 16($fp)
	nop
	addu	$1, $1, $4
	addu	$3, $2, $3
	sltu	$2, $3, $2
	addu	$4, $1, $2
	lw	$2, 36($fp)
	lw	$1, 32($fp)
	nop
	subu	$1, $1, $4
	sltu	$4, $2, $3
	subu	$1, $1, $4
	subu	$2, $2, $3
	sw	$2, 36($fp)
	sw	$1, 32($fp)
	lw	$2, 28($fp)
	lw	$1, 24($fp)
	nop
	sll	$3, $1, 31
	srl	$2, $2, 1
	or	$3, $2, $3
	srl	$1, $1, 1
	lw	$4, 16($fp)
	lw	$2, 20($fp)
	nop
	addu	$2, $3, $2
	sltu	$3, $2, $3
	addu	$1, $1, $4
	addu	$1, $1, $3
	sw	$2, 28($fp)
	sw	$1, 24($fp)
	j	$BB33_21
	nop
$BB33_20:                               #   in Loop: Header=BB33_13 Depth=1
	lw	$1, 28($fp)
	lw	$2, 24($fp)
	nop
	sll	$3, $2, 31
	srl	$1, $1, 1
	or	$1, $1, $3
	srl	$2, $2, 1
	sw	$2, 24($fp)
	sw	$1, 28($fp)
	j	$BB33_21
	nop
$BB33_21:                               #   in Loop: Header=BB33_13 Depth=1
	lw	$1, 20($fp)
	lw	$2, 16($fp)
	nop
	sll	$3, $2, 30
	srl	$1, $1, 2
	or	$1, $1, $3
	srl	$2, $2, 2
	sw	$2, 16($fp)
	sw	$1, 20($fp)
	j	$BB33_13
	nop
$BB33_22:
	lw	$1, 28($fp)
	nop
	sw	$1, 44($fp)
	j	$BB33_23
	nop
$BB33_23:
	lw	$2, 44($fp)
	move	$sp, $fp
	lw	$fp, 48($sp)                    # 4-byte Folded Reload
	lw	$ra, 52($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 56
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_sqrt
$func_end33:
	.size	fix_sqrt, ($func_end33)-fix_sqrt
                                        # -- End function
	.p2align	2                               # -- Begin function fix_asin
	.type	fix_asin,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_asin
fix_asin:                               # @fix_asin
	.frame	$fp,56,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -56
	sw	$ra, 52($sp)                    # 4-byte Folded Spill
	sw	$fp, 48($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 40($fp)
	lw	$2, 40($fp)
	lui	$1, 1
	slt	$1, $1, $2
	bnez	$1, $BB34_4
	nop
# %bb.1:
	j	$BB34_2
	nop
$BB34_2:
	lw	$2, 40($fp)
	lui	$1, 65534
	ori	$1, $1, 65535
	slt	$1, $1, $2
	bnez	$1, $BB34_5
	nop
# %bb.3:
	j	$BB34_4
	nop
$BB34_4:
	lui	$2, %hi(g_err)
	addiu	$1, $zero, 1
	sw	$1, %lo(g_err)($2)
	sw	$zero, 44($fp)
	j	$BB34_20
	nop
$BB34_5:
	lw	$1, 40($fp)
	lui	$2, 1
	bne	$1, $2, $BB34_8
	nop
# %bb.6:
	j	$BB34_7
	nop
$BB34_7:
	lui	$1, 1
	ori	$1, $1, 37408
	sw	$1, 44($fp)
	j	$BB34_20
	nop
$BB34_8:
	lw	$1, 40($fp)
	lui	$2, 65535
	bne	$1, $2, $BB34_11
	nop
# %bb.9:
	j	$BB34_10
	nop
$BB34_10:
	lui	$1, 65534
	ori	$1, $1, 28128
	sw	$1, 44($fp)
	j	$BB34_20
	nop
$BB34_11:
	lw	$5, 40($fp)
	nop
	move	$4, $5
	jal	fix_mul
	nop
	sw	$2, 36($fp)
	lw	$5, 36($fp)
	lui	$4, 1
	jal	fix_sub
	nop
	sw	$2, 32($fp)
	lw	$1, 32($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB34_14
	nop
# %bb.12:
	j	$BB34_13
	nop
$BB34_13:
	sw	$zero, 32($fp)
	j	$BB34_14
	nop
$BB34_14:
	lw	$4, 32($fp)
	nop
	jal	fix_sqrt
	nop
	sw	$2, 28($fp)
	lw	$1, 28($fp)
	nop
	bnez	$1, $BB34_19
	nop
# %bb.15:
	j	$BB34_16
	nop
$BB34_16:
	lw	$1, 40($fp)
	nop
	slti	$1, $1, 0
	lui	$2, 1
	ori	$2, $2, 37408
	sw	$2, 16($fp)                     # 4-byte Folded Spill
	lui	$2, 65534
	ori	$2, $2, 28128
	sw	$2, 20($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB34_18
	nop
# %bb.17:
	lw	$1, 16($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 20($fp)                     # 4-byte Folded Spill
$BB34_18:
	lw	$1, 20($fp)                     # 4-byte Folded Reload
	nop
	sw	$1, 44($fp)
	j	$BB34_20
	nop
$BB34_19:
	lw	$4, 40($fp)
	lw	$5, 28($fp)
	nop
	jal	fix_div
	nop
	sw	$2, 24($fp)
	lw	$4, 24($fp)
	nop
	jal	fix_atan
	nop
	sw	$2, 44($fp)
	j	$BB34_20
	nop
$BB34_20:
	lw	$2, 44($fp)
	move	$sp, $fp
	lw	$fp, 48($sp)                    # 4-byte Folded Reload
	lw	$ra, 52($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 56
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_asin
$func_end34:
	.size	fix_asin, ($func_end34)-fix_asin
                                        # -- End function
	.p2align	2                               # -- Begin function fix_acos
	.type	fix_acos,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_acos
fix_acos:                               # @fix_acos
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 20($fp)
	lw	$4, 20($fp)
	nop
	jal	fix_asin
	nop
	move	$5, $2
	lui	$1, 1
	ori	$4, $1, 37408
	jal	fix_sub
	nop
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_acos
$func_end35:
	.size	fix_acos, ($func_end35)-fix_acos
                                        # -- End function
	.p2align	2                               # -- Begin function fix_atan
	.type	fix_atan,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_atan
fix_atan:                               # @fix_atan
	.frame	$fp,56,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -56
	sw	$ra, 52($sp)                    # 4-byte Folded Spill
	sw	$fp, 48($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 40($fp)
	lw	$1, 40($fp)
	nop
	bnez	$1, $BB36_3
	nop
# %bb.1:
	j	$BB36_2
	nop
$BB36_2:
	sw	$zero, 44($fp)
	j	$BB36_19
	nop
$BB36_3:
	lw	$4, 40($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 36($fp)
	lw	$2, 36($fp)
	lui	$1, 1
	sltu	$1, $1, $2
	bnez	$1, $BB36_6
	nop
# %bb.4:
	j	$BB36_5
	nop
$BB36_5:
	lw	$4, 36($fp)
	nop
	jal	cordic_atan
	nop
	sw	$2, 32($fp)
	j	$BB36_15
	nop
$BB36_6:
	lw	$1, 36($fp)
	lui	$2, 32768
	bne	$1, $2, $BB36_9
	nop
# %bb.7:
	j	$BB36_8
	nop
$BB36_8:
	lui	$1, 1
	ori	$1, $1, 37408
	sw	$1, 32($fp)
	j	$BB36_14
	nop
$BB36_9:
	lw	$1, 36($fp)
	lui	$2, 32767
	ori	$2, $2, 65280
	sltu	$1, $1, $2
	bnez	$1, $BB36_12
	nop
# %bb.10:
	j	$BB36_11
	nop
$BB36_11:
	lui	$1, 1
	ori	$1, $1, 37408
	sw	$1, 32($fp)
	j	$BB36_13
	nop
$BB36_12:
	lui	$1, 1
	sw	$1, 16($fp)                     # 4-byte Folded Spill
	sw	$1, 28($fp)
	lw	$1, 36($fp)
	nop
	sw	$1, 24($fp)
	lw	$4, 28($fp)
	lw	$5, 24($fp)
	nop
	jal	fix_div
	nop
	sw	$2, 20($fp)
	lw	$4, 20($fp)
	nop
	jal	cordic_atan
	nop
	lw	$1, 16($fp)                     # 4-byte Folded Reload
	nop
	ori	$1, $1, 37408
	subu	$1, $1, $2
	sw	$1, 32($fp)
	j	$BB36_13
	nop
$BB36_13:
	j	$BB36_14
	nop
$BB36_14:
	j	$BB36_15
	nop
$BB36_15:
	lw	$1, 40($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB36_18
	nop
# %bb.16:
	j	$BB36_17
	nop
$BB36_17:
	lw	$1, 32($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 44($fp)
	j	$BB36_19
	nop
$BB36_18:
	lw	$1, 32($fp)
	nop
	sw	$1, 44($fp)
	j	$BB36_19
	nop
$BB36_19:
	lw	$2, 44($fp)
	move	$sp, $fp
	lw	$fp, 48($sp)                    # 4-byte Folded Reload
	lw	$ra, 52($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 56
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_atan
$func_end36:
	.size	fix_atan, ($func_end36)-fix_atan
                                        # -- End function
	.p2align	2                               # -- Begin function mul_u32
	.type	mul_u32,@function
	.set	nomicromips
	.set	nomips16
	.ent	mul_u32
mul_u32:                                # @mul_u32
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 20($fp)
	sw	$5, 16($fp)
	sw	$zero, 12($fp)
	sw	$zero, 8($fp)
	lw	$1, 20($fp)
	nop
	sw	$1, 4($fp)
	sw	$zero, 0($fp)
	j	$BB37_1
	nop
$BB37_1:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 16($fp)
	nop
	beqz	$1, $BB37_7
	nop
# %bb.2:                                #   in Loop: Header=BB37_1 Depth=1
	j	$BB37_3
	nop
$BB37_3:                                #   in Loop: Header=BB37_1 Depth=1
	addiu	$k0, $fp, 19
	andi	$k1, $k0, 3
	xori	$k1, $k1, 3
	sll	$k1, $k1, 3
	andi	$k0, $k0, 0xfffc
	lw	$k0, 0($k0)
	srlv	$1, $k0, $k1
	andi	$1, $1, 0xff
	nop
	andi	$1, $1, 1
	beqz	$1, $BB37_6
	nop
# %bb.4:                                #   in Loop: Header=BB37_1 Depth=1
	j	$BB37_5
	nop
$BB37_5:                                #   in Loop: Header=BB37_1 Depth=1
	lw	$2, 4($fp)
	lw	$4, 0($fp)
	lw	$3, 12($fp)
	lw	$1, 8($fp)
	nop
	addu	$1, $1, $4
	addu	$2, $3, $2
	sltu	$3, $2, $3
	addu	$1, $1, $3
	sw	$2, 12($fp)
	sw	$1, 8($fp)
	j	$BB37_6
	nop
$BB37_6:                                #   in Loop: Header=BB37_1 Depth=1
	lw	$1, 16($fp)
	nop
	srl	$1, $1, 1
	sw	$1, 16($fp)
	lw	$1, 0($fp)
	lw	$2, 4($fp)
	nop
	srl	$3, $2, 31
	sll	$1, $1, 1
	or	$1, $1, $3
	sll	$2, $2, 1
	sw	$2, 4($fp)
	sw	$1, 0($fp)
	j	$BB37_1
	nop
$BB37_7:
	lw	$2, 8($fp)
	lw	$3, 12($fp)
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	mul_u32
$func_end37:
	.size	mul_u32, ($func_end37)-mul_u32
                                        # -- End function
	.p2align	2                               # -- Begin function fix_sincos
	.type	fix_sincos,@function
	.set	nomicromips
	.set	nomips16
	.ent	fix_sincos
fix_sincos:                             # @fix_sincos
	.frame	$fp,96,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -96
	sw	$ra, 92($sp)                    # 4-byte Folded Spill
	sw	$fp, 88($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 84($fp)
	sw	$5, 80($fp)
	sw	$6, 76($fp)
	lw	$4, 84($fp)
	nop
	jal	abs_u32
	nop
	sw	$2, 72($fp)
	lw	$4, 72($fp)
	lui	$1, 6
	ori	$5, $1, 18559
	addiu	$6, $fp, 68
	jal	udiv32
	nop
	sw	$2, 64($fp)
	lw	$1, 84($fp)
	nop
	srl	$1, $1, 31
	sw	$1, 20($fp)
	lw	$1, 20($fp)
	nop
	bnez	$1, $BB38_7
	nop
# %bb.1:
	j	$BB38_2
	nop
$BB38_2:
	lw	$1, 68($fp)
	lui	$2, 3
	ori	$2, $2, 9280
	sltu	$1, $1, $2
	bnez	$1, $BB38_5
	nop
# %bb.3:
	j	$BB38_4
	nop
$BB38_4:
	lw	$1, 68($fp)
	lui	$2, 65529
	ori	$2, $2, 46977
	addu	$1, $1, $2
	sw	$1, 60($fp)
	j	$BB38_6
	nop
$BB38_5:
	lw	$1, 68($fp)
	nop
	sw	$1, 60($fp)
	j	$BB38_6
	nop
$BB38_6:
	j	$BB38_12
	nop
$BB38_7:
	lw	$1, 68($fp)
	lui	$2, 3
	ori	$2, $2, 9280
	sltu	$1, $1, $2
	bnez	$1, $BB38_10
	nop
# %bb.8:
	j	$BB38_9
	nop
$BB38_9:
	lw	$2, 68($fp)
	lui	$1, 6
	ori	$1, $1, 18559
	subu	$1, $1, $2
	sw	$1, 60($fp)
	j	$BB38_11
	nop
$BB38_10:
	lw	$1, 68($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 60($fp)
	j	$BB38_11
	nop
$BB38_11:
	j	$BB38_12
	nop
$BB38_12:
	sw	$zero, 24($fp)
	lw	$1, 60($fp)
	lui	$2, 1
	ori	$2, $2, 37409
	slt	$1, $1, $2
	bnez	$1, $BB38_15
	nop
# %bb.13:
	j	$BB38_14
	nop
$BB38_14:
	lw	$4, 60($fp)
	lui	$1, 3
	ori	$5, $1, 9279
	jal	fix_sub
	nop
	sw	$2, 60($fp)
	addiu	$1, $zero, 1
	sw	$1, 24($fp)
	j	$BB38_19
	nop
$BB38_15:
	lw	$2, 60($fp)
	lui	$1, 65534
	ori	$1, $1, 28127
	slt	$1, $1, $2
	bnez	$1, $BB38_18
	nop
# %bb.16:
	j	$BB38_17
	nop
$BB38_17:
	lw	$4, 60($fp)
	lui	$1, 3
	ori	$5, $1, 9279
	jal	fix_add
	nop
	sw	$2, 60($fp)
	addiu	$1, $zero, 1
	sw	$1, 24($fp)
	j	$BB38_18
	nop
$BB38_18:
	j	$BB38_19
	nop
$BB38_19:
	lw	$1, 60($fp)
	nop
	sll	$1, $1, 4
	sw	$1, 48($fp)
	lui	$1, 9
	ori	$1, $1, 46927
	sw	$1, 56($fp)
	sw	$zero, 52($fp)
	sw	$zero, 16($fp)
	j	$BB38_20
	nop
$BB38_20:                               # =>This Inner Loop Header: Depth=1
	lw	$1, 16($fp)
	nop
	slti	$1, $1, 21
	beqz	$1, $BB38_28
	nop
# %bb.21:                               #   in Loop: Header=BB38_20 Depth=1
	j	$BB38_22
	nop
$BB38_22:                               #   in Loop: Header=BB38_20 Depth=1
	lw	$1, 48($fp)
	nop
	slt	$k0, $1, $zero
	bne	$k0, $zero, $BB38_25
	nop
# %bb.23:                               #   in Loop: Header=BB38_20 Depth=1
	j	$BB38_24
	nop
$BB38_24:                               #   in Loop: Header=BB38_20 Depth=1
	lw	$1, 56($fp)
	lw	$2, 52($fp)
	lw	$3, 16($fp)
	nop
	srav	$2, $2, $3
	subu	$1, $1, $2
	sw	$1, 44($fp)
	lw	$1, 52($fp)
	lw	$2, 56($fp)
	lw	$3, 16($fp)
	nop
	srav	$2, $2, $3
	addu	$1, $1, $2
	sw	$1, 40($fp)
	lw	$1, 48($fp)
	lw	$3, 16($fp)
	lui	$2, %hi(atan_q20)
	addiu	$2, $2, %lo(atan_q20)
	sll	$3, $3, 2
	addu	$2, $2, $3
	lw	$2, 0($2)
	nop
	subu	$1, $1, $2
	sw	$1, 36($fp)
	j	$BB38_26
	nop
$BB38_25:                               #   in Loop: Header=BB38_20 Depth=1
	lw	$1, 56($fp)
	lw	$2, 52($fp)
	lw	$3, 16($fp)
	nop
	srav	$2, $2, $3
	addu	$1, $1, $2
	sw	$1, 44($fp)
	lw	$1, 52($fp)
	lw	$2, 56($fp)
	lw	$3, 16($fp)
	nop
	srav	$2, $2, $3
	subu	$1, $1, $2
	sw	$1, 40($fp)
	lw	$1, 48($fp)
	lw	$3, 16($fp)
	lui	$2, %hi(atan_q20)
	addiu	$2, $2, %lo(atan_q20)
	sll	$3, $3, 2
	addu	$2, $2, $3
	lw	$2, 0($2)
	nop
	addu	$1, $1, $2
	sw	$1, 36($fp)
	j	$BB38_26
	nop
$BB38_26:                               #   in Loop: Header=BB38_20 Depth=1
	lw	$1, 44($fp)
	nop
	sw	$1, 56($fp)
	lw	$1, 40($fp)
	nop
	sw	$1, 52($fp)
	lw	$1, 36($fp)
	nop
	sw	$1, 48($fp)
	j	$BB38_27
	nop
$BB38_27:                               #   in Loop: Header=BB38_20 Depth=1
	lw	$1, 16($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 16($fp)
	j	$BB38_20
	nop
$BB38_28:
	lw	$1, 56($fp)
	nop
	addiu	$1, $1, 8
	sra	$1, $1, 4
	sw	$1, 32($fp)
	lw	$1, 52($fp)
	nop
	addiu	$1, $1, 8
	sra	$1, $1, 4
	sw	$1, 28($fp)
	lw	$1, 24($fp)
	nop
	beqz	$1, $BB38_31
	nop
# %bb.29:
	j	$BB38_30
	nop
$BB38_30:
	lw	$1, 32($fp)
	addiu	$2, $zero, 0
	negu	$1, $1
	sw	$1, 32($fp)
	lw	$1, 28($fp)
	nop
	negu	$1, $1
	sw	$1, 28($fp)
	j	$BB38_31
	nop
$BB38_31:
	lw	$1, 32($fp)
	lw	$2, 76($fp)
	nop
	sw	$1, 0($2)
	lw	$1, 28($fp)
	lw	$2, 80($fp)
	nop
	sw	$1, 0($2)
	move	$sp, $fp
	lw	$fp, 88($sp)                    # 4-byte Folded Reload
	lw	$ra, 92($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 96
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	fix_sincos
$func_end38:
	.size	fix_sincos, ($func_end38)-fix_sincos
                                        # -- End function
	.p2align	2                               # -- Begin function cordic_atan
	.type	cordic_atan,@function
	.set	nomicromips
	.set	nomips16
	.ent	cordic_atan
cordic_atan:                            # @cordic_atan
	.frame	$fp,40,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -40
	sw	$ra, 36($sp)                    # 4-byte Folded Spill
	sw	$fp, 32($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 28($fp)
	lui	$1, 16
	sw	$1, 24($fp)
	lw	$1, 28($fp)
	nop
	sll	$1, $1, 4
	sw	$1, 20($fp)
	sw	$zero, 16($fp)
	sw	$zero, 0($fp)
	j	$BB39_1
	nop
$BB39_1:                                # =>This Inner Loop Header: Depth=1
	lw	$1, 0($fp)
	nop
	slti	$1, $1, 21
	beqz	$1, $BB39_13
	nop
# %bb.2:                                #   in Loop: Header=BB39_1 Depth=1
	j	$BB39_3
	nop
$BB39_3:                                #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 20($fp)
	nop
	blez	$1, $BB39_6
	nop
# %bb.4:                                #   in Loop: Header=BB39_1 Depth=1
	j	$BB39_5
	nop
$BB39_5:                                #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 24($fp)
	lw	$2, 20($fp)
	lw	$3, 0($fp)
	nop
	srav	$2, $2, $3
	addu	$1, $1, $2
	sw	$1, 12($fp)
	lw	$1, 20($fp)
	lw	$2, 24($fp)
	lw	$3, 0($fp)
	nop
	srav	$2, $2, $3
	subu	$1, $1, $2
	sw	$1, 8($fp)
	lw	$1, 16($fp)
	lw	$3, 0($fp)
	lui	$2, %hi(atan_q20)
	addiu	$2, $2, %lo(atan_q20)
	sll	$3, $3, 2
	addu	$2, $2, $3
	lw	$2, 0($2)
	nop
	addu	$1, $1, $2
	sw	$1, 4($fp)
	j	$BB39_11
	nop
$BB39_6:                                #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 20($fp)
	nop
	slt	$k0, $1, $zero
	beq	$k0, $zero, $BB39_9
	nop
# %bb.7:                                #   in Loop: Header=BB39_1 Depth=1
	j	$BB39_8
	nop
$BB39_8:                                #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 24($fp)
	lw	$2, 20($fp)
	lw	$3, 0($fp)
	nop
	srav	$2, $2, $3
	subu	$1, $1, $2
	sw	$1, 12($fp)
	lw	$1, 20($fp)
	lw	$2, 24($fp)
	lw	$3, 0($fp)
	nop
	srav	$2, $2, $3
	addu	$1, $1, $2
	sw	$1, 8($fp)
	lw	$1, 16($fp)
	lw	$3, 0($fp)
	lui	$2, %hi(atan_q20)
	addiu	$2, $2, %lo(atan_q20)
	sll	$3, $3, 2
	addu	$2, $2, $3
	lw	$2, 0($2)
	nop
	subu	$1, $1, $2
	sw	$1, 4($fp)
	j	$BB39_10
	nop
$BB39_9:                                #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 24($fp)
	nop
	sw	$1, 12($fp)
	lw	$1, 20($fp)
	nop
	sw	$1, 8($fp)
	lw	$1, 16($fp)
	nop
	sw	$1, 4($fp)
	j	$BB39_10
	nop
$BB39_10:                               #   in Loop: Header=BB39_1 Depth=1
	j	$BB39_11
	nop
$BB39_11:                               #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 12($fp)
	nop
	sw	$1, 24($fp)
	lw	$1, 8($fp)
	nop
	sw	$1, 20($fp)
	lw	$1, 4($fp)
	nop
	sw	$1, 16($fp)
	j	$BB39_12
	nop
$BB39_12:                               #   in Loop: Header=BB39_1 Depth=1
	lw	$1, 0($fp)
	nop
	addiu	$1, $1, 1
	sw	$1, 0($fp)
	j	$BB39_1
	nop
$BB39_13:
	lw	$1, 16($fp)
	nop
	addiu	$1, $1, 8
	sra	$2, $1, 4
	move	$sp, $fp
	lw	$fp, 32($sp)                    # 4-byte Folded Reload
	lw	$ra, 36($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 40
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	cordic_atan
$func_end39:
	.size	cordic_atan, ($func_end39)-cordic_atan
                                        # -- End function
	.p2align	2                               # -- Begin function append_token
	.type	append_token,@function
	.set	nomicromips
	.set	nomips16
	.ent	append_token
append_token:                           # @append_token
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 8($fp)
	sw	$5, 4($fp)
	lui	$1, %hi(tok_count)
	lw	$1, %lo(tok_count)($1)
	nop
	slti	$1, $1, 128
	bnez	$1, $BB40_3
	nop
# %bb.1:
	j	$BB40_2
	nop
$BB40_2:
	sw	$zero, 12($fp)
	j	$BB40_4
	nop
$BB40_3:
	lw	$1, 8($fp)
	lui	$2, %hi(tok_count)
	lw	$4, %lo(tok_count)($2)
	lui	$3, %hi(tok_type)
	addiu	$3, $3, %lo(tok_type)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$1, 4($fp)
	lw	$4, %lo(tok_count)($2)
	lui	$3, %hi(tok_val)
	addiu	$3, $3, %lo(tok_val)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$1, %lo(tok_count)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(tok_count)($2)
	addiu	$1, $zero, 1
	sw	$1, 12($fp)
	j	$BB40_4
	nop
$BB40_4:
	lw	$2, 12($fp)
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	append_token
$func_end40:
	.size	append_token, ($func_end40)-append_token
                                        # -- End function
	.p2align	2                               # -- Begin function parse_and_run
	.type	parse_and_run,@function
	.set	nomicromips
	.set	nomips16
	.ent	parse_and_run
parse_and_run:                          # @parse_and_run
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	jal	parse_tokens
	nop
	bnez	$2, $BB41_3
	nop
# %bb.1:
	j	$BB41_2
	nop
$BB41_2:
	jal	enter_error
	nop
	j	$BB41_13
	nop
$BB41_3:
	lui	$1, %hi(parsed_is_eq)
	lw	$1, %lo(parsed_is_eq)($1)
	nop
	beqz	$1, $BB41_6
	nop
# %bb.4:
	j	$BB41_5
	nop
$BB41_5:
	jal	enter_init_state
	nop
	j	$BB41_13
	nop
$BB41_6:
	addiu	$4, $zero, 1
	jal	set_status
	nop
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	addiu	$4, $zero, 0
	addiu	$5, $fp, 20
	addiu	$6, $fp, 16
	jal	eval_rpn
	nop
	bnez	$2, $BB41_9
	nop
# %bb.7:
	j	$BB41_8
	nop
$BB41_8:
	jal	enter_error
	nop
	j	$BB41_13
	nop
$BB41_9:
	lw	$4, 16($fp)
	nop
	jal	imag_display_ok
	nop
	bnez	$2, $BB41_12
	nop
# %bb.10:
	j	$BB41_11
	nop
$BB41_11:
	jal	enter_error
	nop
	j	$BB41_13
	nop
$BB41_12:
	lw	$4, 20($fp)
	lw	$5, 16($fp)
	addiu	$6, $zero, 0
	jal	put_result
	nop
	lui	$2, %hi(calc_state)
	addiu	$1, $zero, 3
	sw	$1, %lo(calc_state)($2)
	j	$BB41_13
	nop
$BB41_13:
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	parse_and_run
$func_end41:
	.size	parse_and_run, ($func_end41)-parse_and_run
                                        # -- End function
	.p2align	2                               # -- Begin function parse_tokens
	.type	parse_tokens,@function
	.set	nomicromips
	.set	nomips16
	.ent	parse_tokens
parse_tokens:                           # @parse_tokens
	.frame	$fp,48,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -48
	sw	$ra, 44($sp)                    # 4-byte Folded Spill
	sw	$fp, 40($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(p_pos)
	sw	$zero, %lo(p_pos)($1)
	lui	$1, %hi(op_sp)
	sw	$zero, %lo(op_sp)($1)
	lui	$1, %hi(rpn_count)
	sw	$zero, %lo(rpn_count)($1)
	lui	$2, %hi(p_expect)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_expect)($2)
	lui	$1, %hi(p_func_wait)
	sw	$zero, %lo(p_func_wait)($1)
	lui	$1, %hi(p_eq_seen)
	sw	$zero, %lo(p_eq_seen)($1)
	lui	$1, %hi(p_saw_x)
	sw	$zero, %lo(p_saw_x)($1)
	lui	$1, %hi(p_saw_i)
	sw	$zero, %lo(p_saw_i)($1)
	lui	$1, %hi(p_paren)
	sw	$zero, %lo(p_paren)($1)
	lui	$1, %hi(p_error)
	sw	$zero, %lo(p_error)($1)
	lui	$1, %hi(parsed_is_eq)
	sw	$zero, %lo(parsed_is_eq)($1)
	j	$BB42_1
	nop
$BB42_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB42_58 Depth 2
	lui	$1, %hi(p_pos)
	lw	$1, %lo(p_pos)($1)
	lui	$2, %hi(tok_count)
	lw	$2, %lo(tok_count)($2)
	nop
	slt	$1, $1, $2
	beqz	$1, $BB42_119
	nop
# %bb.2:                                #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_3
	nop
$BB42_3:                                #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_pos)
	lw	$2, %lo(p_pos)($1)
	lui	$1, %hi(tok_type)
	addiu	$1, $1, %lo(tok_type)
	sll	$2, $2, 2
	addu	$1, $1, $2
	lw	$1, 0($1)
	nop
	sw	$1, 32($fp)
	lui	$1, %hi(p_func_wait)
	lw	$1, %lo(p_func_wait)($1)
	nop
	beqz	$1, $BB42_12
	nop
# %bb.4:                                #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_5
	nop
$BB42_5:                                #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 18
	beq	$1, $2, $BB42_8
	nop
# %bb.6:
	j	$BB42_7
	nop
$BB42_7:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_8:                                #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	slti	$1, $1, 128
	bnez	$1, $BB42_11
	nop
# %bb.9:
	j	$BB42_10
	nop
$BB42_10:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_11:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(op_sp)
	lw	$3, %lo(op_sp)($2)
	lui	$1, %hi(op_stack)
	addiu	$1, $1, %lo(op_stack)
	sll	$3, $3, 2
	addu	$3, $1, $3
	addiu	$1, $zero, 18
	sw	$1, 0($3)
	lw	$1, %lo(op_sp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(op_sp)($2)
	lui	$1, %hi(p_func_wait)
	sw	$zero, %lo(p_func_wait)($1)
	lui	$2, %hi(p_paren)
	lw	$1, %lo(p_paren)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_paren)($2)
	lui	$2, %hi(p_expect)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_expect)($2)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_12:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_expect)
	lw	$1, %lo(p_expect)($1)
	nop
	bnez	$1, $BB42_20
	nop
# %bb.13:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_14
	nop
$BB42_14:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$4, 32($fp)
	nop
	jal	is_operand_start
	nop
	beqz	$2, $BB42_20
	nop
# %bb.15:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_16
	nop
$BB42_16:                               #   in Loop: Header=BB42_1 Depth=1
	addiu	$4, $zero, 6
	addiu	$5, $zero, 2
	addiu	$6, $zero, 1
	jal	p_push_operator
	nop
	bnez	$2, $BB42_19
	nop
# %bb.17:
	j	$BB42_18
	nop
$BB42_18:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_19:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(p_expect)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_expect)($2)
	j	$BB42_1
	nop
$BB42_20:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$4, 32($fp)
	nop
	jal	is_func_type
	nop
	beqz	$2, $BB42_26
	nop
# %bb.21:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_22
	nop
$BB42_22:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	slti	$1, $1, 128
	bnez	$1, $BB42_25
	nop
# %bb.23:
	j	$BB42_24
	nop
$BB42_24:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_25:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	lui	$2, %hi(op_sp)
	lw	$4, %lo(op_sp)($2)
	lui	$3, %hi(op_stack)
	addiu	$3, $3, %lo(op_stack)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$1, %lo(op_sp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(op_sp)($2)
	lui	$2, %hi(p_func_wait)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_func_wait)($2)
	lui	$2, %hi(p_expect)
	sw	$1, %lo(p_expect)($2)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_26:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$4, 32($fp)
	nop
	jal	is_value_type
	nop
	beqz	$2, $BB42_42
	nop
# %bb.27:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_28
	nop
$BB42_28:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	nop
	sw	$1, 24($fp)                     # 4-byte Folded Spill
	bnez	$1, $BB42_31
	nop
# %bb.29:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_30
	nop
$BB42_30:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_pos)
	lw	$2, %lo(p_pos)($1)
	lui	$1, %hi(tok_val)
	addiu	$1, $1, %lo(tok_val)
	sll	$2, $2, 2
	addu	$1, $1, $2
	lw	$1, 0($1)
	nop
	sw	$1, 20($fp)                     # 4-byte Folded Spill
	j	$BB42_32
	nop
$BB42_31:                               #   in Loop: Header=BB42_1 Depth=1
	addiu	$1, $zero, 0
	sw	$1, 20($fp)                     # 4-byte Folded Spill
	j	$BB42_32
	nop
$BB42_32:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$4, 24($fp)                     # 4-byte Folded Reload
	lw	$5, 20($fp)                     # 4-byte Folded Reload
	nop
	jal	p_emit
	nop
	bnez	$2, $BB42_35
	nop
# %bb.33:
	j	$BB42_34
	nop
$BB42_34:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_35:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 3
	bne	$1, $2, $BB42_38
	nop
# %bb.36:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_37
	nop
$BB42_37:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(p_saw_x)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_saw_x)($2)
	j	$BB42_38
	nop
$BB42_38:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 2
	bne	$1, $2, $BB42_41
	nop
# %bb.39:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_40
	nop
$BB42_40:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(p_saw_i)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_saw_i)($2)
	j	$BB42_41
	nop
$BB42_41:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_expect)
	sw	$zero, %lo(p_expect)($1)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_42:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 18
	bne	$1, $2, $BB42_48
	nop
# %bb.43:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_44
	nop
$BB42_44:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	slti	$1, $1, 128
	bnez	$1, $BB42_47
	nop
# %bb.45:
	j	$BB42_46
	nop
$BB42_46:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_47:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(op_sp)
	lw	$3, %lo(op_sp)($2)
	lui	$1, %hi(op_stack)
	addiu	$1, $1, %lo(op_stack)
	sll	$3, $3, 2
	addu	$3, $1, $3
	addiu	$1, $zero, 18
	sw	$1, 0($3)
	lw	$1, %lo(op_sp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(op_sp)($2)
	lui	$2, %hi(p_paren)
	lw	$1, %lo(p_paren)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_paren)($2)
	lui	$2, %hi(p_expect)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_expect)($2)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_48:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 19
	bne	$1, $2, $BB42_82
	nop
# %bb.49:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_50
	nop
$BB42_50:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_expect)
	lw	$1, %lo(p_expect)($1)
	nop
	bnez	$1, $BB42_56
	nop
# %bb.51:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_52
	nop
$BB42_52:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_func_wait)
	lw	$1, %lo(p_func_wait)($1)
	nop
	bnez	$1, $BB42_56
	nop
# %bb.53:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_54
	nop
$BB42_54:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_paren)
	lw	$1, %lo(p_paren)($1)
	nop
	bnez	$1, $BB42_57
	nop
# %bb.55:
	j	$BB42_56
	nop
$BB42_56:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_57:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_58
	nop
$BB42_58:                               #   Parent Loop BB42_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	blez	$1, $BB42_70
	nop
# %bb.59:                               #   in Loop: Header=BB42_58 Depth=2
	j	$BB42_60
	nop
$BB42_60:                               #   in Loop: Header=BB42_58 Depth=2
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(op_stack)
	addiu	$2, $2, %lo(op_stack)
	addu	$1, $1, $2
	lw	$1, -4($1)
	nop
	sw	$1, 32($fp)
	lw	$1, 32($fp)
	addiu	$2, $zero, 18
	bne	$1, $2, $BB42_63
	nop
# %bb.61:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_62
	nop
$BB42_62:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_70
	nop
$BB42_63:                               #   in Loop: Header=BB42_58 Depth=2
	lw	$4, 32($fp)
	nop
	jal	is_real_op_type
	nop
	bnez	$2, $BB42_66
	nop
# %bb.64:
	j	$BB42_65
	nop
$BB42_65:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_66:                               #   in Loop: Header=BB42_58 Depth=2
	jal	p_pop_emit
	nop
	bnez	$2, $BB42_69
	nop
# %bb.67:
	j	$BB42_68
	nop
$BB42_68:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_69:                               #   in Loop: Header=BB42_58 Depth=2
	j	$BB42_58
	nop
$BB42_70:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	bgtz	$1, $BB42_73
	nop
# %bb.71:
	j	$BB42_72
	nop
$BB42_72:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_73:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$2, %lo(op_sp)($1)
	nop
	addiu	$2, $2, -1
	sw	$2, %lo(op_sp)($1)
	lui	$3, %hi(p_paren)
	lw	$2, %lo(p_paren)($3)
	nop
	addiu	$2, $2, -1
	sw	$2, %lo(p_paren)($3)
	lw	$1, %lo(op_sp)($1)
	nop
	blez	$1, $BB42_81
	nop
# %bb.74:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_75
	nop
$BB42_75:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(op_stack)
	addiu	$2, $2, %lo(op_stack)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	is_func_type
	nop
	beqz	$2, $BB42_81
	nop
# %bb.76:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_77
	nop
$BB42_77:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(op_sp)
	lw	$1, %lo(op_sp)($2)
	nop
	sll	$1, $1, 2
	lui	$3, %hi(op_stack)
	addiu	$3, $3, %lo(op_stack)
	addu	$1, $1, $3
	lw	$1, -4($1)
	nop
	sw	$1, 28($fp)
	lw	$1, %lo(op_sp)($2)
	nop
	addiu	$1, $1, -1
	sw	$1, %lo(op_sp)($2)
	lw	$4, 28($fp)
	addiu	$5, $zero, 0
	jal	p_emit
	nop
	bnez	$2, $BB42_80
	nop
# %bb.78:
	j	$BB42_79
	nop
$BB42_79:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_80:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_81
	nop
$BB42_81:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_expect)
	sw	$zero, %lo(p_expect)($1)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_82:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 20
	bne	$1, $2, $BB42_97
	nop
# %bb.83:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_84
	nop
$BB42_84:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_expect)
	lw	$1, %lo(p_expect)($1)
	nop
	bnez	$1, $BB42_92
	nop
# %bb.85:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_86
	nop
$BB42_86:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_func_wait)
	lw	$1, %lo(p_func_wait)($1)
	nop
	bnez	$1, $BB42_92
	nop
# %bb.87:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_88
	nop
$BB42_88:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_paren)
	lw	$1, %lo(p_paren)($1)
	nop
	bnez	$1, $BB42_92
	nop
# %bb.89:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_90
	nop
$BB42_90:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_eq_seen)
	lw	$1, %lo(p_eq_seen)($1)
	nop
	beqz	$1, $BB42_93
	nop
# %bb.91:
	j	$BB42_92
	nop
$BB42_92:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_93:                               #   in Loop: Header=BB42_1 Depth=1
	jal	p_flush_all
	nop
	bnez	$2, $BB42_96
	nop
# %bb.94:
	j	$BB42_95
	nop
$BB42_95:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_96:                               #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(p_eq_seen)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_eq_seen)($2)
	lui	$2, %hi(p_expect)
	sw	$1, %lo(p_expect)($2)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_97:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 4
	beq	$1, $2, $BB42_105
	nop
# %bb.98:                               #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_99
	nop
$BB42_99:                               #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 5
	beq	$1, $2, $BB42_105
	nop
# %bb.100:                              #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_101
	nop
$BB42_101:                              #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 6
	beq	$1, $2, $BB42_105
	nop
# %bb.102:                              #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_103
	nop
$BB42_103:                              #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 7
	bne	$1, $2, $BB42_118
	nop
# %bb.104:                              #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_105
	nop
$BB42_105:                              #   in Loop: Header=BB42_1 Depth=1
	lui	$1, %hi(p_expect)
	lw	$1, %lo(p_expect)($1)
	nop
	beqz	$1, $BB42_114
	nop
# %bb.106:                              #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_107
	nop
$BB42_107:                              #   in Loop: Header=BB42_1 Depth=1
	lw	$1, 32($fp)
	addiu	$2, $zero, 5
	bne	$1, $2, $BB42_113
	nop
# %bb.108:                              #   in Loop: Header=BB42_1 Depth=1
	j	$BB42_109
	nop
$BB42_109:                              #   in Loop: Header=BB42_1 Depth=1
	addiu	$4, $zero, 8
	addiu	$5, $zero, 3
	addiu	$6, $zero, 0
	jal	p_push_operator
	nop
	bnez	$2, $BB42_112
	nop
# %bb.110:
	j	$BB42_111
	nop
$BB42_111:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_112:                              #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(p_expect)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_expect)($2)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_113:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_114:                              #   in Loop: Header=BB42_1 Depth=1
	lw	$4, 32($fp)
	nop
	sw	$4, 16($fp)                     # 4-byte Folded Spill
	jal	prec_of
	nop
	lw	$4, 16($fp)                     # 4-byte Folded Reload
	move	$5, $2
	addiu	$6, $zero, 1
	jal	p_push_operator
	nop
	bnez	$2, $BB42_117
	nop
# %bb.115:
	j	$BB42_116
	nop
$BB42_116:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_117:                              #   in Loop: Header=BB42_1 Depth=1
	lui	$2, %hi(p_expect)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_expect)($2)
	lui	$2, %hi(p_pos)
	lw	$1, %lo(p_pos)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(p_pos)($2)
	j	$BB42_1
	nop
$BB42_118:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_119:
	jal	p_flush_all
	nop
	bnez	$2, $BB42_122
	nop
# %bb.120:
	j	$BB42_121
	nop
$BB42_121:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_122:
	lui	$1, %hi(p_expect)
	lw	$1, %lo(p_expect)($1)
	nop
	bnez	$1, $BB42_128
	nop
# %bb.123:
	j	$BB42_124
	nop
$BB42_124:
	lui	$1, %hi(p_func_wait)
	lw	$1, %lo(p_func_wait)($1)
	nop
	bnez	$1, $BB42_128
	nop
# %bb.125:
	j	$BB42_126
	nop
$BB42_126:
	lui	$1, %hi(p_paren)
	lw	$1, %lo(p_paren)($1)
	nop
	beqz	$1, $BB42_129
	nop
# %bb.127:
	j	$BB42_128
	nop
$BB42_128:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_129:
	lui	$1, %hi(p_eq_seen)
	lw	$1, %lo(p_eq_seen)($1)
	nop
	beqz	$1, $BB42_140
	nop
# %bb.130:
	j	$BB42_131
	nop
$BB42_131:
	lui	$1, %hi(p_saw_x)
	lw	$1, %lo(p_saw_x)($1)
	nop
	beqz	$1, $BB42_135
	nop
# %bb.132:
	j	$BB42_133
	nop
$BB42_133:
	lui	$1, %hi(p_saw_i)
	lw	$1, %lo(p_saw_i)($1)
	nop
	beqz	$1, $BB42_136
	nop
# %bb.134:
	j	$BB42_135
	nop
$BB42_135:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_136:
	addiu	$4, $zero, 5
	addiu	$5, $zero, 0
	jal	p_emit
	nop
	bnez	$2, $BB42_139
	nop
# %bb.137:
	j	$BB42_138
	nop
$BB42_138:
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_139:
	lui	$2, %hi(parsed_is_eq)
	addiu	$1, $zero, 1
	sw	$1, %lo(parsed_is_eq)($2)
	j	$BB42_144
	nop
$BB42_140:
	lui	$1, %hi(p_saw_x)
	lw	$1, %lo(p_saw_x)($1)
	nop
	beqz	$1, $BB42_143
	nop
# %bb.141:
	j	$BB42_142
	nop
$BB42_142:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB42_145
	nop
$BB42_143:
	lui	$1, %hi(parsed_is_eq)
	sw	$zero, %lo(parsed_is_eq)($1)
	j	$BB42_144
	nop
$BB42_144:
	addiu	$1, $zero, 1
	sw	$1, 36($fp)
	j	$BB42_145
	nop
$BB42_145:
	lw	$2, 36($fp)
	move	$sp, $fp
	lw	$fp, 40($sp)                    # 4-byte Folded Reload
	lw	$ra, 44($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 48
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	parse_tokens
$func_end42:
	.size	parse_tokens, ($func_end42)-parse_tokens
                                        # -- End function
	.p2align	2                               # -- Begin function enter_init_state
	.type	enter_init_state,@function
	.set	nomicromips
	.set	nomips16
	.ent	enter_init_state
enter_init_state:                       # @enter_init_state
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(calc_state)
	addiu	$4, $zero, 1
	sw	$4, %lo(calc_state)($1)
	jal	set_status
	nop
	jal	num_reset
	nop
	lui	$1, %hi(lex_bad)
	sw	$zero, %lo(lex_bad)($1)
	lui	$1, %hi(init_neg)
	sw	$zero, %lo(init_neg)($1)
	lui	$1, %hi(g_err)
	sw	$zero, %lo(g_err)($1)
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	enter_init_state
$func_end43:
	.size	enter_init_state, ($func_end43)-enter_init_state
                                        # -- End function
	.p2align	2                               # -- Begin function imag_display_ok
	.type	imag_display_ok,@function
	.set	nomicromips
	.set	nomips16
	.ent	imag_display_ok
imag_display_ok:                        # @imag_display_ok
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 0($fp)
	lw	$2, 0($fp)
	lui	$1, 65407
	ori	$1, $1, 65535
	slt	$1, $1, $2
	bnez	$1, $BB44_3
	nop
# %bb.1:
	j	$BB44_2
	nop
$BB44_2:
	sw	$zero, 4($fp)
	j	$BB44_7
	nop
$BB44_3:
	lw	$1, 0($fp)
	lui	$2, 128
	slt	$1, $1, $2
	bnez	$1, $BB44_6
	nop
# %bb.4:
	j	$BB44_5
	nop
$BB44_5:
	sw	$zero, 4($fp)
	j	$BB44_7
	nop
$BB44_6:
	addiu	$1, $zero, 1
	sw	$1, 4($fp)
	j	$BB44_7
	nop
$BB44_7:
	lw	$2, 4($fp)
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	imag_display_ok
$func_end44:
	.size	imag_display_ok, ($func_end44)-imag_display_ok
                                        # -- End function
	.p2align	2                               # -- Begin function is_operand_start
	.type	is_operand_start,@function
	.set	nomicromips
	.set	nomips16
	.ent	is_operand_start
is_operand_start:                       # @is_operand_start
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 20($fp)
	lw	$4, 20($fp)
	nop
	jal	is_value_type
	nop
	addiu	$1, $zero, 1
	sw	$1, 16($fp)                     # 4-byte Folded Spill
	bnez	$2, $BB45_5
	nop
# %bb.1:
	j	$BB45_2
	nop
$BB45_2:
	lw	$1, 20($fp)
	addiu	$3, $zero, 1
	addiu	$2, $zero, 18
	sw	$3, 16($fp)                     # 4-byte Folded Spill
	beq	$1, $2, $BB45_5
	nop
# %bb.3:
	j	$BB45_4
	nop
$BB45_4:
	lw	$4, 20($fp)
	nop
	jal	is_func_type
	nop
	sltu	$1, $zero, $2
	sw	$1, 16($fp)                     # 4-byte Folded Spill
	j	$BB45_5
	nop
$BB45_5:
	lw	$1, 16($fp)                     # 4-byte Folded Reload
	nop
	andi	$2, $1, 1
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	is_operand_start
$func_end45:
	.size	is_operand_start, ($func_end45)-is_operand_start
                                        # -- End function
	.p2align	2                               # -- Begin function p_push_operator
	.type	p_push_operator,@function
	.set	nomicromips
	.set	nomips16
	.ent	p_push_operator
p_push_operator:                        # @p_push_operator
	.frame	$fp,48,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -48
	sw	$ra, 44($sp)                    # 4-byte Folded Spill
	sw	$fp, 40($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 32($fp)
	sw	$5, 28($fp)
	sw	$6, 24($fp)
	j	$BB46_1
	nop
$BB46_1:                                # =>This Inner Loop Header: Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	blez	$1, $BB46_18
	nop
# %bb.2:                                #   in Loop: Header=BB46_1 Depth=1
	j	$BB46_3
	nop
$BB46_3:                                #   in Loop: Header=BB46_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(op_stack)
	addiu	$2, $2, %lo(op_stack)
	addu	$1, $1, $2
	lw	$1, -4($1)
	nop
	sw	$1, 20($fp)
	lw	$4, 20($fp)
	nop
	jal	is_real_op_type
	nop
	bnez	$2, $BB46_6
	nop
# %bb.4:
	j	$BB46_5
	nop
$BB46_5:
	j	$BB46_18
	nop
$BB46_6:                                #   in Loop: Header=BB46_1 Depth=1
	lw	$4, 20($fp)
	nop
	jal	prec_of
	nop
	sw	$2, 16($fp)
	lw	$2, 16($fp)
	lw	$1, 28($fp)
	nop
	slt	$1, $1, $2
	bnez	$1, $BB46_12
	nop
# %bb.7:                                #   in Loop: Header=BB46_1 Depth=1
	j	$BB46_8
	nop
$BB46_8:                                #   in Loop: Header=BB46_1 Depth=1
	lw	$1, 16($fp)
	lw	$2, 28($fp)
	nop
	bne	$1, $2, $BB46_16
	nop
# %bb.9:                                #   in Loop: Header=BB46_1 Depth=1
	j	$BB46_10
	nop
$BB46_10:                               #   in Loop: Header=BB46_1 Depth=1
	lw	$1, 24($fp)
	nop
	beqz	$1, $BB46_16
	nop
# %bb.11:                               #   in Loop: Header=BB46_1 Depth=1
	j	$BB46_12
	nop
$BB46_12:                               #   in Loop: Header=BB46_1 Depth=1
	jal	p_pop_emit
	nop
	bnez	$2, $BB46_15
	nop
# %bb.13:
	j	$BB46_14
	nop
$BB46_14:
	sw	$zero, 36($fp)
	j	$BB46_22
	nop
$BB46_15:                               #   in Loop: Header=BB46_1 Depth=1
	j	$BB46_17
	nop
$BB46_16:
	j	$BB46_18
	nop
$BB46_17:                               #   in Loop: Header=BB46_1 Depth=1
	j	$BB46_1
	nop
$BB46_18:
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	slti	$1, $1, 128
	bnez	$1, $BB46_21
	nop
# %bb.19:
	j	$BB46_20
	nop
$BB46_20:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 36($fp)
	j	$BB46_22
	nop
$BB46_21:
	lw	$1, 32($fp)
	lui	$2, %hi(op_sp)
	lw	$4, %lo(op_sp)($2)
	lui	$3, %hi(op_stack)
	addiu	$3, $3, %lo(op_stack)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$1, %lo(op_sp)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(op_sp)($2)
	addiu	$1, $zero, 1
	sw	$1, 36($fp)
	j	$BB46_22
	nop
$BB46_22:
	lw	$2, 36($fp)
	move	$sp, $fp
	lw	$fp, 40($sp)                    # 4-byte Folded Reload
	lw	$ra, 44($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 48
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	p_push_operator
$func_end46:
	.size	p_push_operator, ($func_end46)-p_push_operator
                                        # -- End function
	.p2align	2                               # -- Begin function is_value_type
	.type	is_value_type,@function
	.set	nomicromips
	.set	nomips16
	.ent	is_value_type
is_value_type:                          # @is_value_type
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 4($fp)
	lw	$1, 4($fp)
	addiu	$2, $zero, 1
	sw	$2, 0($fp)                      # 4-byte Folded Spill
	beqz	$1, $BB47_7
	nop
# %bb.1:
	j	$BB47_2
	nop
$BB47_2:
	lw	$1, 4($fp)
	addiu	$2, $zero, 1
	move	$3, $2
	sw	$3, 0($fp)                      # 4-byte Folded Spill
	beq	$1, $2, $BB47_7
	nop
# %bb.3:
	j	$BB47_4
	nop
$BB47_4:
	lw	$1, 4($fp)
	addiu	$3, $zero, 1
	addiu	$2, $zero, 2
	sw	$3, 0($fp)                      # 4-byte Folded Spill
	beq	$1, $2, $BB47_7
	nop
# %bb.5:
	j	$BB47_6
	nop
$BB47_6:
	lw	$1, 4($fp)
	addiu	$2, $zero, 3
	xor	$1, $1, $2
	sltiu	$1, $1, 1
	sw	$1, 0($fp)                      # 4-byte Folded Spill
	j	$BB47_7
	nop
$BB47_7:
	lw	$1, 0($fp)                      # 4-byte Folded Reload
	nop
	andi	$2, $1, 1
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	is_value_type
$func_end47:
	.size	is_value_type, ($func_end47)-is_value_type
                                        # -- End function
	.p2align	2                               # -- Begin function p_emit
	.type	p_emit,@function
	.set	nomicromips
	.set	nomips16
	.ent	p_emit
p_emit:                                 # @p_emit
	.frame	$fp,24,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -24
	sw	$ra, 20($sp)                    # 4-byte Folded Spill
	sw	$fp, 16($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 8($fp)
	sw	$5, 4($fp)
	lui	$1, %hi(rpn_count)
	lw	$1, %lo(rpn_count)($1)
	nop
	slti	$1, $1, 256
	bnez	$1, $BB48_3
	nop
# %bb.1:
	j	$BB48_2
	nop
$BB48_2:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 12($fp)
	j	$BB48_4
	nop
$BB48_3:
	lw	$1, 8($fp)
	lui	$2, %hi(rpn_count)
	lw	$4, %lo(rpn_count)($2)
	lui	$3, %hi(rpn_type)
	addiu	$3, $3, %lo(rpn_type)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$1, 4($fp)
	lw	$4, %lo(rpn_count)($2)
	lui	$3, %hi(rpn_val)
	addiu	$3, $3, %lo(rpn_val)
	sll	$4, $4, 2
	addu	$3, $3, $4
	sw	$1, 0($3)
	lw	$1, %lo(rpn_count)($2)
	nop
	addiu	$1, $1, 1
	sw	$1, %lo(rpn_count)($2)
	addiu	$1, $zero, 1
	sw	$1, 12($fp)
	j	$BB48_4
	nop
$BB48_4:
	lw	$2, 12($fp)
	move	$sp, $fp
	lw	$fp, 16($sp)                    # 4-byte Folded Reload
	lw	$ra, 20($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 24
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	p_emit
$func_end48:
	.size	p_emit, ($func_end48)-p_emit
                                        # -- End function
	.p2align	2                               # -- Begin function is_real_op_type
	.type	is_real_op_type,@function
	.set	nomicromips
	.set	nomips16
	.ent	is_real_op_type
is_real_op_type:                        # @is_real_op_type
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 4($fp)
	lw	$1, 4($fp)
	addiu	$3, $zero, 1
	addiu	$2, $zero, 4
	sw	$3, 0($fp)                      # 4-byte Folded Spill
	beq	$1, $2, $BB49_9
	nop
# %bb.1:
	j	$BB49_2
	nop
$BB49_2:
	lw	$1, 4($fp)
	addiu	$3, $zero, 1
	addiu	$2, $zero, 5
	sw	$3, 0($fp)                      # 4-byte Folded Spill
	beq	$1, $2, $BB49_9
	nop
# %bb.3:
	j	$BB49_4
	nop
$BB49_4:
	lw	$1, 4($fp)
	addiu	$3, $zero, 1
	addiu	$2, $zero, 6
	sw	$3, 0($fp)                      # 4-byte Folded Spill
	beq	$1, $2, $BB49_9
	nop
# %bb.5:
	j	$BB49_6
	nop
$BB49_6:
	lw	$1, 4($fp)
	addiu	$3, $zero, 1
	addiu	$2, $zero, 7
	sw	$3, 0($fp)                      # 4-byte Folded Spill
	beq	$1, $2, $BB49_9
	nop
# %bb.7:
	j	$BB49_8
	nop
$BB49_8:
	lw	$1, 4($fp)
	addiu	$2, $zero, 8
	xor	$1, $1, $2
	sltiu	$1, $1, 1
	sw	$1, 0($fp)                      # 4-byte Folded Spill
	j	$BB49_9
	nop
$BB49_9:
	lw	$1, 0($fp)                      # 4-byte Folded Reload
	nop
	andi	$2, $1, 1
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	is_real_op_type
$func_end49:
	.size	is_real_op_type, ($func_end49)-is_real_op_type
                                        # -- End function
	.p2align	2                               # -- Begin function p_pop_emit
	.type	p_pop_emit,@function
	.set	nomicromips
	.set	nomips16
	.ent	p_pop_emit
p_pop_emit:                             # @p_pop_emit
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	bgtz	$1, $BB50_3
	nop
# %bb.1:
	j	$BB50_2
	nop
$BB50_2:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 20($fp)
	j	$BB50_4
	nop
$BB50_3:
	lui	$1, %hi(op_sp)
	lw	$2, %lo(op_sp)($1)
	nop
	addiu	$2, $2, -1
	sw	$2, %lo(op_sp)($1)
	lw	$2, %lo(op_sp)($1)
	lui	$1, %hi(op_stack)
	addiu	$1, $1, %lo(op_stack)
	sll	$2, $2, 2
	addu	$1, $1, $2
	lw	$4, 0($1)
	addiu	$5, $zero, 0
	jal	p_emit
	nop
	sw	$2, 20($fp)
	j	$BB50_4
	nop
$BB50_4:
	lw	$2, 20($fp)
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	p_pop_emit
$func_end50:
	.size	p_pop_emit, ($func_end50)-p_pop_emit
                                        # -- End function
	.p2align	2                               # -- Begin function p_flush_all
	.type	p_flush_all,@function
	.set	nomicromips
	.set	nomips16
	.ent	p_flush_all
p_flush_all:                            # @p_flush_all
	.frame	$fp,32,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -32
	sw	$ra, 28($sp)                    # 4-byte Folded Spill
	sw	$fp, 24($sp)                    # 4-byte Folded Spill
	move	$fp, $sp
	j	$BB51_1
	nop
$BB51_1:                                # =>This Inner Loop Header: Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	blez	$1, $BB51_10
	nop
# %bb.2:                                #   in Loop: Header=BB51_1 Depth=1
	j	$BB51_3
	nop
$BB51_3:                                #   in Loop: Header=BB51_1 Depth=1
	lui	$1, %hi(op_sp)
	lw	$1, %lo(op_sp)($1)
	nop
	sll	$1, $1, 2
	lui	$2, %hi(op_stack)
	addiu	$2, $2, %lo(op_stack)
	addu	$1, $1, $2
	lw	$4, -4($1)
	nop
	jal	is_real_op_type
	nop
	bnez	$2, $BB51_6
	nop
# %bb.4:
	j	$BB51_5
	nop
$BB51_5:
	lui	$2, %hi(p_error)
	addiu	$1, $zero, 1
	sw	$1, %lo(p_error)($2)
	sw	$zero, 20($fp)
	j	$BB51_11
	nop
$BB51_6:                                #   in Loop: Header=BB51_1 Depth=1
	jal	p_pop_emit
	nop
	bnez	$2, $BB51_9
	nop
# %bb.7:
	j	$BB51_8
	nop
$BB51_8:
	sw	$zero, 20($fp)
	j	$BB51_11
	nop
$BB51_9:                                #   in Loop: Header=BB51_1 Depth=1
	j	$BB51_1
	nop
$BB51_10:
	addiu	$1, $zero, 1
	sw	$1, 20($fp)
	j	$BB51_11
	nop
$BB51_11:
	lw	$2, 20($fp)
	move	$sp, $fp
	lw	$fp, 24($sp)                    # 4-byte Folded Reload
	lw	$ra, 28($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 32
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	p_flush_all
$func_end51:
	.size	p_flush_all, ($func_end51)-p_flush_all
                                        # -- End function
	.p2align	2                               # -- Begin function prec_of
	.type	prec_of,@function
	.set	nomicromips
	.set	nomips16
	.ent	prec_of
prec_of:                                # @prec_of
	.frame	$fp,16,$ra
	.mask 	0xc0000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	.set	noat
# %bb.0:
	addiu	$sp, $sp, -16
	sw	$ra, 12($sp)                    # 4-byte Folded Spill
	sw	$fp, 8($sp)                     # 4-byte Folded Spill
	move	$fp, $sp
	sw	$4, 0($fp)
	lw	$1, 0($fp)
	addiu	$2, $zero, 4
	beq	$1, $2, $BB52_4
	nop
# %bb.1:
	j	$BB52_2
	nop
$BB52_2:
	lw	$1, 0($fp)
	addiu	$2, $zero, 5
	bne	$1, $2, $BB52_5
	nop
# %bb.3:
	j	$BB52_4
	nop
$BB52_4:
	addiu	$1, $zero, 1
	sw	$1, 4($fp)
	j	$BB52_14
	nop
$BB52_5:
	lw	$1, 0($fp)
	addiu	$2, $zero, 6
	beq	$1, $2, $BB52_9
	nop
# %bb.6:
	j	$BB52_7
	nop
$BB52_7:
	lw	$1, 0($fp)
	addiu	$2, $zero, 7
	bne	$1, $2, $BB52_10
	nop
# %bb.8:
	j	$BB52_9
	nop
$BB52_9:
	addiu	$1, $zero, 2
	sw	$1, 4($fp)
	j	$BB52_14
	nop
$BB52_10:
	lw	$1, 0($fp)
	addiu	$2, $zero, 8
	bne	$1, $2, $BB52_13
	nop
# %bb.11:
	j	$BB52_12
	nop
$BB52_12:
	addiu	$1, $zero, 3
	sw	$1, 4($fp)
	j	$BB52_14
	nop
$BB52_13:
	sw	$zero, 4($fp)
	j	$BB52_14
	nop
$BB52_14:
	lw	$2, 4($fp)
	move	$sp, $fp
	lw	$fp, 8($sp)                     # 4-byte Folded Reload
	lw	$ra, 12($sp)                    # 4-byte Folded Reload
	addiu	$sp, $sp, 16
	jr	$ra
	nop
	.set	at
	.set	macro
	.set	reorder
	.end	prec_of
$func_end52:
	.size	prec_of, ($func_end52)-prec_of
                                        # -- End function
	.type	atan_q20,@object                # @atan_q20
	.local	atan_q20
	.comm	atan_q20,84,4
	.type	recip,@object                   # @recip
	.local	recip
	.comm	recip,48,4
	.type	calc_state,@object              # @calc_state
	.local	calc_state
	.comm	calc_state,4,4
	.type	parsed_is_eq,@object            # @parsed_is_eq
	.local	parsed_is_eq
	.comm	parsed_is_eq,4,4
	.type	g_err,@object                   # @g_err
	.local	g_err
	.comm	g_err,4,4
	.type	tok_count,@object               # @tok_count
	.local	tok_count
	.comm	tok_count,4,4
	.type	rpn_count,@object               # @rpn_count
	.local	rpn_count
	.comm	rpn_count,4,4
	.type	lex_bad,@object                 # @lex_bad
	.local	lex_bad
	.comm	lex_bad,4,4
	.type	init_neg,@object                # @init_neg
	.local	init_neg
	.comm	init_neg,4,4
	.type	num_active,@object              # @num_active
	.local	num_active
	.comm	num_active,4,4
	.type	num_seen_dot,@object            # @num_seen_dot
	.local	num_seen_dot
	.comm	num_seen_dot,4,4
	.type	num_has_digit,@object           # @num_has_digit
	.local	num_has_digit
	.comm	num_has_digit,4,4
	.type	num_digit_count,@object         # @num_digit_count
	.local	num_digit_count
	.comm	num_digit_count,4,4
	.type	num_frac_count,@object          # @num_frac_count
	.local	num_frac_count
	.comm	num_frac_count,4,4
	.type	num_mantissa,@object            # @num_mantissa
	.local	num_mantissa
	.comm	num_mantissa,4,4
	.type	out_re,@object                  # @out_re
	.local	out_re
	.comm	out_re,4,4
	.type	out_im,@object                  # @out_im
	.local	out_im
	.comm	out_im,4,4
	.type	out_status,@object              # @out_status
	.local	out_status
	.comm	out_status,4,4
	.type	eval_x,@object                  # @eval_x
	.local	eval_x
	.comm	eval_x,4,4
	.type	vsp,@object                     # @vsp
	.local	vsp
	.comm	vsp,4,4
	.type	rpn_type,@object                # @rpn_type
	.local	rpn_type
	.comm	rpn_type,1024,4
	.type	rpn_val,@object                 # @rpn_val
	.local	rpn_val
	.comm	rpn_val,1024,4
	.type	vst_re,@object                  # @vst_re
	.local	vst_re
	.comm	vst_re,256,4
	.type	vst_im,@object                  # @vst_im
	.local	vst_im
	.comm	vst_im,256,4
	.type	tok_type,@object                # @tok_type
	.local	tok_type
	.comm	tok_type,512,4
	.type	tok_val,@object                 # @tok_val
	.local	tok_val
	.comm	tok_val,512,4
	.type	p_pos,@object                   # @p_pos
	.local	p_pos
	.comm	p_pos,4,4
	.type	op_sp,@object                   # @op_sp
	.local	op_sp
	.comm	op_sp,4,4
	.type	p_expect,@object                # @p_expect
	.local	p_expect
	.comm	p_expect,4,4
	.type	p_func_wait,@object             # @p_func_wait
	.local	p_func_wait
	.comm	p_func_wait,4,4
	.type	p_eq_seen,@object               # @p_eq_seen
	.local	p_eq_seen
	.comm	p_eq_seen,4,4
	.type	p_saw_x,@object                 # @p_saw_x
	.local	p_saw_x
	.comm	p_saw_x,4,4
	.type	p_saw_i,@object                 # @p_saw_i
	.local	p_saw_i
	.comm	p_saw_i,4,4
	.type	p_paren,@object                 # @p_paren
	.local	p_paren
	.comm	p_paren,4,4
	.type	p_error,@object                 # @p_error
	.local	p_error
	.comm	p_error,4,4
	.type	op_stack,@object                # @op_stack
	.local	op_stack
	.comm	op_stack,512,4
	.ident	"clang version 17.0.6"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym init_math_tables
	.addrsig_sym reset_all
	.addrsig_sym hw_key_available
	.addrsig_sym calc_handle_key
	.addrsig_sym hw_key_read
	.addrsig_sym clear_input
	.addrsig_sym put_result
	.addrsig_sym hw_key_flush
	.addrsig_sym num_reset
	.addrsig_sym process_init_key
	.addrsig_sym process_input_key
	.addrsig_sym map_key
	.addrsig_sym handle_digit
	.addrsig_sym enter_error
	.addrsig_sym handle_dot
	.addrsig_sym finalize_number
	.addrsig_sym fix_neg
	.addrsig_sym solve_equation
	.addrsig_sym set_status
	.addrsig_sym fix_div
	.addrsig_sym abs_u32
	.addrsig_sym udiv32
	.addrsig_sym eval_rpn
	.addrsig_sym fix_add
	.addrsig_sym fix_sub
	.addrsig_sym fix_mul
	.addrsig_sym is_func_type
	.addrsig_sym fix_sin
	.addrsig_sym fix_cos
	.addrsig_sym fix_tan
	.addrsig_sym fix_exp
	.addrsig_sym fix_ln
	.addrsig_sym fix_sqrt
	.addrsig_sym fix_asin
	.addrsig_sym fix_acos
	.addrsig_sym fix_atan
	.addrsig_sym mul_u32
	.addrsig_sym fix_sincos
	.addrsig_sym cordic_atan
	.addrsig_sym append_token
	.addrsig_sym parse_and_run
	.addrsig_sym parse_tokens
	.addrsig_sym enter_init_state
	.addrsig_sym imag_display_ok
	.addrsig_sym is_operand_start
	.addrsig_sym p_push_operator
	.addrsig_sym is_value_type
	.addrsig_sym p_emit
	.addrsig_sym is_real_op_type
	.addrsig_sym p_pop_emit
	.addrsig_sym p_flush_all
	.addrsig_sym prec_of
	.addrsig_sym atan_q20
	.addrsig_sym recip
	.addrsig_sym calc_state
	.addrsig_sym parsed_is_eq
	.addrsig_sym g_err
	.addrsig_sym tok_count
	.addrsig_sym rpn_count
	.addrsig_sym lex_bad
	.addrsig_sym init_neg
	.addrsig_sym num_active
	.addrsig_sym num_seen_dot
	.addrsig_sym num_has_digit
	.addrsig_sym num_digit_count
	.addrsig_sym num_frac_count
	.addrsig_sym num_mantissa
	.addrsig_sym out_re
	.addrsig_sym out_im
	.addrsig_sym out_status
	.addrsig_sym eval_x
	.addrsig_sym vsp
	.addrsig_sym rpn_type
	.addrsig_sym rpn_val
	.addrsig_sym vst_re
	.addrsig_sym vst_im
	.addrsig_sym tok_type
	.addrsig_sym tok_val
	.addrsig_sym p_pos
	.addrsig_sym op_sp
	.addrsig_sym p_expect
	.addrsig_sym p_func_wait
	.addrsig_sym p_eq_seen
	.addrsig_sym p_saw_x
	.addrsig_sym p_saw_i
	.addrsig_sym p_paren
	.addrsig_sym p_error
	.addrsig_sym op_stack
	.text
