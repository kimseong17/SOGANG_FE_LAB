#Enable DFTMAX compression
set_dft_configuration -scan_compression enable

#configure the basic scan modes
set_scan_configuration -test_mode all -chain_count 6
set_scan_configuration -test_mode all -add_lockup true
set_scan_configuration -test_mode all -clock_mixing mix_clocks
set_scan_configuration -test_mode all -create_dedicated_scan_out_ports true
set_scan_configuration -test_mode all -preserve_multibit_segment true
set_scan_configuration -test_mode all -style multiplexed_flip_flop
set_scan_configuration -test_mode all -internal_clocks none
set_dft_configuration  -fix_bus enable
set_dft_configuration  -fix_bidirectional enable

# scan 0 vs scan comp 1
define_test_mode Internal_scan        -usage scan             -encoding { pad[6] 0 }
define_test_mode ScanCompression_mode -usage scan_compression -encoding { pad[6] 1 }

#Configure DFTMAX compression option -chain count or -max_length
#set_scan_compression_configuration -chain_count 30 -xtolerance high
set_scan_compression_configuration -max_length 100 -xtolerance high

## pipeline configuration
set_dft_configuration  -pipeline_scan_data  enable
set_pipeline_scan_data_configuration  -head_pipeline_clock  sys_clk  \
                                       -tail_pipeline_clock  sys_clk  \
                                       -head_pipeline_stages  1  \
                                       -tail_pipeline_stages  1  \
				        -head_scan_flop true



##########################################################
##Homework - week 9
##########################################################
#set_scan_configuration -test_mode all -chain_count 9
#set_scan_compression_configuration -max_length 60 -xtolerance high
#
##########################################################
##Homework - week 10
##########################################################
set auto_fix 0
if { $auto_fix == 1 } {
set_dft_signal -test_mode all_dft -type TestMode -active_state 1 -port test_mode -view spec

#Scan Clock(spec) for Auto Fix
set_dft_signal -view spec -type TestData -port pclk -hookup_pin pclk_iopad/DOUT -test_mode all_dft

# configure clock AutoFix
set_dft_configuration -fix_clock enable
set_autofix_configuration -type clock -test_data pclk -control_signal test_mode

##Reset for Auto Fix
set_dft_signal -view spec -type TestData -port prst_n -test_mode all_dft

# configure reset AutoFix
set_dft_configuration -fix_reset enable
set_autofix_configuration -type reset -test_data prst_n -control_signal test_mode
} else {
 echo "no autofix design ...."
}
