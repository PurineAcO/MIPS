############################################################################
# mips_top.xdc -- pin constraints for the remote FPGA platform
#                scientific calculator step 1 (32-bit result)
# Board    : xc7a35tftg256-1
# Reference: Xilinx 2nd-gen remote pin map (sheet web)
#
#   clk        -> CLK (E3)
#   rst_n      -> RST (K5)
#   result     -> output pins 0..31 (32 bits)
############################################################################

# clock / reset
set_property PACKAGE_PIN E3 [get_ports clk]
set_property PACKAGE_PIN K5 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports {clk rst_n}]

# result[0..31] : output pins 0..31
set_property PACKAGE_PIN L14  [get_ports {result[0]}]
set_property PACKAGE_PIN M14  [get_ports {result[1]}]
set_property PACKAGE_PIN L15  [get_ports {result[2]}]
set_property PACKAGE_PIN M15  [get_ports {result[3]}]
set_property PACKAGE_PIN K13  [get_ports {result[4]}]
set_property PACKAGE_PIN L13  [get_ports {result[5]}]
set_property PACKAGE_PIN L12  [get_ports {result[6]}]
set_property PACKAGE_PIN T9   [get_ports {result[7]}]
set_property PACKAGE_PIN C6   [get_ports {result[8]}]
set_property PACKAGE_PIN D6   [get_ports {result[9]}]
set_property PACKAGE_PIN D5   [get_ports {result[10]}]
set_property PACKAGE_PIN A2   [get_ports {result[11]}]
set_property PACKAGE_PIN D3   [get_ports {result[12]}]
set_property PACKAGE_PIN C4   [get_ports {result[13]}]
set_property PACKAGE_PIN D16  [get_ports {result[14]}]
set_property PACKAGE_PIN C7   [get_ports {result[15]}]
set_property PACKAGE_PIN D8   [get_ports {result[16]}]
set_property PACKAGE_PIN A12  [get_ports {result[17]}]
set_property PACKAGE_PIN D9   [get_ports {result[18]}]
set_property PACKAGE_PIN E12  [get_ports {result[19]}]
set_property PACKAGE_PIN E13  [get_ports {result[20]}]
set_property PACKAGE_PIN E11  [get_ports {result[21]}]
set_property PACKAGE_PIN T10  [get_ports {result[22]}]
set_property PACKAGE_PIN R5   [get_ports {result[23]}]
set_property PACKAGE_PIN T5   [get_ports {result[24]}]
set_property PACKAGE_PIN R6   [get_ports {result[25]}]
set_property PACKAGE_PIN R7   [get_ports {result[26]}]
set_property PACKAGE_PIN D14  [get_ports {result[27]}]
set_property PACKAGE_PIN D15  [get_ports {result[28]}]
set_property PACKAGE_PIN F12  [get_ports {result[29]}]
set_property PACKAGE_PIN F13  [get_ports {result[30]}]
set_property PACKAGE_PIN E16  [get_ports {result[31]}]

# I/O standard
set_property IOSTANDARD LVCMOS33 [get_ports {result[*]}]
