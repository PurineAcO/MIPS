`timescale 1ns / 1ps
`include "mips_para.v"

module controller_tb();

    reg  [5:0] op, funct;
    wire rw_m, mw_m, rw_c, mw_c;
    wire [3:0] alu_a, alu_c;
    integer errors = 0;
    integer vectors = 0;

    maindec    m1(.op(op), .funct(funct), .regwrite(rw_m), .memwrite(mw_m));
    aluop      a1(.op(op), .funct(funct), .aluop(alu_a));
    controller c1(.op(op), .funct(funct), .regwrite(rw_c), .memwrite(mw_c), .aluop(alu_c));

    task chk (input [5:0] o, input [5:0] f,
              input er, input em, input [3:0] ea, input [8*9-1:0] nm);
        begin
            op = o; funct = f;
            #1;
            vectors = vectors + 1;
            if (rw_m !== er || mw_m !== em || alu_a !== ea) begin
                errors = errors + 1;
                $display("[FAIL] %s op=%h funct=%h -> rw=%b(%b) mw=%b(%b) alu=%h(%h)",
                          nm, o, f, rw_m, er, mw_m, em, alu_a, ea);
            end
            if (rw_c !== rw_m || mw_c !== mw_m || alu_c !== alu_a) begin
                errors = errors + 1;
                $display("[FAIL] %s controller != maindec+aludec", nm);
            end
        end
    endtask

    initial begin
        chk(`R_TYPE, `ADD,  1'b1, 1'b0, `alu_add,  "add");
        chk(`R_TYPE, `ADDU, 1'b1, 1'b0, `alu_add,  "addu");
        chk(`R_TYPE, `SUB,  1'b1, 1'b0, `alu_sub,  "sub");
        chk(`R_TYPE, `SUBU, 1'b1, 1'b0, `alu_sub,  "subu");
        chk(`R_TYPE, `AND,  1'b1, 1'b0, `alu_and,  "and");
        chk(`R_TYPE, `OR,   1'b1, 1'b0, `alu_or,   "or");
        chk(`R_TYPE, `XOR,  1'b1, 1'b0, `alu_xor,  "xor");
        chk(`R_TYPE, `NOR,  1'b1, 1'b0, `alu_nor,  "nor");
        chk(`R_TYPE, `SLT,  1'b1, 1'b0, `alu_slt,  "slt");
        chk(`R_TYPE, `SLTU, 1'b1, 1'b0, `alu_sltu, "sltu");
        chk(`R_TYPE, `SLL,  1'b1, 1'b0, `alu_shl,  "sll");
        chk(`R_TYPE, `SLLV, 1'b1, 1'b0, `alu_shl,  "sllv");
        chk(`R_TYPE, `SRL,  1'b1, 1'b0, `alu_shr,  "srl");
        chk(`R_TYPE, `SRLV, 1'b1, 1'b0, `alu_shr,  "srlv");
        chk(`R_TYPE, `SRA,  1'b1, 1'b0, `alu_sar,  "sra");
        chk(`R_TYPE, `SRAV, 1'b1, 1'b0, `alu_sar,  "srav");
        chk(`R_TYPE, `JR,   1'b0, 1'b0, `alu_add,  "jr");
        chk(`R_TYPE, `JALR, 1'b1, 1'b0, `alu_add,  "jalr");
        chk(`R_TYPE, 6'h3f, 1'b1, 1'b0, `alu_add,  "r_undef");

        chk(`LW,    6'h00, 1'b1, 1'b0, `alu_add,  "lw");
        chk(`SW,    6'h00, 1'b0, 1'b1, `alu_add,  "sw");
        chk(`ADDI,  6'h00, 1'b1, 1'b0, `alu_add,  "addi");
        chk(`ADDIU, 6'h00, 1'b1, 1'b0, `alu_add,  "addiu");
        chk(`SLTI,  6'h00, 1'b1, 1'b0, `alu_slt,  "slti");
        chk(`SLTIU, 6'h00, 1'b1, 1'b0, `alu_sltu, "sltiu");
        chk(`ANDI,  6'h00, 1'b1, 1'b0, `alu_and,  "andi");
        chk(`ORI,   6'h00, 1'b1, 1'b0, `alu_or,   "ori");
        chk(`XORI,  6'h00, 1'b1, 1'b0, `alu_xor,  "xori");
        chk(`LUI,   6'h00, 1'b1, 1'b0, `alu_shl,  "lui");
        chk(`BEQ,   6'h00, 1'b0, 1'b0, `alu_sub,  "beq");
        chk(`BNE,   6'h00, 1'b0, 1'b0, `alu_sub,  "bne");
        chk(`J,     6'h00, 1'b0, 1'b0, `alu_add,  "j");
        chk(`JAL,   6'h00, 1'b1, 1'b0, `alu_add,  "jal");
        chk(6'h3f,  6'h00, 1'b0, 1'b0, `alu_add,  "op_undef");

        $display("---- %0d vectors, %0d error(s) ----", vectors, errors);
        if (errors == 0) $display("TEST PASSED : all checks OK");
        else             $display("TEST FAILED : %0d error(s)", errors);
        $finish;
    end

endmodule