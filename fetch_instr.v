`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/11 15:42:05
// Design Name: 
// Module Name: fetch_instr
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Fetch instruction from the IM
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module fetch_instr_datapath(
    input  clk,
    input  rst_n,
    input [31:0] pcnext,
    output [31:0] instr,
    output [31:0] pc
    );

    PC   p1(.clk(clk), .rst_n(rst_n), .pcnext(pcnext), .pc(pc));
    imem m1(.addr_i(pc), .instr(instr));

//    assign pcnext = pc_i + 4;
//    assign pc = pc_i;

endmodule
