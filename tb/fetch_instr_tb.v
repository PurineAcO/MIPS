`timescale 1ns / 1ps

module fetch_instr_test();

    reg  clk, rst_n;
    wire [31:0] instr;
    integer errors = 0;
    integer checks = 0;
    integer i;

    reg [31:0] exp_instr [0:2];

    fetch_instr_datapath fd(.clk(clk), .rst_n(rst_n), .instr(instr));

    initial clk = 1'b1;
    always #5 clk = ~clk;

    initial begin
        exp_instr[0] = 32'h2011_0004;
        exp_instr[1] = 32'h2232_0001;
        exp_instr[2] = 32'h2253_FFFF;

        rst_n = 1'b0;
        #1;
        $display("t=%0d  rst_n=0  PC=%h  Instr=%h", $time, fd.pc, instr);
        checks = checks + 1;
        if (fd.pc !== 32'd0 || instr !== exp_instr[0]) begin
            errors = errors + 1;
            $display("  [FAIL] after reset: PC=%h Instr=%h", fd.pc, instr);
        end

        #4 rst_n = 1'b1;

        for (i = 1; i < 3; i = i + 1) begin
            @(negedge clk);
            #1;
            $display("t=%0d  PC=%h  Instr=%h  PCNext=%h", $time, fd.pc, instr, fd.pcnext);
            checks = checks + 1;
            if (fd.pc !== i * 4 || instr !== exp_instr[i]) begin
                errors = errors + 1;
                $display("  [FAIL] cycle %0d: PC=%h Instr=%h (want PC=%h Instr=%h)",
                          i, fd.pc, instr, i * 4, exp_instr[i]);
            end
        end

        if (errors == 0) $display("TEST PASSED : %0d checks", checks);
        else             $display("TEST FAILED : %0d error(s)", errors);
        $finish;
    end

endmodule