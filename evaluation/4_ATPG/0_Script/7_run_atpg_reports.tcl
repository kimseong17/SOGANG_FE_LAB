report_faults -summary      > ./4_Report/${ver}/${DESIGN_NAME}_sa_faults.tmax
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
report_compressors -all -verbose > ./4_Report/${ver}/${DESIGN_NAME}_stuck_compressors.rpt

set_faults -au_credit 1
set_faults -ax_credit 1

report_settings
report_summaries patterns faults memory_usage cpu_usage
