`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: otalu
// Description: Extended ALU for the scientific calculator experiments
//              op selects one of mul/div/pow/sin/cos/exp/ln/sqrt
//              a, b are signed Q16.16 operands (unary ops ignore b)
//////////////////////////////////////////////////////////////////////////////////

`include "mips_para.v"

module otalu(
    input  [5:0]  op,
    input  [31:0] a,
    input  [31:0] b,
    output reg  [31:0] y
    );

    wire [31:0] mul_y, div_y, pow_y, sin_y, cos_y, exp_y, ln_y, sqrt_y;

    multiply    u_mul (.a(a), .b(b), .y(mul_y));
    divide      u_div (.a(a), .b(b), .y(div_y));
    power       u_pow (.a(a), .b(b), .y(pow_y));
    sine        u_sin (.a(a), .y(sin_y));
    cosine      u_cos (.a(a), .y(cos_y));
    exponential u_exp (.a(a), .y(exp_y));
    logarithm   u_ln  (.a(a), .y(ln_y));
    squareroot  u_sqrt(.a(a), .y(sqrt_y));

    always @(*) begin
        case (op)
            `alu_mul  : y = mul_y;
            `alu_div  : y = div_y;
            `alu_pow  : y = pow_y;
            `alu_sin  : y = sin_y;
            `alu_cos  : y = cos_y;
            `alu_exp  : y = exp_y;
            `alu_ln   : y = ln_y;
            `alu_sqrt : y = sqrt_y;
            default   : y = 32'd0;
        endcase
    end

endmodule
