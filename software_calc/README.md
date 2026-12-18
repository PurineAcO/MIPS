# MIPS 软件版科学计算器

本目录是最终提交的“软件版本”MIPS 计算器：MIPS CPU 的取指、PC、寄存器堆、ALU、分支规则保持不变，计算器功能全部由注入指令存储器的 C 程序完成。没有使用任何 `q*` 扩展指令。

## 目录

```
software_calc/
  rtl/      最终 MIPS 计算器 Verilog
  tb/       最终 testbench
  xdc/      最终顶层引脚约束
  c/        C 语言固件及 PC 端测试驱动
  asm/      最终汇编、启动代码、链接脚本
  machine/  机器码镜像及清单
```

## 最终 RTL

综合顶层为 `mips_calc_top`：

- `rtl/mips_calc_top.v`
- `rtl/mips_calc_core.v`
- `rtl/imem_calc.v`：异步指令 ROM，8192 × 32 bit
- `rtl/dmem_calc.v`：数据 RAM，2048 × 32 bit
- `rtl/keypad_fifo.v`：双键盘 128 项 FIFO
- `rtl/calc_io.v`：MMIO 寄存器
- `rtl/` 下其余文件为原 MIPS 数据通路及数学模块依赖

没有加入独立硬件计算器 `calc_top`。

## C 程序

- `c/mips_calc.c`：最终固件。Q16.16 定点；软件乘除、CORDIC 三角/反三角、指数、对数、逐位开方、表达式解析、复数、牛顿方程求解。
- `c/host_calc_test.c`：PC 端测试驱动，包含 `mips_calc.c`，不进入 MIPS 镜像。

固件中没有整数 `*`、`/`、`%`，没有使用浮点、libc、`char`、`short`。最终程序共 **6055 条 MIPS 基础指令**。

## 汇编

- `asm/mips_calc.clang.s`：Clang 直接输出。
- `asm/mips_calc.final.s`：最终汇编，已做 `bgez/bltz`、`lbu` 改写，所有分支延迟槽为 `nop`。
- `asm/start.S`：启动代码，设置栈顶 `0x80001F00`、清 `.bss`、进入 `main`。
- `asm/mips_calc.ld`：链接脚本，代码放 `0x00000000`，`.bss` 放 `0x80000000`。

编译使用 Clang 17.0.6：

```text
--target=mips-linux-gnu -march=mips1 -O0
-mno-abicalls -fno-pic -G0 -ffreestanding -fno-builtin
-mno-mips16 -mno-micromips
```

## 机器码

- `machine/memfile_calc.bat`：8192 行，每行一个 32 位指令字，供 `imem_calc.v` 的 `$readmemh` 使用。
- `machine/calc.disasm.txt`：最终 ELF 的地址、机器码和汇编清单。
- `machine/calc_text.bin`：`.text` 原始二进制。
- `machine/calc.elf`：带符号的最终 ELF。

## 存储布局与状态

- 指令 ROM：`0x0000` 起，6055 条有效指令。
- `.bss`：`0x80000000` 起，4336 字节。
- 栈顶：`0x80001F00`；仿真实测最低栈指针 `0x80001D20`。
- 状态：复位/ESC `00`，等待/计算 `01`，方程求解 `10`，错误 `11`。

## MMIO

| 地址 | 含义 |
|---|---|
| `0xFFFF0000` | KEY_STATUS，bit0 = FIFO 非空 |
| `0xFFFF0004` | KEY_DATA，读取后弹出 FIFO |
| `0xFFFF000C` | KEY_CTRL，bit0 清空 FIFO |
| `0xFFFF0010` | OUT_REAL，Q16.16 |
| `0xFFFF0014` | OUT_IMAG，Q16.16 |
| `0xFFFF0018` | OUT_STATUS |

## 键盘

键盘 1（id 0..15）：

```
1  2  3  +
4  5  6  -
7  8  9  *
CALC 0 . /
```

键盘 2（id 16..31）：

```
sin cos tan e^x
ln  (   )   sqrt
asin acos atan pi
ESC i   x    =
```

## 验证

- PC 端测试：0 failure。
- MIPS RTL 仿真：`ALL TESTS PASSED`，覆盖 `1+2`、状态 `01`、`sin(1)`、复数、`1/0 -> 11`、ESC、方程 `x*x-2=0` 的 `01 -> 10 -> 00`。
- 综合资源（xc7a35tftg256-1，非工程模式）：19960 / 20800 LUT（95.96%）、1024 LUTRAM、57 DSP、0 BRAM。

本目录没有包含 bitstream；生成 bitstream 和上板验证需要验收后单独执行。
