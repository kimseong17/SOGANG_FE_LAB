sh date

set ver [getenv ver]
set top [getenv top]
#set net_ver [getenv net_ver]
set NET [getenv NET]
set scan_comp [getenv scan_comp]
#set test_point [getenv test_point]
set compress_spf ../3_DFT/2_Output/scan_comp.spf
set internal_spf ../3_DFT/2_Output/scan_internal.spf
##########################################################################################
#### Tetramax script for SA edited by ylee
##########################################################################################
set_messages -replace -log ./3_Log/tmax_compress.log -level expert
# set_commands abort

get_licenses Test-Analysis

##########################################################################################
#### read library & netlist
##########################################################################################
read_netlist -library ../../0_DesignKit/SAED32_EDK/lib/stdcell_rvt/verilog/saed32nm.tv
read_netlist -library ./tmax_model/saed32nm_std_io_fc.tv
read_netlist -library ./tmax_model/common.v
#read_netlist -library ../../0_DesignKit/SAED32_EDK/lib/io_std/verilog/saed32nm_io_fc.tv
read_netlist -library ../../0_DesignKit/SAED32_EDK/lib/pll/verilog/PLL.v -define TETRAMAX
read_netlist -library ../../0_DesignKit/SAED32_EDK/lib/sram/verilog/saed32sram.tv
#read_netlist -library ../../0_DesignKit/SAED32_EDK/lib/common.v

#source ../0_script/set_blackbox.tcl
set_build -black_box [list SRAM2RW64x32 SRAM2RW32x32 SRAM2RW128x16] 
set DESIGN_NAME ${top}

read_netlist    $NET

##########################################################################################
####  Build
##########################################################################################
## B12 : Ignore floating input error
set_rules B12 ignore
## set learning -atpg_equivalence -common_input -nodisable_time_limit -equivalent_latches \
##              -implication medium -max_feedback_sources 100 -sim_passes 32 -test_passes 5000 \
##              -noverbose                
set_learning -atpg_equivalence
run_build_model ${DESIGN_NAME}
#run_build_model

##########################################################################################
####  Drc
##########################################################################################
## Z7 : Cannot set all buses to a noncontending state.
##set rules Z7 Warning
#add_pi_constraints 1 nRD
#add_pi_constraints 1 TEST2
#
set_drc -allow_unstable_set_resets 
set_drc -clock -dynamic -nodisturb_clock_grouping
set_drc -nodslave_remodel 
##set contention -severity ignore
set_drc -noshadows

#add_clocks 0 {pclk sys_clk sdr_clk} -shift
#
#for {set i 0} {$i < 6} {incr i} {
#	add_scan_chains c$i pad[$i] sd_A[$i]
#}


echo $scan_comp

if {$scan_comp == "1" } {
run_drc $compress_spf
} else {
run_drc $internal_spf
}

write_drc_file ./4_Report/${ver}/${DESIGN_NAME}_compression.update.spf -replace
##########################################################################################
#### tmax2pt.tcl
##########################################################################################
source /global/apps/tx_2016.12-SP4/auxx/syn/tmax/tmax2pt.tcl
write_timing_constraints ./2_Output/${ver}/${DESIGN_NAME}_shift.tcl -mode shift -wft _default_WFT_ -replace
write_timing_constraints ./2_Output/${ver}/${DESIGN_NAME}_capture.tcl -mode capture -wft _default_WFT_ -replace

##########################################################################################
####  ATPG 
##########################################################################################
## Reduce fault lists of black box faults 
#add_nofaults  -module sram132x448x24
#source ../../../0_script/macro_nofaults.tcl
add_nofaults -module *DECOMPRESSOR.*
add_nofaults -module *COMPRESSOR.*
add_nofaults -module *DFT_clk_mux.*


set_faults -fault_coverage
set_faults -model stuck
set_faults -report collapsed
add_faults -all

set_buses -external_z X
set_simulation -xclock_gives_xout -num_processes 4

##set atpg -post_capture_contention_prevention
##set_atpg -patterns  300
set_atpg -capture_cycles 4 -abort_limit 32  -num_processes 4
set_atpg -fill adjacent -coverage 98
set_atpg -merge high -decision random -store
set_atpg -power_budget min 
set_atpg -power_effort high
#set_atpg -shift_power_effort high
#set_atpg -shift_power_budget 45

run_atpg -auto_compression

##  test points
#if {$test_point == "1"} {
#run_testpoint_analysis -test_point_file ./report/${ver}/${DESIGN_NAME}.observe_file.rpt -replace -class {UU UB AN NO}
#reset_au_faults
#run_atpg -observe ./report/${ver}/${DESIGN_NAME}.observe_file.rpt -auto
#analyze_test_points -target testability -test_points_file ./report/${ver}/${DESIGN_NAME}.test_points.file -replace
#run_atpg -auto -observe ./report/${ver}/${DESIGN_NAME}.test_points.file
#}

#option file
report_settings
report_summaries patterns faults memory_usage cpu_usage
##
#### Save the image file for remaining fault lists & ATPG
##write image ./src/eagle.sa.image.gz -compress gzip -replace
##
############################################################################################
######  Run Full Sequential ATPG
############################################################################################
##
#if {$full_seq == "1"} {
#set_atpg -full_seq_merge high -full_seq_atpg -full_seq_time 10
#run_atpg -auto_compression full_sequential_only
#report_summaries patterns faults memory_usage cpu_usage 
#}
##

