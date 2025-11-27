set test_default_period 100
set test_default_bidir_delay 0
set test_default_delay 0
set test_default_strobe 40

set test_enable_dft_drc true
set test_stil_netlist_format verilog

set_auto_disable_drc_nets -scan true
set_fix_multiple_port_nets -all -buffer_constants [find design "*"]
set verilogout_no_tri true

set test_dft_drc_ungate_clocks "true"
set power_cg_auto_indentify true

set_dft_configuration -connect_clock_gating enable
set_dft_clock_gating_pin [get_cells -hier -filter "ref_name =~ CGL*"] -control_signal ScanEnable -pin_name SE

set_scan_element false [get_cell -hier -filter "ref_name =~ LATCH*"]

set_dft_insertion_configuration -synthesis_optimization none -preserve_design_name true

set_dft_location I_ORCA_TOP/U_SNPS_DFT_LOGIC


##insert AND gate to scan_enble
set iopad_list [get_cell -filter "full_name =~ *scan_en* && pad_cell == true"]

foreach_in_collection itr $iopad_list {
set flist [get_attribute [get_cells $itr] full_name]
set plist [get_attribute [get_pins -of [get_cell $flist] -filter "pin_direction == out"] full_name]
set nlist [get_attribute [get_nets -of [get_pins $plist]] full_name]
create_cell U_${flist}_AND [get_lib_cells */AND2X2_RVT]
disconnect_net $nlist [get_pins $plist]
connect_pin -from [get_pins $plist] -to [get_pins U_${flist}_AND/A1]
connect_pin -from [get_pins test_mode_iopad/DOUT] -to [get_pins U_${flist}_AND/A2]
connect_net $nlist [get_pins U_${flist}_AND/Y] 
}

##########################################################
##Homework - week 9
##########################################################
#for {set i 7} {$i < 10} {incr i} {
#    set hookup_cell genblk1_${i}__pad_iopad
#
#set iopad_list [get_cell -filter "full_name =~ *6__pad* && pad_cell == true"]
#
#foreach_in_collection itr $iopad_list {
#set flist [get_attribute [get_cells $itr] full_name]
#set plist [get_attribute [get_pins -of [get_cell $flist] -filter "pin_direction == out"] full_name]
#set nlist [get_attribute [get_nets -of [get_pins $plist]] full_name]
#create_cell U_${flist}_AND [get_lib_cells */AND2X2_RVT]
#disconnect_net $nlist [get_pins $plist]
#connect_pin -from [get_pins $plist] -to [get_pins U_${flist}_AND/A1]
#connect_pin -from [get_pins test_mode_iopad/DOUT] -to [get_pins U_${flist}_AND/A2]
#connect_net $nlist [get_pins U_${flist}_AND/Y] 
#}
#
##########################################################
##Homework - week 10
##########################################################
#current_instance I_ORCA_TOP/I_PCI_CORE
#for {set x 0} {$x < 10} {incr x} {
#create_cell U_FF_test_point_$x  [get_lib_cell */SDFFARX1_RVT]
#}
#
#connect_pin -from [get_pins mega_shift_reg_42__0_/Q] -to [get_pins U_FF_test_point_0/D]
#
#for {set x 0} {$x < 9} {incr x} {
#set y [expr $x + 1]
#connect_pin -from [get_pins U_FF_test_point_$x/Q] -to [get_pins  U_FF_test_point_$y/D]
#}
#current_instance 
