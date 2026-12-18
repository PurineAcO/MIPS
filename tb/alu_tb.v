`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: alu_tb
// Description: Unit test of the base ALU (6-bit aluop) and one extended op
//////////////////////////////////////////////////////////////////////////////////

`include "mips_para.v"

module alu_tb();

    reg  [31:0] a, b;
    reg  [5:0]  op;
    wire [31:0] y;
    wire        zero;

    integer errors = 0;

    alu dut (.srca_i(a), .srcb_i(b), .aluop_i(op), .zero(zero), .aluresult(y));

    task chk (input [5:0] o, input [31:0] x, input [31:0] z, input [31:0] exp);
        begin
            op = o; a = x; b = z;
            #1;
            if (y !== exp || zero !== (exp == 32'd0)) begin
                errors = errors + 1;
                $display("[FAIL] op=%h a=%h b=%h -> y=%h (exp %h), zero=%b (exp %b)",
                          o, x, z, y, exp, zero, (exp == 32'd0));
            end
        end
    endtask

    initial begin
        chk(`alu_add,  32'd100, 32'd23, 32'd123);
        chk(`alu_add,  32'hFFFF_FFFF, 32'd1, 32'd0);        // wrap to 0, zero=1
        chk(`alu_sub,  32'd100, 32'd100, 32'd0);            // zero=1
        chk(`alu_sub,  32'd5,   32'd9,   32'hFFFF_FFFC);

        chk(`alu_and,  32'hFF00_FF00, 32'h0F0F_0F0F, 32'h0F00_0F00);
        chk(`alu_or,   32'hFF00_0000, 32'h0000_00FF, 32'hFF00_00FF);
        chk(`alu_xor,  32'hAAAA_AAAA, 32'hFFFF_FFFF, 32'h5555_5555);
        chk(`alu_nor,  32'hFFFF_FFFF, 32'd0,         32'd0); // zero=1

        chk(`alu_shl,  32'h0000_0001, 32'd31, 32'h8000_0000);
        chk(`alu_shl,  32'h0000_0001, 32'd33, 32'h0000_0002); // 33 -> shamt 1
        chk(`alu_shr,  32'h8000_0000, 32'd4,  32'h0800_0000); // logical shift
        chk(`alu_sar,  32'h8000_0000, 32'd4,  32'hF800_0000); // arithmetic shift

        chk(`alu_slt,  32'hFFFF_FFFF, 32'd1,  32'd1);        // -1 < 1
        chk(`alu_slt,  32'd1,         32'hFFFF_FFFF, 32'd0);
        chk(`alu_sltu, 32'hFFFF_FFFF, 32'd1,  32'd0);        // 4294967295 > 1
        chk(`alu_sltu, 32'd1,         32'hFFFF_FFFF, 32'd1);

        // extended operation through otalu: 2.0 * 3.0 = 6.0 in Q16.16
        chk(`alu_mul,  32'h0002_0000, 32'h0003_0000, 32'h0006_0000);

        chk(6'h3F, 32'd1, 32'd1, 32'd0);

        if (errors == 0) $display("TEST PASSED : all checks OK");
        else             $display("TEST FAILED : %0d error(s)", errors);
        $finish;
    end

endmodule
