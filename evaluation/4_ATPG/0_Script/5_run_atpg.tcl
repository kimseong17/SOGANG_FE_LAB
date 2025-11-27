add_nofaults -module *DECOMPRESSOR.*
add_nofaults -module *COMPRESSOR.*

set_faults -fault_coverage
set_faults -model stuck
set_faults -report collapsed
add_faults -all

set_buses -external_z X
set_simulation -xclock_gives_xout -num_processes 4

#set_atpg -capture_cycles 4 -abort_limit 32  -num_processes 4

set_atpg -num_processes 4
set_atpg -fill adjacent -coverage 98
set_atpg -merge high -decision random -store
set_atpg -power_budget min 
set_atpg -power_effort high

run_atpg -auto_compression

report_settings
report_summaries patterns faults memory_usage cpu_usage
