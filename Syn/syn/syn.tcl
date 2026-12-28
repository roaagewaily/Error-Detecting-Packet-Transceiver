# Run from Project/run :  dc_shell -f ../syn/syn.tcl | tee ../syn/syn.log
set design Transceiver
set GATE   0                 ;# 0 = no clock gating, 1 = clock gating
set tag    [expr {$GATE ? "clk_gating" : "no_clk_gating"}]

set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"
set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"

sh rm -rf work
sh mkdir -p work
# Folders are created first, so nothing deletes the SVF later
sh mkdir -p ../report
sh rm -rf ../output
sh mkdir -p ../output

# Guidance file for Formality
set_svf ../output/${design}.svf

define_design_lib work -path ./work

# Add any other RTL files here, submodules before the top
set RTL_FILES [list "/home/ahesham/Desktop/Project/RTL/${design}.v"]
analyze -library work -format sverilog $RTL_FILES

elaborate $design -lib work
current_design $design
link
check_design
source ../cons/cons.tcl
check_timing
report_clock
report_design

if {$GATE} {
    compile_ultra -gate_clock
} else {
    compile_ultra
}

report_area       > ../report/synth_area_${tag}.rpt
report_cell       > ../report/synth_cells_${tag}.rpt
report_qor        > ../report/synth_qor_${tag}.rpt
report_resources  > ../report/synth_resources_${tag}.rpt
report_timing -max_paths 10    > ../report/synth_timing_${tag}.rpt
report_timing -delay_type min  > ../report/synth_timing_hold_${tag}.rpt
report_constraint -all_violators > ../report/synth_violations_${tag}.rpt
report_power      > ../report/pwr_${tag}.rpt
if {$GATE} { report_clock_gating > ../report/synth_clk_gating.rpt }

write_sdc ../output/${design}.sdc

define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri   true
set verilogout_equation false

write -hierarchy -format verilog -output ../output/${design}.v
write -f ddc -hierarchy -output ../output/${design}.ddc
write_sdf ../output/${design}.sdf

set_svf -off
#gui_start
#exit
