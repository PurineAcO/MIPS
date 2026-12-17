`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: regfile_tb
// Project Name: MIPS_Stage01
// Description:
//   regfile.v（MIPS 寄存器堆）的自检测 testbench。
//
//   DUT 行为要点（测试用例据此设计）：
//     1. 32 x 32bit 存储阵列；
//     2. 写口 a3/wd 在 clk 上升沿同步写入，受 we 使能；
//     3. 读口 a1/a2 为组合（异步）读，assign 直连，无时钟；
//     4. 0 号寄存器读侧被强制为 0（rf[0] 即使被写脏也读不出非零值）；
//     5. 无复位端，上电初值为 X，必须先写后读。
//
//   覆盖用例：
//     CASE 1  31 个寄存器逐个写入 + 双端口回读
//     CASE 2  $0 恒零（含"内部被写脏但读为 0"的检查）
//     CASE 3  we = 0 时不写入
//     CASE 4  双端口同时读不同寄存器（读口独立性）
//     CASE 5  时序：写同步（沿前读旧值、沿后读新值）、读组合
//     CASE 6  模拟 add / sub 指令的写回结果
//     CASE 7  边界值 0xFFFFFFFF / 0x80000000 / 0x0 / 0x1
//     CASE 8  200 次随机读写，与参考模型自动比对
//
// Dependencies: regfile.v
//////////////////////////////////////////////////////////////////////////////////

module regfile_tb();

    // ---------------------------------------------------------------- 接口信号
    reg         clk;
    reg         we;
    reg  [4:0]  a1, a2, a3;
    reg  [31:0] wd;
    wire [31:0] r1, r2;

    // ---------------------------------------------------------------- 参考模型
    reg  [31:0] model [0:31];   // 每个寄存器"应该"保存的值
    integer     errors;
    integer     checks;
    integer     i;
    integer     seed;
    reg  [4:0]  idx;

    // ---------------------------------------------------------------- 被测模块
    regfile dut (
        .clk (clk),
        .we  (we),
        .a1  (a1),
        .a2  (a2),
        .a3  (a3),
        .wd  (wd),
        .r1  (r1),
        .r2  (r2)
    );

    // 10ns 周期（100MHz）
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // ================================================================ 辅助函数与任务

    // 参考模型的读出值：与 RTL 一致，0 号寄存器恒为 0
    function [31:0] exp_rd (input [4:0] sel);
        begin
            exp_rd = (sel == 5'd0) ? 32'h0000_0000 : model[sel];
        end
    endfunction

    // 比较一个读端口
    task check_port (input integer port, input [4:0] sel, input [31:0] got);
        reg [31:0] exp_val;
        begin
            exp_val = exp_rd(sel);
            checks  = checks + 1;
            if (got !== exp_val) begin
                errors = errors + 1;
                $display("  [FAIL] t=%0t  port%0d  r%0d  got=0x%08h  exp=0x%08h",
                          $time, port, sel, got, exp_val);
            end
        end
    endtask

    // 同时比较两个读端口
    task check_both;
        begin
            check_port(1, a1, r1);
            check_port(2, a2, r2);
        end
    endtask

    // 写一个寄存器：在下降沿发起，在随后的上升沿提交，然后更新参考模型
    task write_reg (input [4:0] sel, input [31:0] data);
        begin
            @(negedge clk);
            we = 1'b1;
            a3 = sel;
            wd = data;
            @(posedge clk);       // 写操作在这个上升沿生效
            #1;
            model[sel] = data;
            @(negedge clk);
            we = 1'b0;
        end
    endtask

    // 指定两个读地址后回读并比对
    task read_back (input [4:0] sel1, input [4:0] sel2);
        begin
            @(negedge clk);
            a1 = sel1;
            a2 = sel2;
            #1;
            check_both;
        end
    endtask

    // ================================================================ 测试主流程
    initial begin
        // ---------------- 初始化
        we = 1'b0;
        a1 = 5'd0; a2 = 5'd0; a3 = 5'd0;
        wd = 32'h0000_0000;
        errors = 0;
        checks = 0;
        seed   = 32'h1234_5678;
        for (i = 0; i < 32; i = i + 1) model[i] = 32'hxxxx_xxxx;
        #20;

        // ============================================================ CASE 1
        $display("\n===== CASE 1: 31 个寄存器逐个写入后双端口回读 =====");
        // 每个寄存器写入互不相同、且非零的值
        for (i = 1; i < 32; i = i + 1)
            write_reg(i[4:0], 32'hA000_0000 + i * 32'h0001_0101);

        for (i = 1; i < 32; i = i + 1) begin
            idx = i[4:0];
            // 端口 1 读本寄存器，端口 2 读下一个（i=31 时加 1 溢出回 0，正好测 $0）
            read_back(idx, idx + 5'd1);
        end

        // ============================================================ CASE 2
        $display("\n===== CASE 2: 0 号寄存器读恒为 0 =====");
        write_reg(5'd0, 32'hFFFF_FFFF);        // 物理上写 rf[0]
        read_back(5'd0, 5'd0);                 // 读出来必须还是 0
        if (dut.rf[0] === 32'hFFFF_FFFF)
            $display("  [INFO] rf[0] 内部已被写成 0xFFFF_FFFF，但读端口强制返回 0（符合设计）");
        else
            $display("  [INFO] rf[0] 当前内部值 = 0x%08h", dut.rf[0]);

        // ============================================================ CASE 3
        $display("\n===== CASE 3: we = 0 时不写入 =====");
        write_reg(5'd8, 32'h3333_3333);        // $t0 = 0x33333333
        @(negedge clk);
        we = 1'b0;                             // 关掉写使能
        a3 = 5'd8;
        wd = 32'h4444_4444;                    // 这个值不应该写进去
        @(posedge clk);
        #1;
        read_back(5'd8, 5'd8);                 // 仍应为 0x33333333

        // ============================================================ CASE 4
        $display("\n===== CASE 4: 双端口同时读不同寄存器 =====");
        write_reg(5'd17, 32'h1111_1111);       // $s1
        write_reg(5'd18, 32'h2222_2222);       // $s2
        read_back(5'd17, 5'd18);               // 正常顺序
        read_back(5'd18, 5'd17);               // 交换顺序，验证两端口独立

        // ============================================================ CASE 5
        $display("\n===== CASE 5: 写同步 / 读组合 时序 =====");
        write_reg(5'd13, 32'h0BAD_F00D);       // $t5
        @(negedge clk);
        a1 = 5'd13;
        a2 = 5'd13;
        #1;
        check_both;                            // 读到旧值 0BAD_F00D

        we = 1'b1;
        a3 = 5'd13;
        wd = 32'h600D_F00D;
        #1;
        check_both;                            // 上升沿前仍是旧值：写是同步的、读是组合的
        @(posedge clk);
        #1;
        model[13] = 32'h600D_F00D;
        check_both;                            // 上升沿后读到新值
        @(negedge clk);
        we = 1'b0;

        // ============================================================ CASE 6
        $display("\n===== CASE 6: 模拟 add / sub 指令的写回结果 =====");
        write_reg(5'd17, 32'd1);               // $s1 = 1
        write_reg(5'd18, 32'd2);               // $s2 = 2
        @(negedge clk);
        a1 = 5'd17; a2 = 5'd18;
        #1;
        write_reg(5'd16, r1 + r2);             // add $s0,$s1,$s2  -> $s0 = 3
        read_back(5'd16, 5'd15);

        write_reg(5'd13, 32'h1234_5678);       // $t5 = 0x12345678
        @(negedge clk);
        a1 = 5'd13; a2 = 5'd13;
        #1;
        write_reg(5'd8, r1 - r2);              // sub $t0,$t5,$t5  -> $t0 = 0
        read_back(5'd8, 5'd16);

        // ============================================================ CASE 7
        $display("\n===== CASE 7: 边界值读写 =====");
        write_reg(5'd8,  32'hFFFF_FFFF); read_back(5'd8,  5'd8);
        write_reg(5'd9,  32'h8000_0000); read_back(5'd9,  5'd9);
        write_reg(5'd10, 32'h0000_0000); read_back(5'd10, 5'd10);
        write_reg(5'd11, 32'h0000_0001); read_back(5'd11, 5'd11);

        // ============================================================ CASE 8
        $display("\n===== CASE 8: 200 次随机读写 =====");
        for (i = 0; i < 200; i = i + 1) begin
            @(negedge clk);
            we = 1'b1;
            a3 = {$random(seed)} % 32;
            wd = $random(seed);
            a1 = {$random(seed)} % 32;
            a2 = {$random(seed)} % 32;
            #1;
            check_both;                        // 写沿之前：应读到旧值
            @(posedge clk);
            #1;
            model[a3] = wd;                    // 本拍写入生效
            check_both;                        // 写沿之后：应读到新值
            @(negedge clk);
            we = 1'b0;
        end

        // ============================================================ 结果汇总
        $display("");
        if (errors == 0)
            $display("############ TEST PASSED : %0d checks, 0 error ############", checks);
        else
            $display("############ TEST FAILED : %0d checks, %0d error(s) ############", checks, errors);
        $finish;
    end

    // 超时保护，防止 DUT 无响应时仿真挂死
    initial begin
        #200000;
        $display("############ TIMEOUT ############");
        $finish;
    end

endmodule