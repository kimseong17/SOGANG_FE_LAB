#set search_path ". /data/user/OJT_SCAN/00_DKIT/synopsys_14nm_dk/SAED14nm_EDK_CORE_RVT_v_062020/stdcell_rvt/db_ccs /data/appl/Synopsys/syn/O-2018.06-SP4/libraries/syn /data/user/OJT/03_lab/DFTC_2017.09/ref/db"
#set target_library " saed14rvt_ss0p72v125c.db rams_max.db io_max.db special.db dw_foundation.sldb"
#set link_library "* saed14rvt_ss0p72v125c.db rams_max.db special.db io_max.db dw_foundation.sldb"




#read_verilog 2_Output/ORCA_0905_ori.v
read_verilog 2_Output/ORCA_gate.v
current_design ORCA
link

set ver [getenv ver]
source -echo -verbose 1_Input/Constraint/Constraint_test.con
#source -echo -verbose 1_input/constraints.tcl
# Specify pre-clock measure timing
set_fix_multiple_port_nets -all -buffer_constants [find design "*"]
set verilogout_no_tri true
set_auto_disable_drc_nets -scan true

set test_default_bidir_delay 0
set test_default_delay 0
set test_default_strobe 40

set test_enable_dft_drc true
set test_stil_netlist_format verilog

#create_port -direction in TM_COMP

#Enable DFTMAX compression
set_dft_configuration -scan_compression enable

set_dft_signal -view exist -type ScanClock -port {pclk sys_clk sdr_clk} -timing {45 55}
set_dft_signal -view spec -type ScanClock -port sys_clk -hookup_pin sys_clk_iopad/DOUT


#Define Reset
set_dft_signal -test_mode all_dft -view existing_dft -type Reset -port prst_n -active_state 0
#Define Constant
set_dft_signal -test_mode all_dft -view existing_dft -type Constant -active_state 1 -port test_mode

set_dft_signal -test_mode all_dft -view spec -port scan_en -type ScanEnable -active_state 1

for {set i 0} {$i < 6} {incr i} {
    set hookup_cell genblk2_${i}__pad_iopad
    set_dft_signal -view spec -port pad[$i] -type ScanDataIn -hookup_pin $hookup_cell/DOUT
    set hookup_cell SDRAM_A_Bus_${i}__sdram_A_iopad
    set_dft_signal -view spec -port sd_A[$i] -type ScanDataOut -hookup_pin $hookup_cell/DIN
    set_scan_path chain$i -view spec -scan_data_in pad[$i] -scan_data_out sd_A[$i]
}

#Define Compression Mode signals to be used
set_dft_signal -view spec -type TestMode -port pad[6] -active_state 1 -hookup_pin genblk1_6__pad_iopad/DOUT

# scan 0 vs scan comp 1
define_test_mode Internal_scan        -usage scan             -encoding { pad[6] 0 }
define_test_mode ScanCompression_mode -usage scan_compression -encoding { pad[6] 1 }

#configure the basic scan modes
set_scan_configuration -test_mode all -chain_count 6
set_scan_configuration -test_mode all -add_lockup true
set_scan_configuration -test_mode all -clock_mixing mix_clocks
set_scan_configuration -test_mode all -create_dedicated_scan_out_ports true
set_scan_configuration -test_mode all -preserve_multibit_segment true
set_scan_configuration -test_mode all -style multiplexed_flip_flop
set_scan_configuration -test_mode all -internal_clocks none
set_dft_configuration  -fix_bus enable
set_dft_configuration -fix_bidirectional enable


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

#remove_test_protocol
create_test_protocol
dft_drc
preview_dft -show scan_summary

# Set a prefix to identify cells added by insert_dft
set compile_instance_name_prefix DFTC_

# Insert the scan architecture
insert_dft

current_test_mode    Internal_scan
dft_drc -verbose      > ./4_Report/${ver}/insert_drc_internal.dft
current_test_mode ScanCompression_mode
dft_drc -verbose      > ./4_Report/${ver}/insert_drc_compress.dft

# Run Post-DFT DRC check and get a coveage estimate from TetraMAX
#dft_drc -coverage_estimate

# Change names
change_names -rule verilog -hierarchy

# Generate some reports
#report_dft -verbose > 4_report/dft_comp.rpt
report_scan_configuration > 4_Report/${ver}/scan_config_comp.rpt
report_dft_signal -view exist > 4_Report/${ver}/dft_signals_comp.rpt
report_dft_signal -view spec >> 4_Report/${ver}/dft_signals_comp.rpt
report_scan_path -view existing_dft -chain all > 4_Report/${ver}/scan_chains_comp.rpt
report_scan_path -view existing_dft -cell all > 4_Report/${ver}/scan_cells_comp.rpt

report_reference -nosplit      > ./4_Report/${ver}/ORCA_comp.ref
report_net -nosplit            > ./4_Report/${ver}/ORCA_comp.net
report_cell -nosplit           > ./4_Report/${ver}/ORCA_comp.cell
report_qor                     > ./4_Report/${ver}/ORCA_comp.qor
report_disable_timing -nosplit > ./4_Report/${ver}/ORCA_comp.timing_loop
report_resources -nosplit      > ./4_Report/${ver}/ORCA_comp.res
report_area -h 			> ./4_Report/${ver}/ORCA_comp.area

## write spf
write_test_protocol -test_mode Internal_scan        -out ./2_Output/${ver}/scan_internal.spf -names verilog
write_test_protocol -test_mode ScanCompression_mode -out ./2_Output/${ver}/scan_comp.spf     -names verilog
write_scan_def  -out ./2_Output/${ver}/scan.def 

# Write a Verilog netlist
write -f verilog -h -o ./2_Output/${ver}/ORCA_scan_comp.v
write_sdc ./2_Output/${ver}/ORCA_func.sdc
# Write the ddc design
write -format ddc -hierarchy -output ./2_Output/${ver}/ORCA_scan_comp.ddc

