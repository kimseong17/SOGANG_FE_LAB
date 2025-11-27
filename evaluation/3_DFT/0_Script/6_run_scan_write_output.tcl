# Change names
change_names -rule verilog -hierarchy

## write spf
write_test_protocol -test_mode Internal_scan        -out ./2_Output/${ver}/scan_internal.spf -names verilog
write_test_protocol -test_mode ScanCompression_mode -out ./2_Output/${ver}/scan_comp.spf     -names verilog
write_scan_def  -out ./2_Output/${ver}/scan.def 

# Write a Verilog netlist
write -f verilog -h -o ./2_Output/${ver}/ORCA_scan_comp.v
# Write the ddc design
write -format ddc -hierarchy -output ./2_Output/${ver}/ORCA_scan_comp.ddc


