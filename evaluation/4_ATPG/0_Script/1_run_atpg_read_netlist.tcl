##read library
read_netlist -library ../SAED32_EDK/lib/stdcell_rvt/verilog/saed32nm.tv
read_netlist -library ./tmax_model/saed32nm_std_io_fc.tv
read_netlist -library ./tmax_model/common.v
read_netlist -library ../SAED32_EDK/lib/pll/verilog/PLL.v -define TETRAMAX
#read_netlist -library ../../0_DesignKit/SAED32_EDK/lib/sram/verilog/saed32sram.tv

##Declare black box
set_build -black_box [list SRAM2RW64x32 SRAM2RW32x32 SRAM2RW128x16] 

#set top design version
set DESIGN_NAME ${top}

##read netlist
read_netlist $NET

