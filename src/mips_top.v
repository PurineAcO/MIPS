`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: mips_top
// Description: Top level wrapper for demo 2 (bubble sort, 10 numbers <= 31)
//
//   num0..num9 : low 5 bits of $s0..$s7, $t8, $t9 (r16..r25)
//   The 10 numbers are <= 31, so 10 x 5 = 50 output pins are enough.
//////////////////////////////////////////////////////////////////////////////////

module mips_top(
    input clk,
    input rst_n,
    output [4:0] num0,
    output [4:0] num1,
    output [4:0] num2,
    output [4:0] num3,
    output [4:0] num4,
    output [4:0] num5,
    output [4:0] num6,
    output [4:0] num7,
    output [4:0] num8,
    output [4:0] num9
    );

    wire [31:0] r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;

    mips uut(.clk(clk), .rst_n(rst_n),
                 .reg0(r0),
                 .reg1(r1),
                 .reg2(r2),
                 .reg3(r3),
                 .reg4(r4),
                 .reg5(r5),
                 .reg6(r6),
                 .reg7(r7),
                 .reg8(r8),
                 .reg9(r9),
                 .reg10(r10),
                 .reg11(r11),
                 .reg12(r12),
                 .reg13(r13),
                 .reg14(r14),
                 .reg15(r15),
                 .reg16(r16),
                 .reg17(r17),
                 .reg18(r18),
                 .reg19(r19),
                 .reg20(r20),
                 .reg21(r21),
                 .reg22(r22),
                 .reg23(r23),
                 .reg24(r24),
                 .reg25(r25),
                 .reg26(r26),
                 .reg27(r27),
                 .reg28(r28),
                 .reg29(r29),
                 .reg30(r30),
                 .reg31(r31),
                 .pc_out(),
                 .reg_addr(),
                 .reg_we());

    assign num0 = r16[4:0];
    assign num1 = r17[4:0];
    assign num2 = r18[4:0];
    assign num3 = r19[4:0];
    assign num4 = r20[4:0];
    assign num5 = r21[4:0];
    assign num6 = r22[4:0];
    assign num7 = r23[4:0];
    assign num8 = r24[4:0];
    assign num9 = r25[4:0];

endmodule
