
# PrimeTime (R) Tcl script created by tmax2pt.tcl
# Creation time: Mon Dec 11 10:47:47 2023
# tmax2pt.tcl version: M-2016.12-SP2: 2017/01/27 02:35:15 
# arguments: ./2_Output/02_1204_comp/ORCA_shift.tcl -mode shift -wft _default_WFT_ -replace


# Note: any existing constraints or exceptions may invalidate those
# here.  Uncomment the following to reset everything except the linked
# design.
# reset_design

set timing_enable_preset_clear_arcs true

    
# add_slow_bidi -all was not used, so enable inout paths:
set timing_disable_internal_inout_cell_paths false
set timing_disable_internal_inout_net_arcs false

# clocks
suppress_message UITE-210
create_clock -name pclk_wft1 -period 100 -waveform { 45 55 } [get_ports pclk]
create_clock -name sys_clk_wft1 -period 100 -waveform { 45 55 } [get_ports sys_clk]
create_clock -name sdr_clk_wft1 -period 100 -waveform { 45 55 } [get_ports sdr_clk]
# Clock prst_n is constrained off, so no create_clock command is printed for it.
unsuppress_message UITE-210

# Note: uncomment any of the following sections as appropriate.
#
## pre-layout design
#set clock_delay 0
#set_clock_latency $clock_delay [all_clocks]
#
## post-layout design
#set_propagated_clock [all_clocks]
#
#set intra_clock_skew 0
#set inter_clock_skew 0
#set_clock_uncertainty $intra_clock_skew [all_clocks]
#foreach_in_collection from_clock [all_clocks] {
#  foreach_in_collection to_clock [all_clocks] {
#    if {[get_attribute $from_clock full_name] !=
#        [get_attribute $to_clock full_name]} {
#      set_clock_uncertainty $inter_clock_skew -from $from_clock -to $to_clock
#    }
#  }
#}
    

# virtual clocks for PI, PO & PIO events
suppress_message UITE-121
create_clock -name forcePI_wft1 -period 100  -waveform { 0 1 } 
create_clock -name measurePO_wft1 -period 100  -waveform { 0 40 } 
unsuppress_message UITE-121

# PI & PIO settings
set_case_analysis 1 [get_ports scan_en]
set_case_analysis 1 [get_ports test_mode]
set_input_delay 0 -clock forcePI_wft1  [get_ports power_save]
set_case_analysis 1 [get_ports prst_n]
set_input_delay 0 -clock forcePI_wft1  [get_ports pidsel]
set_input_delay 0 -clock forcePI_wft1  [get_ports pgnt_n]
set_input_delay 0 -clock forcePI_wft1  [get_ports pm66en]
set_false_path -from [get_ports pad[15]]
set_false_path -from [get_ports pad[14]]
set_false_path -from [get_ports pad[13]]
set_false_path -from [get_ports pad[12]]
set_false_path -from [get_ports pad[11]]
set_false_path -from [get_ports pad[10]]
set_false_path -from [get_ports pad[9]]
set_false_path -from [get_ports pad[8]]
set_false_path -from [get_ports pad[7]]
set_case_analysis 1 [get_ports pad[6]]
set_false_path -from [get_ports pad[5]]
set_input_delay 0 -clock forcePI_wft1  [get_ports pad[4]]
set_input_delay 0 -clock forcePI_wft1  [get_ports pad[3]]
set_input_delay 0 -clock forcePI_wft1  [get_ports pad[2]]
set_input_delay 0 -clock forcePI_wft1  [get_ports pad[1]]
set_input_delay 0 -clock forcePI_wft1  [get_ports pad[0]]
set_false_path -from [get_ports ppar]
set_false_path -from [get_ports pc_be[3]]
set_false_path -from [get_ports pc_be[2]]
set_false_path -from [get_ports pc_be[1]]
set_false_path -from [get_ports pc_be[0]]
set_false_path -from [get_ports pframe_n]
set_false_path -from [get_ports ptrdy_n]
set_false_path -from [get_ports pirdy_n]
set_false_path -from [get_ports pdevsel_n]
set_false_path -from [get_ports pstop_n]
set_false_path -from [get_ports pperr_n]
set_false_path -from [get_ports pserr_n]
set_false_path -from [get_ports sd_DQ[15]]
set_false_path -from [get_ports sd_DQ[14]]
set_false_path -from [get_ports sd_DQ[13]]
set_false_path -from [get_ports sd_DQ[12]]
set_false_path -from [get_ports sd_DQ[11]]
set_false_path -from [get_ports sd_DQ[10]]
set_false_path -from [get_ports sd_DQ[9]]
set_false_path -from [get_ports sd_DQ[8]]
set_false_path -from [get_ports sd_DQ[7]]
set_false_path -from [get_ports sd_DQ[6]]
set_false_path -from [get_ports sd_DQ[5]]
set_false_path -from [get_ports sd_DQ[4]]
set_false_path -from [get_ports sd_DQ[3]]
set_false_path -from [get_ports sd_DQ[2]]
set_false_path -from [get_ports sd_DQ[1]]
set_false_path -from [get_ports sd_DQ[0]]

