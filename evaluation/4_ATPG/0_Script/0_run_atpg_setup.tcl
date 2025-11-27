sh date

set ver [getenv ver]
set top [getenv top]

#set net_ver [getenv net_ver]
set NET [getenv NET]
set scan_comp [getenv scan_comp]
#set test_point [getenv test_point]
set compress_spf ../3_DFT/2_Output/09_18/scan_comp.spf
set internal_spf ../3_DFT/2_Output/09_18/scan_internal.spf

set_messages -replace -log ./3_Log/09_18/tmax_compress.log -level expert
