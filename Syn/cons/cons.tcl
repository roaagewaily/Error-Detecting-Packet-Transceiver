# =========================================================================
# 1. Clock Definition & Protection (0.8 ns = 1.25 GHz)
# =========================================================================
set CLK_PERIOD 0.8
create_clock -name clk -period $CLK_PERIOD -waveform [list 0 [expr $CLK_PERIOD / 2.0]] [get_ports clk]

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
set_input_delay  -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]
set_input_delay  -min [expr $CLK_PERIOD * 0.05] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports {clk rst_n}]]

set_output_delay -max [expr $CLK_PERIOD * 0.25] -clock [get_clocks clk] [all_outputs]
set_output_delay -min [expr $CLK_PERIOD * 0.05] -clock [get_clocks clk] [all_outputs]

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
