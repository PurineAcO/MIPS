`timescale 1ns / 1ps
`include "otcontroller_para.v"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: lab5_tb
// Description: Testbench for lab 5 (J instruction)
//
// Program: lab4 program + "j 0" (infinite loop)
// Expected: s1=4 s2=5 s3=8 t1=9 ; PC returns to 0 after the 6th instruction
//////////////////////////////////////////////////////////////////////////////////

module lab5_tb();

    reg  clk, rst_n;
    integer errors = 0;
    integer checks = 0;
    integer i = 0;

    wire [1023:0] regs;

    mips dut(.clk(clk), .rst_n(rst_n),
             .reg0(regs[31:0]),
             .reg1(regs[63:32]),
             .reg2(regs[95:64]),
             .reg3(regs[127:96]),
             .reg4(regs[159:128]),
             .reg5(regs[191:160]),
             .reg6(regs[223:192]),
             .reg7(regs[255:224]),
             .reg8(regs[287:256]),
             .reg9(regs[319:288]),
             .reg10(regs[351:320]),
             .reg11(regs[383:352]),
             .reg12(regs[415:384]),
             .reg13(regs[447:416]),
             .reg14(regs[479:448]),
             .reg15(regs[511:480]),
             .reg16(regs[543:512]),
             .reg17(regs[575:544]),
             .reg18(regs[607:576]),
             .reg19(regs[639:608]),
             .reg20(regs[671:640]),
             .reg21(regs[703:672]),
             .reg22(regs[735:704]),
             .reg23(regs[767:736]),
             .reg24(regs[799:768]),
             .reg25(regs[831:800]),
             .reg26(regs[863:832]),
             .reg27(regs[895:864]),
             .reg28(regs[927:896]),
             .reg29(regs[959:928]),
             .reg30(regs[991:960]),
             .reg31(regs[1023:992]));

    initial clk = 1'b1;
    always #5 clk = ~clk;

    initial begin
        rst_n = 1'b0;
        #5 rst_n = 1'b1;
        #75;

        chk(17, 32'd4, "s1");
        chk(18, 32'd5, "s2");
        chk(19, 32'd8, "s3");
        chk(9,  32'd9, "t1");

        $display("---- %0d checks, %0d error(s) ----", checks, errors);
        if (errors == 0) $display("TEST PASSED : all checks OK");
        else             $display("TEST FAILED : %0d error(s)", errors);
        $finish;
    end

    task chk (input integer idx, input [31:0] exp, input [8*4-1:0] nm);
        begin
            checks = checks + 1;
            if (regs[idx*32 +: 32] !== exp) begin
                errors = errors + 1;
                $display("  [FAIL] %s (r%0d) = %h, expected %0d", nm, idx, regs[idx*32 +: 32], exp);
            end else begin
                $display("  [ OK ] %s (r%0d) = %0d", nm, idx, regs[idx*32 +: 32]);
            end
        end
    endtask

    // check that PC wraps back to 0 after the j instruction
    always @(posedge clk) if (rst_n) begin
        $display("t=%0d PC=%h Instr=%h op=%h funct=%h | rs=%h rt=%h | A=%h B=%h | ALU=%h zero=%b | WD=%h A3=%0d | RegWr=%b MemWr=%b AluOp=%h ctrl=%b | NextPC=%h",
                  $time, dut.pc, dut.instr, dut.instr[31:26], dut.instr[5:0],
                  dut.rs_val, dut.rt_val, dut.srca, dut.srcb,
                  dut.aluresult, dut.zero, dut.wd_data, dut.regwra,
                  dut.regwrite, dut.memwrite, dut.aluop, dut.otcons, dut.pcnext);
        if (i == 6) begin
            checks = checks + 1;
            if (dut.pc !== 32'd0) begin
                errors = errors + 1;
                $display("  [FAIL] j did not jump: PC=%h, expected 00000000", dut.pc);
            end else begin
                $display("  [ OK ] j jumped back to PC=0");
            end
        end
        i = i + 1;
    end

endmodule
