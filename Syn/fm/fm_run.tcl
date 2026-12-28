# Run from Project/run after synthesis :  fm_shell -f ../fm/fm_run.tcl | tee ../fm/fm.log
set design Transceiver
set LIB_PATH "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
set SSLIB    "NangateOpenCellLibrary_ss0p95vn40c.db"

set_app_var search_path $LIB_PATH
set synopsys_auto_setup true
set_svf "../output/${design}.svf"
read_db -technology_library [list $SSLIB]

sh mkdir -p ../report/fm

## Reference: RTL (same file list as syn.tcl)
set RTL_FILES [list "/home/ahesham/Desktop/Project/RTL/${design}.v"]
read_sverilog -container r $RTL_FILES
set_top r:/WORK/${design}

## Implementation: synthesized netlist
read_verilog -container i "../output/${design}.v"
set_top i:/WORK/${design}

match
report_unmatched_points > ../report/fm/unmatched_points.rpt

set successful [verify]
if {!$successful} {
    diagnose
    analyze_points -failing
}

report_status         > ../report/fm/formality_verification_result.rpt
report_passing_points > ../report/fm/passing_points.rpt
report_failing_points > ../report/fm/failing_points.rpt
report_aborted_points > ../report/fm/aborted_points.rpt
start_gui
