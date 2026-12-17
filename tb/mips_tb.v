`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: mips_tb
// Description: Testbench for demo 2 (bubble sort, 10 numbers), DUT = mips_top
//
// C:  int a[10] = {17,5,23,1,30,12,8,27,3,19};
//     for (i=0;i<9;i++) for (j=0;j<9;j++)
//         if (a[j+1] < a[j]) swap(a[j], a[j+1]);
//
// The 10 numbers are stored in dmem[0..9] and after sorting copied into
// $s0..$s7,$t8,$t9 (r16..r25); mips_top shows their low 5 bits on num0..num9.
//////////////////////////////////////////////////////////////////////////////////

module mips_tb();

    reg  clk, rst_n;
    integer errors = 0;
    integer checks = 0;
    integer i;

    wire [4:0] num0, num1, num2, num3, num4, num5, num6, num7, num8, num9;

    mips_top mips_top(.clk(clk), .rst_n(rst_n),
                      .num0(num0), .num1(num1), .num2(num2), .num3(num3), .num4(num4),
                      .num5(num5), .num6(num6), .num7(num7), .num8(num8), .num9(num9));

    initial clk = 1'b1;
    always #5 clk = ~clk;

    initial begin
        rst_n = 1'b0;
        #5 rst_n = 1'b1;

        // 20 init + sort loop (about 800 instrs) + 10 loads + self loop
        for (i = 0; i < 1500; i = i + 1) begin
            @(posedge clk);
            #1;
        end

        chknum("num0", num0, 5'd1);
        chknum("num1", num1, 5'd3);
        chknum("num2", num2, 5'd5);
        chknum("num3", num3, 5'd8);
        chknum("num4", num4, 5'd12);
        chknum("num5", num5, 5'd17);
        chknum("num6", num6, 5'd19);
        chknum("num7", num7, 5'd23);
        chknum("num8", num8, 5'd27);
        chknum("num9", num9, 5'd30);

        chkreg("r16", mips_top.r16, 32'd1);
        chkreg("r17", mips_top.r17, 32'd3);
        chkreg("r18", mips_top.r18, 32'd5);
        chkreg("r19", mips_top.r19, 32'd8);
        chkreg("r20", mips_top.r20, 32'd12);
        chkreg("r21", mips_top.r21, 32'd17);
        chkreg("r22", mips_top.r22, 32'd19);
        chkreg("r23", mips_top.r23, 32'd23);
        chkreg("r24", mips_top.r24, 32'd27);
        chkreg("r25", mips_top.r25, 32'd30);

        chkmem("mem[0]",  mips_top.uut.dm.RAM[0], 32'd1);
        chkmem("mem[1]",  mips_top.uut.dm.RAM[1], 32'd3);
        chkmem("mem[2]",  mips_top.uut.dm.RAM[2], 32'd5);
        chkmem("mem[3]",  mips_top.uut.dm.RAM[3], 32'd8);
        chkmem("mem[4]",  mips_top.uut.dm.RAM[4], 32'd12);
        chkmem("mem[5]",  mips_top.uut.dm.RAM[5], 32'd17);
        chkmem("mem[6]",  mips_top.uut.dm.RAM[6], 32'd19);
        chkmem("mem[7]",  mips_top.uut.dm.RAM[7], 32'd23);
        chkmem("mem[8]",  mips_top.uut.dm.RAM[8], 32'd27);
        chkmem("mem[9]",  mips_top.uut.dm.RAM[9], 32'd30);

        $display("---- %0d checks, %0d error(s) ----", checks, errors);
        if (errors == 0) $display("TEST PASSED : all checks OK");
        else             $display("TEST FAILED : %0d error(s)", errors);
        $finish;
    end

    task chknum (input [8*4-1:0] nm, input [4:0] got, input [4:0] exp);
        begin
            checks = checks + 1;
            if (got !== exp) begin
                errors = errors + 1;
                $display("  [FAIL] %s = %0d, expected %0d", nm, got, exp);
            end else begin
                $display("  [ OK ] %s = %0d", nm, got);
            end
        end
    endtask

    task chkreg (input [8*4-1:0] nm, input [31:0] got, input [31:0] exp);
        begin
            checks = checks + 1;
            if (got !== exp) begin
                errors = errors + 1;
                $display("  [FAIL] %s = %h, expected %h", nm, got, exp);
            end else begin
                $display("  [ OK ] %s = %d", nm, got);
            end
        end
    endtask

    task chkmem (input [8*8-1:0] nm, input [31:0] got, input [31:0] exp);
        begin
            checks = checks + 1;
            if (got !== exp) begin
                errors = errors + 1;
                $display("  [FAIL] %s = %h, expected %h", nm, got, exp);
            end else begin
                $display("  [ OK ] %s = %d", nm, got);
            end
        end
    endtask

endmodule
