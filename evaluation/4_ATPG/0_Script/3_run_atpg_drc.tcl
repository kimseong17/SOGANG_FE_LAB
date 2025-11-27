set_drc -allow_unstable_set_resets 
set_drc -clock -dynamic -nodisturb_clock_grouping
#set_drc -nodslave_remodel
#set_drc -noshadows

echo $scan_comp

##if scan compresssion mode, read compress_spf
if {$scan_comp == "1" } {
run_drc $compress_spf
} else {
run_drc $internal_spf
}


