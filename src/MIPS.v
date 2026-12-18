`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/11 19:43:27
// Design Name: 
// Module Name: MIPS
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Top Programme of MIPS CPU
// 
// Dependencies: 
// 
// Revision:
// Revision 1.0
// Additional Comments: 34 R/I/J instructions, lab 6/7/8 complete
// 
//////////////////////////////////////////////////////////////////////////////////

`include "otcontroller_para.v"

module mips#(parameter otc = 12)(
    input clk,
    input rst_n,
    output [31:0] reg0,
    output [31:0] reg1,
    output [31:0] reg2,
    output [31:0] reg3,
    output [31:0] reg4,
    output [31:0] reg5,
    output [31:0] reg6,
    output [31:0] reg7,
    output [31:0] reg8,
    output [31:0] reg9,
    output [31:0] reg10,
    output [31:0] reg11,
    output [31:0] reg12,
    output [31:0] reg13,
    output [31:0] reg14,
    output [31:0] reg15,
    output [31:0] reg16,
    output [31:0] reg17,
    output [31:0] reg18,
    output [31:0] reg19,
    output [31:0] reg20,
    output [31:0] reg21,
    output [31:0] reg22,
    output [31:0] reg23,
    output [31:0] reg24,
    output [31:0] reg25,
    output [31:0] reg26,
    output [31:0] reg27,
    output [31:0] reg28,
    output [31:0] reg29,
    output [31:0] reg30,
    output [31:0] reg31,
    output [31:0] pc_out,
    output [4:0]  reg_addr,
    output        reg_we
    );

    wire [1023:0] regs_all;

    wire [31:0] pcnext, pc, instr, signimm, immext, aluresult;
    wire [31:0] rs_val, rt_val, srcb, wd_data, readdata;
    wire [31:0] pcplus4, pcjump, pcbranch, srca;
    wire [4:0]  regwra_mux, regwra;
    wire [5:0]  aluop;
    wire [1:0]  selB, memtoreg, pcsrc, brtype;
    wire        brcond, br_taken;
    wire regwrite, memwrite, zero;
    wire [otc-1:0] otcons;

    fetch_instr_datapath fid(.clk(clk), .rst_n(rst_n), .pcnext(pcnext),
                             .pc(pc), .instr(instr));

    controller #(otc) con(.op(instr[31:26]), .funct(instr[5:0]),
                          .regwrite(regwrite), .memwrite(memwrite),
                          .aluop(aluop), .controls(otcons));

    mux2 #(5) m1(.a(instr[20:16]), .b(instr[15:11]),
                 .s(otcons[`RegDst]), .y(regwra_mux));
    assign regwra = otcons[`Link] ? 5'd31 : regwra_mux;

    // regfile rf: regs_all[i*32 +: 32] = $i
    regfile rf(.clk(clk), .we(regwrite),
               .a1(instr[25:21]), .a2(instr[20:16]), .a3(regwra),
               .wd(wd_data), .r1(rs_val), .r2(rt_val), .rf_out(regs_all));

    // export the 32 registers as 32 separate 32-bit outputs
    assign {reg31, reg30, reg29, reg28, reg27, reg26, reg25, reg24, 
    		reg23, reg22, reg21, reg20, reg19, reg18, reg17, reg16, 
    		reg15, reg14, reg13, reg12, reg11, reg10, reg9, reg8, 
    		reg7, reg6, reg5, reg4, reg3, reg2, reg1, reg0} = regs_all;

    assign pc_out = pc;

    // write-back information of the current instruction
    assign reg_addr = regwra;
    assign reg_we   = regwrite;

    signextend ex(.imm(instr[15:0]), .signimm(signimm));
    assign immext = otcons[`ExtZero] ? {16'b0, instr[15:0]} : signimm;

    assign srca = otcons[`AluSrcA] ? rt_val : rs_val;
    assign selB = otcons[`AluSrcB +: 2];
    assign srcb = (selB == 2'b00) ? rt_val :
                  (selB == 2'b01) ? immext :
                  (selB == 2'b10) ? {27'b0, instr[10:6]} :
                                    rs_val;

    alu al(.srca_i(srca), .srcb_i(srcb), .aluop_i(aluop),
           .zero(zero), .aluresult(aluresult));

    dmem dm(.clk(clk), .we(memwrite), .addr(aluresult),
            .writedata(rt_val), .readdata(readdata));

    assign memtoreg = otcons[`MemtoReg +: 2];
    assign wd_data  = (memtoreg == 2'b00) ? aluresult :
                      (memtoreg == 2'b01) ? readdata :
                      (memtoreg == 2'b10) ? {instr[15:0], 16'b0} :
                                            pcplus4;
    assign pcsrc    = otcons[`PCSrc +: 2];
    assign brtype   = otcons[`BrType +: 2];
    assign pcplus4  = pc + 32'd4;
    assign pcjump   = {pcplus4[31:28], instr[25:0], 2'b00};
    assign pcbranch = pcplus4 + (signimm << 2);
    assign brcond = (brtype == 2'b00) ? zero :
                    (brtype == 2'b01) ? ~zero :
                    (brtype == 2'b10) ? (zero | aluresult[31]) :
                                        (~zero & ~aluresult[31]);
    assign br_taken = (pcsrc == 2'b10) && brcond;
    assign pcnext = (pcsrc == 2'b11) ? rs_val :
                    (pcsrc == 2'b01) ? pcjump :
                    (pcsrc == 2'b10) ? (br_taken ? pcbranch : pcplus4) :
                                       pcplus4;

endmodule
