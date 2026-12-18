`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: otalu_tb
// Description: Unit test of the extended ALU (Q16.16 fixed point)
//////////////////////////////////////////////////////////////////////////////////

`include "mips_para.v"

module otalu_tb();

    reg  [5:0]  op;
    reg  [31:0] a;
    reg  [31:0] b;
    wire [31:0] y;
    integer errors;

    otalu dut(.op(op), .a(a), .b(b), .y(y));

    task check;
        input [5:0]  t_op;
        input [31:0] t_a;
        input [31:0] t_b;
        input [31:0] expected;
        begin
            op = t_op;
            a  = t_a;
            b  = t_b;
            #5;
            if (y !== expected) begin
                errors = errors + 1;
                $display("FAIL op=%0d a=%h b=%h got=%h expected=%h",
                         t_op, t_a, t_b, y, expected);
            end else begin
                $display("PASS op=%0d a=%h b=%h y=%h", t_op, t_a, t_b, y);
            end
        end
    endtask

    initial begin
        errors = 0;

        // multiply
        check(`alu_mul, 32'h00020000, 32'h00030000, 32'h00060000); // 2*3=6
        check(`alu_mul, 32'hfffd8000, 32'h00018000, 32'hfffc4000); // -2.5*1.5=-3.75

        // divide
        check(`alu_div, 32'h000a0000, 32'h00040000, 32'h00028000); // 10/4=2.5
        check(`alu_div, 32'hfff60000, 32'h00040000, 32'hfffd8000); // -10/4=-2.5
        check(`alu_div, 32'h00010000, 32'h00030000, 32'h00005555); // 1/3
        check(`alu_div, 32'h00010000, 32'h00000000, 32'h00000000); // /0 = 0

        // power
        check(`alu_pow, 32'h00020000, 32'h000a0000, 32'h04000000); // 2^10=1024
        check(`alu_pow, 32'h00090000, 32'h00008000, 32'h00030000); // 9^0.5=3
        check(`alu_pow, 32'h00020000, 32'h00030000, 32'h00080000); // 2^3=8

        // sine / cosine
        check(`alu_sin, 32'h00010000, 32'h00000000, 32'h0000d76b); // sin(1)
        check(`alu_sin, 32'hffff0000, 32'h00000000, 32'hffff2895); // sin(-1)
        check(`alu_sin, 32'h00000000, 32'h00000000, 32'h00000000); // sin(0)
        check(`alu_cos, 32'h00010000, 32'h00000000, 32'h00008a51); // cos(1)
        check(`alu_cos, 32'h00000000, 32'h00000000, 32'h00010000); // cos(0)
        check(`alu_cos, 32'h00020000, 32'h00000000, 32'hffff9578); // cos(2)

        // exponential
        check(`alu_exp, 32'h00010000, 32'h00000000, 32'h0002b7e2); // e^1
        check(`alu_exp, 32'h00000000, 32'h00000000, 32'h00010000); // e^0
        check(`alu_exp, 32'hffff0000, 32'h00000000, 32'h00005e2d); // e^-1
        check(`alu_exp, 32'hfffe0000, 32'h00000000, 32'h000022a5); // e^-2

        // logarithm
        check(`alu_ln, 32'h00020000, 32'h00000000, 32'h0000b172); // ln(2)
        check(`alu_ln, 32'h00010000, 32'h00000000, 32'h00000000); // ln(1)
        check(`alu_ln, 32'h000a0000, 32'h00000000, 32'h00024d76); // ln(10)

        // square root
        check(`alu_sqrt, 32'h00020000, 32'h00000000, 32'h00016a09); // sqrt(2)
        check(`alu_sqrt, 32'h00040000, 32'h00000000, 32'h00020000); // sqrt(4)
        check(`alu_sqrt, 32'h00000000, 32'h00000000, 32'h00000000); // sqrt(0)

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("%0d TEST(S) FAILED", errors);

        $finish;
    end

endmodule
