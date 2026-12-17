`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/10 20:02:31
// Design Name: 
// Module Name: ALU
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Arithmetic Logic Unit
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


// First,we will define a lot of DEFINE
`include "mips_para.v"

module alu(
    input [31:0] srca_i,
    input [31:0] srcb_i,
    input [3:0] aluop_i,
    output reg zero,
    output reg [31:0] aluresult
    );
    
    always @(srca_i,srcb_i,aluop_i) begin        // maybe always @(*) is right......
    	case (aluop_i) 
    	`alu_shl : aluresult = srca_i << srcb_i[4:0];
    	`alu_shr : aluresult = srca_i >> srcb_i[4:0];
    	`alu_sar : aluresult = ($signed(srca_i)) >>> srcb_i[4:0];
    	`alu_add : aluresult = srca_i + srcb_i;
    	`alu_sub : aluresult = srca_i - srcb_i;
    	`alu_and : aluresult = srca_i & srcb_i;
    	`alu_or  : aluresult = srca_i | srcb_i;
    	`alu_xor : aluresult = srca_i ^ srcb_i;
    	`alu_nor : aluresult = ~(srca_i | srcb_i);
    	`alu_slt : aluresult = (($signed(srca_i)) < ($signed(srcb_i))) ? 32'b1 : 32'b0;
    	`alu_sltu : aluresult = srca_i < srcb_i ? 32'b1 : 32'b0;
    	default : aluresult = 32'b0;
    	endcase
    	
    	zero = (aluresult == 0) ? 1 : 0 ;
    end
    
endmodule
