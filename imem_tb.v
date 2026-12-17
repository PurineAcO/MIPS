`timescale 1ns / 1ps

module imemts();

	reg rst,clk;
	wire [31:0] pcnext;
	wire [31:0] pc;
	wire [31:0] instr;
	
	assign pcnext = pc + 4;
	PC pcts(.clk(clk),.rst_n(rst),.pcnext(pcnext),.pc(pc));
	imem imemts(.addr_i(pc),.instr(instr));
	
	initial begin
		rst = 1;
		#5 rst = 0;
		#5 rst = 1;
		#100 $finish;
	end
	
	initial clk = 0;
	
	always #5 clk = ~clk;
	
	
endmodule