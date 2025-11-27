#create test protocol
create_test_protocol
dft_drc > ./4_Report/${ver}/pre_dft.rpt
dft_drc -verbose > ./4_Report/${ver}/pre_drc_verbose.rpt
preview_dft -show scan_summary > ./4_Report/${ver}/preview_dft.rpt

# Set a prefix to identify cells added by insert_dft
set compile_instance_name_prefix DFTC_

# Insert the scan architecture
insert_dft

#report dft drc for standard scan mode
current_test_mode Internal_scan
dft_drc -verbose      > ./4_Report/${ver}/insert_drc_internal.dft

#report dft drc for compression scan mode
current_test_mode ScanCompression_mode
dft_drc -verbose      > ./4_Report/${ver}/insert_drc_compress.dft


