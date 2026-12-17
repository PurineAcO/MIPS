`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// HEAD VERILOVG FILE

// provide some important AKAs for the PROGRAMME
//////////////////////////////////////////////////////////////////////////////////


`define J 6'h2
`define JAL 6'h3

`define BEQ 6'h4
`define BNE 6'h5
`define ADDI 6'h8
`define ADDIU 6'h9
`define SLTI 6'ha
`define SLTIU 6'hb
`define ANDI 6'hc
`define ORI 6'hd
`define XORI 6'he
`define LUI 6'hf
`define LW 6'h23
`define SW 6'h2b

`define R_TYPE 6'h0
`define SLL 6'h0
`define SRL 6'h2
`define SRA 6'h3
`define SLLV 6'h4
`define SRLV 6'h6
`define SRAV 6'h7

`define JR 6'h8     // not use ALU,so alu_op = 4'x
`define JALR 6'h9   // not use ALU,so alu_op = 4'bx

`define ADD 6'h20
`define ADDU 6'h21
`define SUB 6'h22
`define SUBU 6'h23
`define AND 6'h24
`define OR 6'h25
`define XOR 6'h26
`define NOR 6'h27
`define SLT 6'h2a
`define SLTU 6'h2b

`define alu_shl 4'h0
`define alu_shr 4'h1
`define alu_sar 4'h2
`define alu_add 4'h3
`define alu_sub 4'h4
`define alu_and 4'h5
`define alu_or 4'h6
`define alu_xor 4'h7
`define alu_nor 4'h8
`define alu_slt 4'h9
`define alu_sltu 4'ha

/////////////////////////////////////////////////////////////////////////////////
// ALU testbench
/////////////////////////////////////////////////////////////////////////////////

module alu_tb();

    reg  [31:0] a, b;
    reg  [3:0]  op;
    wire [31:0] y;
    wire        zero;

    integer errors = 0;

    alu dut (.srca_i(a), .srcb_i(b), .aluop_i(op), .zero(zero), .aluresult(y));

    task chk (input [3:0] o, input [31:0] x, input [31:0] z, input [31:0] exp);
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
        chk(`alu_add,  32'hFFFF_FFFF, 32'd1, 32'd0);        // ªÿ»∆µΩ 0£¨zero=1
        chk(`alu_sub,  32'd100, 32'd100, 32'd0);            // zero=1
        chk(`alu_sub,  32'd5,   32'd9,   32'hFFFF_FFFC);

        chk(`alu_and,  32'hFF00_FF00, 32'h0F0F_0F0F, 32'h0F00_0F00);
        chk(`alu_or,   32'hFF00_0000, 32'h0000_00FF, 32'hFF00_00FF);
        chk(`alu_xor,  32'hAAAA_AAAA, 32'hFFFF_FFFF, 32'h5555_5555);
        chk(`alu_nor,  32'hFFFF_FFFF, 32'd0,         32'd0); // zero=1

        chk(`alu_shl,  32'h0000_0001, 32'd31, 32'h8000_0000);
        chk(`alu_shl,  32'h0000_0001, 32'd33, 32'h0000_0002); // 33 °˙ ÷ª”√ 1
        chk(`alu_shr,  32'h8000_0000, 32'd4,  32'h0800_0000); // ¬ﬂº≠”““∆≤π 0
        chk(`alu_sar,  32'h8000_0000, 32'd4,  32'hF800_0000); // À„ ı”““∆≤π∑˚∫≈

        chk(`alu_slt,  32'hFFFF_FFFF, 32'd1,  32'd1);        // -1 < 1
        chk(`alu_slt,  32'd1,         32'hFFFF_FFFF, 32'd0);
        chk(`alu_sltu, 32'hFFFF_FFFF, 32'd1,  32'd0);        // 4294967295 > 1
        chk(`alu_sltu, 32'd1,         32'hFFFF_FFFF, 32'd1);

        chk(4'hF, 32'd1, 32'd1, 32'd0);

        if (errors == 0) $display("TEST PASSED : all checks OK");
        else             $display("TEST FAILED : %0d error(s)", errors);
        $finish;
    end

endmodule