############################################################################################
###### Write out patterns
############################################################################################

set_wgl -inversion_reference cell -tester_ready

write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full.wgl -format wgl  -replace
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full.bin -format binary  -replace
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full_serial.stil -format stil -replace -serial
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_short_serial.stil -format stil -replace -serial -first 0 -last 5 
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full_parallel.stil -format stil -replace -parallel
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_short_parallel.stil -format stil -replace -parallel -first 0 -last 50
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_shift.stil -format stil -replace -serial -first 0 -last 0

setenv LTRAN_SHELL 1
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_full_serial.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_full_serial.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_short_serial.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_short_serial.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_full_parallel.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_full_parallel.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_short_parallel.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_short_parallel.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_shift.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_shift.maxtb -replace -parameters { -tb_module ORCA  }

############################################################################################
## Report on patterns
############################################################################################
report_faults -summary      > ./4_Report/${ver}/${DESIGN_NAME}_sa_faults.tmax
##report patterns -all -type  > ./report/${ver}/${DESIGN_NAME}_sa_pattern_type.tmax
##report patterns -summary    > ./report/${ver}/${DESIGN_NAME}_sa_patterns.tmax
##
report_faults -all > ./4_Report/${ver}/${DESIGN_NAME}_sa_all_faults.tmax
#-==========================================================
#- write faults
#-==========================================================
write_faults ./4_Report/${ver}/${DESIGN_NAME}.faults_all.rpt             -all -uncollapsed -replace
write_faults ./4_Report/${ver}/${DESIGN_NAME}.faults_all_collapsed.rpt   -all -collapsed   -replace
write_faults ./4_Report/${ver}/${DESIGN_NAME}.faults_all_uncollapsed.rpt -all -uncollapsed -replace


#-==========================================================
#- analyze faults
#-==========================================================
analyze_faults -class UD -verbose > ./4_Report/${ver}/${DESIGN_NAME}.faults_UD.rpt
analyze_faults -class AU -verbose > ./4_Report/${ver}/${DESIGN_NAME}.faults_AU.rpt
analyze_faults -class ND -verbose > ./4_Report/${ver}/${DESIGN_NAME}.faults_ND.rpt

#-==========================================================
#- report
#-==========================================================
report_summaries primitives faults patterns memory > ./4_Report/${ver}/${DESIGN_NAME}.faults.rpt
report_scan_chains                                 > ./4_Report/${ver}/${DESIGN_NAME}.scan_chains.rpt
report_scan_cells -all                             > ./4_Report/${ver}/${DESIGN_NAME}.scan_cells.rpt
report_scan_cells -all -verbose                    > ./4_Report/${ver}/${DESIGN_NAME}_scan_cells.verbose.rpt
report_nonscan_cells -all                          > ./4_Report/${ver}/${DESIGN_NAME}.nonscan_cells.rpt
report_feedback_paths -all                         > ./4_Report/${ver}/${DESIGN_NAME}.feedback_paths.rpt
report_pi_constraints                              > ./4_Report/${ver}/${DESIGN_NAME}.constraints.rpt
report_po_masks                                    > ./4_Report/${ver}/${DESIGN_NAME}.po_masks.rpt
report_capture_masks                               > ./4_Report/${ver}/${DESIGN_NAME}.capture_masks.rpt
report_fault -level 16 64 -all -verbose            > ./4_Report/${ver}/${DESIGN_NAME}.coverage_level_16.rpt
report_lockup_latches -gated_clocking -latch_based_balanced -pipeline > ./4_Report/${ver}/${DESIGN_NAME}_stuck_lockup_latches.rpt
# If compression is not used, this report will be empty:
report_compressors -all -verbose > ./4_Report/${ver}/${DESIGN_NAME}_stuck_compressors.rpt
##
##/ Save faults for future use
##write fault ./output/eagle_sa_all.dat -all -replace
##
#report_power -per_pattern -percent > ./report/${ver}/${DESIGN_NAME}_power.rpt

set_faults -au_credit 1
set_faults -ax_credit 1
#set_faults -pt_credit 
report_settings
report_summaries patterns faults memory_usage cpu_usage

############################################################################################
#### Quit TMAX
############################################################################################
#quit -f

#
#reset_state 
#update_faults -reset_au
#
##-----------------To find Optimum Shift power Budget-------------# 
## In the experiment Max shift power  = 51%. Therefore,  
## shift_budget_start = .7 * 51 = 36 # shift_dudget_max   = 5
##
#set shift_budget_start 40 
##set shift_budget_start 25 
#set shift_dudget_max   51 
#set incr_par 3 
#for {set shift_budget $shift_budget_start} {$shift_budget <= $shift_dudget_max} {incr shift_budget $incr_par} { 
#set_atpg -shift_power_budget $shift_budget  
#puts "shift_budget: $shift_budget" 
#run_atpg -auto 
#report_power -per_pattern -percentage > ./report/${ver}/shift_budget.$shift_budget
#reset_state 
#update_faults -reset_au }
#