# PO and PIO settings
set_output_delay 0 -clock measurePO_wft1  [get_ports preq_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_CK] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_CKn] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[9]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[8]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[7]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[6]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[5]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[4]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[3]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[2]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[1]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_A[0]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_BWS[1]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_BWS[0]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_LD] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_RW] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[15]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[14]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[13]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[12]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[11]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[10]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[9]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[8]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[7]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[6]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[5]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[4]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[3]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[2]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[1]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pad[0]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports ppar] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pc_be[3]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pc_be[2]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pc_be[1]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pc_be[0]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pframe_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports ptrdy_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pirdy_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pdevsel_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pstop_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pperr_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports pserr_n] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[15]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[14]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[13]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[12]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[11]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[10]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[9]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[8]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[7]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[6]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[5]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[4]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[3]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[2]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[1]] -clock_fall
set_output_delay 0 -clock measurePO_wft1  [get_ports sd_DQ[0]] -clock_fall

# -nopi_changes

# black_boxes, and empty_boxes
suppress_message UITE-216
set_false_path -through [get_cells I_ORCA_TOP/I_SDRAM_WRITE_FIFO/SD_WFIFO_RAM]
set_false_path -to [get_cells I_ORCA_TOP/I_SDRAM_WRITE_FIFO/SD_WFIFO_RAM]
set_false_path -from [get_cells I_ORCA_TOP/I_SDRAM_WRITE_FIFO/SD_WFIFO_RAM]
set_false_path -through [get_cells I_ORCA_TOP/I_SDRAM_READ_FIFO/SD_RFIFO_RAM]
set_false_path -to [get_cells I_ORCA_TOP/I_SDRAM_READ_FIFO/SD_RFIFO_RAM]
set_false_path -from [get_cells I_ORCA_TOP/I_SDRAM_READ_FIFO/SD_RFIFO_RAM]
set_false_path -through [get_cells I_ORCA_TOP/I_PCI_WRITE_FIFO/PCI_WFIFO_RAM]
set_false_path -to [get_cells I_ORCA_TOP/I_PCI_WRITE_FIFO/PCI_WFIFO_RAM]
set_false_path -from [get_cells I_ORCA_TOP/I_PCI_WRITE_FIFO/PCI_WFIFO_RAM]
set_false_path -through [get_cells I_ORCA_TOP/I_PCI_READ_FIFO/PCI_RFIFO_RAM]
set_false_path -to [get_cells I_ORCA_TOP/I_PCI_READ_FIFO/PCI_RFIFO_RAM]
set_false_path -from [get_cells I_ORCA_TOP/I_PCI_READ_FIFO/PCI_RFIFO_RAM]
set_false_path -through [get_cells I_ORCA_TOP/I_RISC_CORE/I_REG_FILE/REG_FILE_B_RAM]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_REG_FILE/REG_FILE_B_RAM]
set_false_path -from [get_cells I_ORCA_TOP/I_RISC_CORE/I_REG_FILE/REG_FILE_B_RAM]
set_false_path -through [get_cells I_ORCA_TOP/I_RISC_CORE/I_REG_FILE/REG_FILE_A_RAM]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_REG_FILE/REG_FILE_A_RAM]
set_false_path -from [get_cells I_ORCA_TOP/I_RISC_CORE/I_REG_FILE/REG_FILE_A_RAM]
set_false_path -through [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM3]
set_false_path -to [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM3]
set_false_path -from [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM3]
set_false_path -through [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM2]
set_false_path -to [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM2]
set_false_path -from [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM2]
set_false_path -through [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM1]
set_false_path -to [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM1]
set_false_path -from [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM1]
set_false_path -through [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM0]
set_false_path -to [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM0]
set_false_path -from [get_cells I_ORCA_TOP/I_CONTEXT_MEM/CONTEXT_RAM0]
unsuppress_message UITE-216

