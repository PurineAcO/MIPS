`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/10 21:52:00
// Design Name: 
// Module Name: dmem
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Data Memory 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments: CAUTION against REGFILE
// 
//////////////////////////////////////////////////////////////////////////////////


module dmem(
    input clk,
    input we,
    input [31:0] addr,
    input [31:0] writedata,
    output [31:0] readdata
    );
    
    // 64*32 bytes memory
    reg [31:0] RAM [63:0];
    
    // READ
    assign readdata = RAM[addr[31:2]]; // last 2 is out,for address is 4N
    
    //WRITE
    always @(posedge clk) begin
    	if(we) begin
    		RAM[addr[31:2]] <= writedata; // maybe [31:2],not [7:2] on the book?\
    	end
    end
    
endmodule
