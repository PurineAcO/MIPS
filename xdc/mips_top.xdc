############################################################################
# mips_top.xdc -- pin constraints for the remote FPGA platform (demo 2)
# Board    : xc7a35tftg256-1
# Reference: Xilinx 2nd-gen remote pin map (sheet web)
#
#   clk        -> CLK (E3), page controlled clock
#   rst_n      -> RST (K5), page controlled reset, active low
#   num0..num9 -> output pins 0..49 (5 bits each, 50 pins)
############################################################################

# clock / reset
set_property PACKAGE_PIN E3 [get_ports clk]
set_property PACKAGE_PIN K5 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports {clk rst_n}]

# num0 : output pins 0..4
set_property PACKAGE_PIN L14  [get_ports {num0[0]}]
set_property PACKAGE_PIN M14  [get_ports {num0[1]}]
set_property PACKAGE_PIN L15  [get_ports {num0[2]}]
set_property PACKAGE_PIN M15  [get_ports {num0[3]}]
set_property PACKAGE_PIN K13  [get_ports {num0[4]}]

# num1 : output pins 5..9
set_property PACKAGE_PIN L13  [get_ports {num1[0]}]
set_property PACKAGE_PIN L12  [get_ports {num1[1]}]
set_property PACKAGE_PIN T9   [get_ports {num1[2]}]
set_property PACKAGE_PIN C6   [get_ports {num1[3]}]
set_property PACKAGE_PIN D6   [get_ports {num1[4]}]

# num2 : output pins 10..14
set_property PACKAGE_PIN D5   [get_ports {num2[0]}]
set_property PACKAGE_PIN A2   [get_ports {num2[1]}]
set_property PACKAGE_PIN D3   [get_ports {num2[2]}]
set_property PACKAGE_PIN C4   [get_ports {num2[3]}]
set_property PACKAGE_PIN D16  [get_ports {num2[4]}]

# num3 : output pins 15..19
set_property PACKAGE_PIN C7   [get_ports {num3[0]}]
set_property PACKAGE_PIN D8   [get_ports {num3[1]}]
set_property PACKAGE_PIN A12  [get_ports {num3[2]}]
set_property PACKAGE_PIN D9   [get_ports {num3[3]}]
set_property PACKAGE_PIN E12  [get_ports {num3[4]}]

# num4 : output pins 20..24
set_property PACKAGE_PIN E13  [get_ports {num4[0]}]
set_property PACKAGE_PIN E11  [get_ports {num4[1]}]
set_property PACKAGE_PIN T10  [get_ports {num4[2]}]
set_property PACKAGE_PIN R5   [get_ports {num4[3]}]
set_property PACKAGE_PIN T5   [get_ports {num4[4]}]

# num5 : output pins 25..29
set_property PACKAGE_PIN R6   [get_ports {num5[0]}]
set_property PACKAGE_PIN R7   [get_ports {num5[1]}]
set_property PACKAGE_PIN D14  [get_ports {num5[2]}]
set_property PACKAGE_PIN D15  [get_ports {num5[3]}]
set_property PACKAGE_PIN F12  [get_ports {num5[4]}]

# num6 : output pins 30..34
set_property PACKAGE_PIN F13  [get_ports {num6[0]}]
set_property PACKAGE_PIN E16  [get_ports {num6[1]}]
set_property PACKAGE_PIN B4   [get_ports {num6[2]}]
set_property PACKAGE_PIN A3   [get_ports {num6[3]}]
set_property PACKAGE_PIN C3   [get_ports {num6[4]}]

# num7 : output pins 35..39
set_property PACKAGE_PIN C2   [get_ports {num7[0]}]
set_property PACKAGE_PIN B2   [get_ports {num7[1]}]
set_property PACKAGE_PIN C1   [get_ports {num7[2]}]
set_property PACKAGE_PIN B1   [get_ports {num7[3]}]
set_property PACKAGE_PIN E2   [get_ports {num7[4]}]

# num8 : output pins 40..44
set_property PACKAGE_PIN D1   [get_ports {num8[0]}]
set_property PACKAGE_PIN E5   [get_ports {num8[1]}]
set_property PACKAGE_PIN F4   [get_ports {num8[2]}]
set_property PACKAGE_PIN F3   [get_ports {num8[3]}]
set_property PACKAGE_PIN F2   [get_ports {num8[4]}]

# num9 : output pins 45..49
set_property PACKAGE_PIN E1   [get_ports {num9[0]}]
set_property PACKAGE_PIN G5   [get_ports {num9[1]}]
set_property PACKAGE_PIN G4   [get_ports {num9[2]}]
set_property PACKAGE_PIN G2   [get_ports {num9[3]}]
set_property PACKAGE_PIN G1   [get_ports {num9[4]}]

# I/O standard
set_property IOSTANDARD LVCMOS33 [get_ports {num0[*] num1[*] num2[*] num3[*] num4[*] num5[*] num6[*] num7[*] num8[*] num9[*]}]
