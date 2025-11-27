set_wgl -inversion_reference cell -tester_ready

##write pattern
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full.wgl -format wgl  -replace
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full.bin -format binary  -replace
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full_serial.stil -format stil -replace -serial
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_short_serial.stil -format stil -replace -serial -first 0 -last 10
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_full_parallel.stil -format stil -replace -parallel
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_short_parallel.stil -format stil -replace -parallel -first 0 -last 10
write_patterns    ./2_Output/${ver}/${DESIGN_NAME}_compress_shift.stil -format stil -replace -serial -first 0 -last 0

##write testbench
setenv LTRAN_SHELL 1
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_full_serial.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_full_serial.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_short_serial.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_short_serial.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_full_parallel.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_full_parallel.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_short_parallel.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_short_parallel.maxtb -replace -parameters { -tb_module ORCA }
write_testbench -input ./2_Output/${ver}/${DESIGN_NAME}_compress_shift.stil -output ./2_Output/${ver}/${DESIGN_NAME}_compress_shift.maxtb -replace -parameters { -tb_module ORCA  }