# nonscan sequential elements 
set_false_path -to [get_cells I_ORCA_TOP/I_CONTEXT_MEM/clk_gate_ram_read_addr_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_CONTEXT_MEM/clk_gate_ram_write_addr_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_ALU/clk_gate_Lachd_Result_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Data_Imm_Or_RegB_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Latch_Instr_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Data_Imm_Or_ALU_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Reset_AluRegs_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Write_RegC_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/PushEnbl_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/PopEnbl_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Latch_Result_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Rd_Oprnd_A_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Rd_Oprnd_B_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_CONTROL/Latch_Flags_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_DATA_PATH/clk_gate_Oprnd_A_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_DATA_PATH/clk_gate_Oprnd_B_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_DATA_PATH/clk_gate_PSWL_Zro_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_INSTRN_LAT/clk_gate_Crnt_Instrn_1_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_INSTRN_LAT/clk_gate_Crnt_Instrn_1_reg_0/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_INSTRN_LAT/clk_gate_Crnt_Instrn_2_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_INSTRN_LAT/clk_gate_Crnt_Instrn_2_reg_0/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_PRGRM_CNT_TOP/I_PRGRM_FSM/Next_State_reg_1_]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_PRGRM_CNT_TOP/I_PRGRM_FSM/Next_State_reg_2_]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_PRGRM_CNT_TOP/I_PRGRM_FSM/Next_State_reg_0_]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_PRGRM_CNT_TOP/I_PRGRM_CNT/clk_gate_PCint_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I_STACK_FSM/clk_gate_TOS_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_0_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_1_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_2_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_3_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_4_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_5_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_6_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_Stack_Mem_reg_7_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_ml/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I1_STACK_MEM/clk_gate_PopDataOut_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_0_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_1_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_2_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_3_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_4_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_5_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_6_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_Stack_Mem_reg_7_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_ml/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I2_STACK_MEM/clk_gate_PopDataOut_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_0_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_1_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_2_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_3_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_4_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_5_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_6_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_Stack_Mem_reg_7_/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_ml/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_RISC_CORE/I_STACK_TOP/I3_STACK_MEM/clk_gate_PopDataOut_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_BLENDER/latched_clk_en_reg]
set_false_path -to [get_cells I_ORCA_TOP/I_PCI_READ_FIFO/PCI_RFIFO_CTL/U1/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_PCI_READ_FIFO/PCI_RFIFO_CTL/U2/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_PCI_WRITE_FIFO/PCI_WFIFO_CTL/U1/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_PCI_WRITE_FIFO/PCI_WFIFO_CTL/U2/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_SDRAM_READ_FIFO/SD_RFIFO_CTL/U1/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_SDRAM_READ_FIFO/SD_RFIFO_CTL/U2/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_SDRAM_WRITE_FIFO/SD_WFIFO_CTL/U1/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/I_SDRAM_WRITE_FIFO/SD_WFIFO_CTL/U2/clk_gate_this_addr_g_int_reg/latch]
set_false_path -to [get_cells I_ORCA_TOP/U_SNPS_DFT_LOGIC/LOCKUP2]
set_false_path -to [get_cells I_ORCA_TOP/U_SNPS_DFT_LOGIC/LOCKUP3]
set_false_path -to [get_cells I_ORCA_TOP/U_SNPS_DFT_LOGIC/LOCKUP4]
set_false_path -to [get_cells I_ORCA_TOP/U_SNPS_DFT_LOGIC/LOCKUP5]
set_false_path -to [get_cells I_ORCA_TOP/U_SNPS_DFT_LOGIC/LOCKUP6]

# masked scan cells
