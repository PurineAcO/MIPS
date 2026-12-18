`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: power
// Description: a^b in signed Q16.16 fixed point
//              a > 0 : a^b = e^(b * ln(a))
//              a <= 0 returns 0
//////////////////////////////////////////////////////////////////////////////////

module power(
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] y
    );

    wire [31:0] ln_a;
    wire [31:0] arg;
    wire [31:0] exp_y;

    logarithm   u_ln (.a(a), .y(ln_a));
    multiply    u_mul(.a(b), .b(ln_a), .y(arg));
    exponential u_exp(.a(arg), .y(exp_y));

    assign y = (a[31] || (a == 32'd0)) ? 32'd0 : exp_y;

endmodule
