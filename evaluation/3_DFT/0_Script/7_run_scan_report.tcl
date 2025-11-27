# Generate some reports
current_test_mode Internal_scan
report_scan_configuration > 4_Report/${ver}/scan_config_internal.rpt
report_dft_signal -view exist > 4_Report/${ver}/dft_signals_internal.rpt
report_dft_signal -view spec >> 4_Report/${ver}/dft_signals_internal.rpt
report_scan_path -view existing_dft -chain all > 4_Report/${ver}/scan_chains_internal.rpt
report_scan_path -view existing_dft -cell all > 4_Report/${ver}/scan_cells_internal.rpt

current_test_mode ScanCompression_mode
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
