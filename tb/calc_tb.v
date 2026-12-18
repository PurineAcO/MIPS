`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: calc_tb
// Description: System test of scientific calculator step 1
//              Runs the fixed program in memfile.bat and checks all results.
//              Values are signed Q16.16; the final display register $v0 is
//              the decimal-scaled integer (value * 10000).
//////////////////////////////////////////////////////////////////////////////////

module calc_tb();

    reg clk;
    reg rst_n;
    wire [31:0] result;
    integer errors;
    integer i;

    mips_top dut(.clk(clk), .rst_n(rst_n), .result(result));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task check_reg;
        input [4:0]  idx;
        input [31:0] got;
        input [31:0] expected;
        begin
            if (got !== expected) begin
                errors = errors + 1;
                $display("FAIL $r%0d got=%h expected=%h", idx, got, expected);
            end else begin
                $display("PASS $r%0d = %h", idx, got);
            end
        end
    endtask

    initial begin
        errors = 0;
        rst_n  = 1'b0;
        #20;
        rst_n  = 1'b1;

        // the program has 24 instructions, wait 80 clocks
        repeat (80) @(posedge clk);
        #1;

        check_reg(5'd16, dut.r16, 32'h0000d76b); // sin(1)
        check_reg(5'd17, dut.r17, 32'h00008a51); // cos(1)
        check_reg(5'd18, dut.r18, 32'h0000b545); // sin^2
        check_reg(5'd19, dut.r19, 32'h00004abb); // cos^2
        check_reg(5'd20, dut.r20, 32'h00010000); // sin^2+cos^2
        check_reg(5'd21, dut.r21, 32'h0002b7e2); // e^1
        check_reg(5'd22, dut.r22, 32'h00010000); // ln(e^1)
        check_reg(5'd23, dut.r23, 32'h00040000); // 2^2
        check_reg(5'd15, dut.r15, 32'h00020000); // sqrt(2^2)
        check_reg(5'd24, dut.r24, 32'h00028000); // 10/4
        check_reg(5'd25, dut.r25, 32'h00060000); // 2*3
        check_reg(5'd14, dut.r14, 32'h001e0000); // 30.0 in Q16.16
        check_reg(5'd2,  dut.r2,  32'h000493e0); // 30.0000 scaled by 10000
        check_reg(5'd0,  result,  32'h000493e0); // top level output

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("%0d TEST(S) FAILED", errors);

        $finish;
    end

endmodule
