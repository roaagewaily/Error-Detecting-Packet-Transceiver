set design Transceiver

set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"
set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"

sh rm -rf work
sh mkdir -p work
define_design_lib work -path ./work


analyze -library work -format sverilog "/home/ahesham/Desktop/Project/RTL/${design}.v"

elaborate $design -lib work
current_design $design
link
check_design
source ../cons/cons.tcl
check_timing
report_clock
 

#report_lib NangateOpenCellLibrary_ss0p95vn40c
report_design

compile_ultra
#compile_ultra -gate_clock

sh rm -rf ../report
sh mkdir -p ../report

sh rm -rf ../output
sh mkdir -p ../output

report_area > ../report/synth_area.rpt
report_cell > ../report/synth_cells.rpt
report_qor  > ../report/synth_qor.rpt
report_resources > ../report/synth_resources.rpt
report_timing -max_paths 10 > ../report/synth_timing.rpt 
report_timing -delay_type min > ../report/synth_timing_hold.rpt
report_constraint -all_violators > ../report/synth_violations.rpt
#report_timing -significant_digits 4 > ../report/synth_timing_4digit.rpt
#report_power         > ../report/pwr_clk_gating.rpt
report_power         > ../report/pwr_no_clk_gating.rpt
#report_clock_gating > ../report/synth_clk_gating.rpt
 
write_sdc  ../output/${design}.sdc 

define_name_rules  no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri	 true
set verilogout_equation  false

write -hierarchy -format verilog -output ../output/${design}.v 
write -f ddc -hierarchy -output ../output/${design}.ddc   
write_sdf ../output/${design}.sdf

#gui_start
#exit
