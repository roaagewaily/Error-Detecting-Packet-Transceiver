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
