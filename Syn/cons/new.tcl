# Replace 'compile -map_effort medium' in your run script with:
set_max_area 0

# Step 1: Clean baseline at 0.8 ns
create_clock -name clk -period 0.8 -waveform {0 0.4} [get_ports clk]
compile_ultra

# Step 2: Tighten to 0.65 ns
set CLK_PERIOD 0.65
create_clock -name clk -period $CLK_PERIOD -waveform [list 0 [expr $CLK_PERIOD / 2.0]] [get_ports clk]
set_input_delay  -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set_output_delay -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [all_outputs]
compile_ultra -incremental

# Step 3: Push to target limit (e.g., 0.55 ns or 0.60 ns)
set CLK_PERIOD 0.55
create_clock -name clk -period $CLK_PERIOD -waveform [list 0 [expr $CLK_PERIOD / 2.0]] [get_ports clk]
set_input_delay  -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set_output_delay -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [all_outputs]
compile_ultra -incremental

# Optional: Recover excess power at max frequency without losing timing
set_max_leakage_power 0.0
set_max_dynamic_power 0.0
compile_ultra -incremental

set design Transceiver

set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"
set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"

sh rm -rf work
sh mkdir -p work
define_design_lib work -path ./work


analyze -library work -format sverilog "/home/ahesham/Desktop/ASIC_project/Error-Detecting-Packet-Transceiver/RTL/${design}.v"

elaborate $design -lib work
current_design 
check_design

#create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]
#set_input_delay -max 2 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
#set_output_delay -max 2 -clock [get_clocks clk] [all_outputs]
#set_clock_uncertainty 0.35 [get_clocks]
#set_max_area 0

report_clock
check_timing 

report_lib NangateOpenCellLibrary_ss0p95vn40c
report_design

source ../cons/cons.tcl

create_clock -name clk -period 0.8 -waveform {0 0.4} [get_ports clk]
compile_ultra

# Step 2: Tighten to 0.65 ns
set CLK_PERIOD 0.65
create_clock -name clk -period $CLK_PERIOD -waveform [list 0 [expr $CLK_PERIOD / 2.0]] [get_ports clk]
set_input_delay  -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set_output_delay -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [all_outputs]
compile_ultra -incremental

# Step 3: Push to target limit (e.g., 0.55 ns or 0.60 ns)
set CLK_PERIOD 0.55
create_clock -name clk -period $CLK_PERIOD -waveform [list 0 [expr $CLK_PERIOD / 2.0]] [get_ports clk]
set_input_delay  -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set_output_delay -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [all_outputs]
compile_ultra -incremental

# Optional: Recover excess power at max frequency without losing timing
set_max_leakage_power 0.0
set_max_dynamic_power 0.0
compile_ultra -incremental


#source ./cons/cons.tcl


link
compile -map_effort medium
#compile -gate_clock -map_effort medium

sh rm -rf ../report    
#sh lw ana 3ayza a call linux command w ana fat7a design compiler

sh mkdir -p ../report

sh rm -rf ../output
sh mkdir -p ../output

report_area > ../report/synth_area.rpt
report_cell > ../report/synth_cells.rpt
report_qor  > ../report/synth_qor.rpt
report_resources > ../report/synth_resources.rpt
report_timing -max_paths 10 > ../report/synth_timing.rpt 
report_timing -delay_type min > ../report/synth_timing_hold.rpt
report_power > ../report/synth_power.rpt
report_constraint -all_violators > ../report/synth_violations.rpt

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



set design Transceiver
set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"
set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"

sh rm -rf work
sh mkdir -p work
define_design_lib work -path ./work

analyze -library work -format sverilog "/home/ahesham/Desktop/ASIC_project/Error-Detecting-Packet-Transceiver/RTL/${design}.v"
elaborate $design -library work
current_design $design
link
check_design

source ../cons/cons.tcl

# Step 1: Baseline compile
compile_ultra

# Step 2: Optional incremental tightening (keep only if WNS/DRC stay clean)
foreach period {0.65 0.55} {
    create_clock -name clk -period $period -waveform [list 0 [expr {$period / 2.0}]] [get_ports clk]
    set non_clk_inputs [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
    set_input_delay  -max [expr {$period * 0.25}] -clock [get_clocks clk] $non_clk_inputs
    set_output_delay -max [expr {$period * 0.25}] -clock [get_clocks clk] [all_outputs]
    compile_ultra -incremental
}

# Do NOT follow with `compile -map_effort medium`
report_qor > ../report/synth_qor.rpt
report_timing -max_paths 10 > ../report/synth_timing.rpt
report_timing -delay_type min > ../report/synth_timing_hold.rpt
report_power > ../report/synth_power.rpt
report_constraint -all_violators > ../report/synth_violations.rpt





# =========================================================================
# 1. Clock Definition & Protection (0.8 ns = 1.25 GHz)
# =========================================================================
#create_clock -name clk -period 0.7 -waveform {0 0.35} [get_ports clk]

set_dont_touch_network [get_clocks clk]
set_clock_uncertainty -setup 0.04 [get_clocks clk]
set_clock_uncertainty -hold  0.02 [get_clocks clk]
set_clock_transition 0.05 [get_clocks clk]
set_fix_hold [get_clocks clk]

# =========================================================================
# 2. Asynchronous Reset Exclusion (Update 'rst_n' to match your port name)
# =========================================================================
set_dont_touch_network [get_ports rst_n]
set_false_path -from [get_ports rst_n]

# =========================================================================
# 3. Input & Output Delays (25% max / 5% min of 0.8 ns clock period)
# =========================================================================
#set_input_delay  -max 0.20 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
#set_input_delay  -min 0.04 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]

#set_output_delay -max 0.20 -clock [get_clocks clk] [all_outputs]
#set_output_delay -min 0.04 -clock [get_clocks clk] [all_outputs]

# =========================================================================
# 4. Environmental, Wireload & DRC Constraints (Nangate 45nm: ns & fF)
# =========================================================================
set auto_wire_load_selection true

# Model realistic input driver using Nangate BUF_X2
set_driving_cell -lib_cell BUF_X2 -pin Z [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]

# Model realistic output load (~4x BUF_X1 input pin capacitance in fF)
set_load [expr [load_of NangateOpenCellLibrary_ss0p95vn40c/BUF_X1/A] * 4] [all_outputs]

# Design Rule Constraints (Nangate 45nm reasonable limits)
set_max_transition 0.15 [current_design]
set_max_fanout 16 [current_design]
set_max_area 0
