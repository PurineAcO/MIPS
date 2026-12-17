`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/10 19:12:20
// Design Name: 
// Module Name: imem
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Instruction Memory
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module imem(
    input [31:0] addr_i,
    output reg [31:0] instr
    );
    
    // this imem can store at most 64, every MIPS is 32 lengthed 
    reg [31:0] rom [0:63];
    
    // Read MIPS memory files
    initial 
    	$readmemh("C:/Users/32231/Desktop/Verilog/MIPS_Stage01/project_1/memfile.bat",rom);
    
    always @(addr_i) 
    	instr = rom[addr_i[31:2]]; // use 2 to get last two out
    
endmodule
