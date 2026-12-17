`timescale 1ns / 1ps

// Simulation TestBench for PC.v which is Programme Counter

module pctest();
	reg rst,clk;
	wire [31:0] pcnext;
	wire [31:0] pc;
	
	assign pcnext = pc + 4;
	PC pcts(.rst_n(rst),.clk(clk),.pc(pc),.pcnext(pcnext));
	
	initial begin
		rst = 1;
		#5 rst = 0;
		#5 rst = 1;
		#1000 $finish;
	end
	
	initial clk = 0;
	always #5 clk = ~clk;


endmodule