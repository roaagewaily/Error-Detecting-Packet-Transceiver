# Run from Project/run after synthesis :  pt_shell -f ../sta/pt.tcl | tee ../sta/pt.log
set design       "Transceiver"
set netlist_file "../output/${design}.v"
set cons_file    "../output/${design}.sdc"
set LIB_PATH     "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
set rpt          "../report/pt"

sh rm -rf $rpt
sh mkdir -p $rpt

# Every 3 elements: {Corner_Tag  DB_Filename  Operating_Condition}
set corners {
    SS_corner  NangateOpenCellLibrary_ss0p95vn40c.db  worst_low
    TT_corner  NangateOpenCellLibrary_tt1p1v25c.db    typical
    FF_corner  NangateOpenCellLibrary_ff1p25v0c.db    fast
}

set summary [open $rpt/summary.rpt w]
puts $summary "Corner  Setup_WNS(ns)  Hold_WNS(ns)"

foreach {tag db_file op_cond} $corners {
    catch {remove_design -all}   ;# nothing is loaded on the first pass

    set search_path [list . $LIB_PATH]
    set link_path   [list * $db_file]

    read_verilog $netlist_file
    current_design $design
    link_design

    set_operating_conditions $op_cond
    read_sdc $cons_file
    update_timing

    check_timing -verbose   > $rpt/${design}_${tag}_check_timing.rpt
    report_analysis_coverage > $rpt/${design}_${tag}_coverage.rpt
    report_timing -delay_type max -max_paths 10 > $rpt/${design}_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 10 > $rpt/${design}_${tag}_hold.rpt
    report_constraint -all_violators > $rpt/${design}_${tag}_violations.rpt

    set setup [get_attribute [get_timing_paths -delay_type max] slack]
    set hold  [get_attribute [get_timing_paths -delay_type min] slack]
    puts $summary "$tag  $setup  $hold"
}

close $summary
exit
