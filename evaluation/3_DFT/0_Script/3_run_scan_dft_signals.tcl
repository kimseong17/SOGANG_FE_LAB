#Define Scan clcok - pclk sys_clk sdr_clk
set_dft_signal -view exist -type ScanClock -port {pclk sys_clk sdr_clk} -timing {45 55}

#Define Reset - prst_n
set_dft_signal -test_mode all_dft -view existing_dft -type Reset -port prst_n -active_state 0

#Define Scan Mode - test_mode
set_dft_signal -test_mode all_dft -type TestMode -active_state 1 -port test_mode -view existing_dft

#Define Scan Enable - scan_en
set_dft_signal -test_mode all_dft -view spec -port scan_en -type ScanEnable -active_state 1 -hookup_pin U_scan_en_iopad_AND/Y

#Define Scan in -pad [5:0] Scan out - sd_A [5:0]
for {set i 0} {$i < 6} {incr i} {
    set hookup_cell genblk2_${i}__pad_iopad
    set_dft_signal -view spec -port pad[$i] -type ScanDataIn -hookup_pin $hookup_cell/DOUT
    set hookup_cell SDRAM_A_Bus_${i}__sdram_A_iopad
    set_dft_signal -view spec -port sd_A[$i] -type ScanDataOut -hookup_pin $hookup_cell/DIN
    set_scan_path chain$i -view spec -scan_data_in pad[$i] -scan_data_out sd_A[$i]
}

#Define Compression Mode signals to be used - pad[6]
set_dft_signal -view spec -type TestMode -port pad[6] -active_state 1 -hookup_pin genblk1_6__pad_iopad/DOUT

##########################################################
##Homework - week 9
##########################################################
#for {set i 7} {$i < 10} {incr i} {
#    set hookup_cell genblk1_${i}__pad_iopad
#    set_dft_signal -view spec -port pad[$i] -type ScanDataIn -hookup_pin $hookup_cell/DOUT
#    set hookup_cell SDRAM_A_Bus_${i}__sdram_A_iopad
#    set_dft_signal -view spec -port sd_A[$i] -type ScanDataOut -hookup_pin $hookup_cell/DIN
#    set_scan_path chain$i -view spec -scan_data_in pad[$i] -scan_data_out sd_A[$i]
#}
