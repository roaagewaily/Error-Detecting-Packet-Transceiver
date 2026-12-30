# PrimeTime Multi-Corner STA Script for mips_16 (Post-Layout Netlist)

set design       "Transceiver"
set netlist_file "./output/${design}_icc_nopg.v"
set cons_file    "../syn/cons/cons.tcl"
set LIB_PATH     "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

sh rm -rf pt_reports
sh mkdir pt_reports

# Flat list: every 4 elements are {Corner_Tag  DB_Filename  Operating_Condition  SPEF_File}
set corners {
    SS_corner  NangateOpenCellLibrary_ss0p95vn40c.db  worst_low  ./output/mips_16.spef.max
    FF_corner  NangateOpenCellLibrary_ff1p25v0c.db   fast       ./output/mips_16.spef.min
}

foreach {tag db_file op_cond spef_file} $corners {

    # 1. Clear previous corner design and libraries from memory
    remove_design -all

    # 2. Load single-corner Liberty DB
    set search_path    [list . $LIB_PATH]
    set target_library [list $db_file]
    set link_library   [list * $db_file]

    # 3. Read post-P&R gate-level netlist and link
    read_verilog $netlist_file
    current_design $design
    link_design

    # 4. Set corner operating conditions
    set_operating_conditions $op_cond

    # 5. Back-annotate corner-specific post-route RC parasitics
    read_parasitics -format spef $spef_file

    # 6. Apply timing constraints and switch clock to real propagated delays
    source $cons_file
    set_propagated_clock [all_clocks]

    # 7. Audit constraints and generate Setup (max) and Hold (min) reports
    check_timing -verbose > ./pt_reports/${design}_${tag}_check_timing.rpt
    report_timing -delay_type max -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_hold.rpt

}

exit