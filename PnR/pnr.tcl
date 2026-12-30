file mkdir ../report ../output

############### Design Setup ####################

set design Transceiver
set sc_dir "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"
set_app_var search_path "$sc_dir/lib/Front_End/Liberty/NLDM"
set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"
set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"

create_mw_lib ./../${design} \
    -technology $sc_dir/tech/techfile/milkyway/FreePDK45_10m.tf \
    -mw_reference_library $sc_dir/lib/Back_End/mdb \
    -open

set tlupmax "$sc_dir/tech/rcxt/FreePDK45_10m_Cmax.tlup"
set tlupmin "$sc_dir/tech/rcxt/FreePDK45_10m_Cmin.tlup"
set tech2itf "$sc_dir/tech/rcxt/FreePDK45_10m.map"
set_tlu_plus_files -max_tluplus $tlupmax -min_tluplus $tlupmin -tech2itf_map $tech2itf

import_designs ../../output/${design}.v -format verilog -top ${design} -cel ${design}
#source ../../cons/cons.tcl

read_sdc ../../output/${design}.sdc

check_timing
report_clock


set_propagated_clock [get_clocks clk]
save_mw_cel -as ${design}_1_imported

############### FloorPlan ####################

create_floorplan -core_utilization 0.25 \
    -start_first_row -flip_first_row \
    -left_io2core 12.4 -bottom_io2core 12.4 -right_io2core 12.4 -top_io2core 12.4
save_mw_cel -as ${design}_2_fp

############### Power Network ####################

derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

set_fp_rail_constraints -set_ring -nets {VDD VSS} \
    -horizontal_ring_layer { metal7 metal9 } \
    -vertical_ring_layer { metal8 metal10 } \
    -ring_spacing 0.8 -ring_width 5 -ring_offset 0.8 -extend_strap core_ring

set_fp_rail_constraints -add_layer -layer metal10 -direction vertical   -max_strap 128 -min_strap 20 -min_width 2.5 -spacing minimum
set_fp_rail_constraints -add_layer -layer metal9  -direction horizontal -max_strap 128 -min_strap 20 -min_width 2.5 -spacing minimum
set_fp_rail_constraints -add_layer -layer metal8  -direction vertical   -max_strap 128 -min_strap 20 -min_width 2.5 -spacing minimum
set_fp_rail_constraints -add_layer -layer metal7  -direction horizontal -max_strap 128 -min_strap 20 -min_width 2.5 -spacing minimum
set_fp_rail_constraints -add_layer -layer metal6  -direction vertical   -max_strap 128 -min_strap 20 -min_width 2.5 -spacing minimum

create_fp_virtual_pad -net VSS -point {77.1665 387.6000}
create_fp_virtual_pad -net VSS -point {0.6745 376.4420}
create_fp_virtual_pad -net VSS -point {408.1495 371.0450}
create_fp_virtual_pad -net VSS -point {-0.6745 263.1045}
create_fp_virtual_pad -net VSS -point {0.0000 30.3580}
create_fp_virtual_pad -net VSS -point {325.1700 0.0000}
create_fp_virtual_pad -net VSS -point {232.7465 -1.3490}
create_fp_virtual_pad -net VSS -point {222.6270 406.8000}
create_fp_virtual_pad -net VDD -point {0.6745 204.4120}
create_fp_virtual_pad -net VDD -point {0.0000 87.7015}
create_fp_virtual_pad -net VDD -point {407.4745 319.7730}
create_fp_virtual_pad -net VDD -point {380.4895 -1.3490}
create_fp_virtual_pad -net VDD -point {60.7165 -2.0240}
create_fp_virtual_pad -net VDD -point {175.4030 406.1255}

synthesize_fp_rail -nets {VDD VSS} -synthesize_power_plan -target_voltage_drop 22 -voltage_supply 1.1 -power_budget 500
commit_fp_rail
set_preroute_drc_strategy -max_layer metal6
preroute_standard_cells -fill_empty_rows -remove_floating_pieces
analyze_fp_rail -nets {VDD VSS} -power_budget 500 -voltage_supply 1.1
create_fp_placement -incremental all
add_tap_cell_array -master TAP -distance 30 -pattern stagger_every_other_row
save_mw_cel -as ${design}_3_power

############### Placement ####################

report_ignored_layers
check_physical_design -stage pre_place_opt
check_physical_constraints

place_opt
psynopt
check_legality
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS
save_mw_cel -as ${design}_4_placed

############### CTS ####################


check_physical_design -stage pre_clock_opt
check_clock_tree
report_clock_tree

set_driving_cell -lib_cell BUF_X16 -pin Z [get_ports clk]
set_clock_tree_options -clock_trees clk -target_early_delay 0.1 -target_skew 0.5 -max_capacitance 300 -max_fanout 10 -max_transition 0.3
set_clock_tree_options -clock_trees clk -buffer_relocation true -buffer_sizing true -gate_relocation true -gate_sizing true
set_clock_tree_references -references [get_lib_cells */CLKBUF*]

### Set Clock Physical Constraints
## Clock Non-Default Ruls (NDR) - Set it to be double width and double spacing 
define_routing_rule my_route_rule -widths {metal3 0.14 metal4 0.28 metal5 0.28} -spacings {metal3 0.14 metal4 0.28 metal5 0.28}
set_clock_tree_options -clock_trees clk -routing_rule my_route_rule -layer_list "metal3 metal4 metal5"

## To avoid NDR at clock sinks
set_clock_tree_options -use_default_routing_for_sinks 1

report_clock_tree -settings

## Clock Tree : Synhtesis, Optimization, and Routing

## 1- CTS: Builds balanced CLKBUF tree & propagates clock delays
clock_opt -only_cts -no_clock_route

report_design_physical -utilization
report_clock_tree -summary
report_clock_timing -type summary
report_timing
report_timing -delay_type min
report_constraints -all_violators -max_delay -min_delay

## 2- CTO: Optimizes data-path setup/hold around real clock skew
clock_opt -only_psyn -no_clock_route

## 3- Clock Tree Routing: Detail-routes all clock nets using my_route_rule (NDR)
route_group -all_clock_nets

# DEFINING POWER/GROUND NETS AND PINS	
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

save_mw_cel -as ${design}_5_cts

############### Routing ####################

## Before starting to route, you should add spare cells
insert_spare_cells -lib_cell {NOR2_X4 NAND2_X4} -num_instances 20 -cell_name SPARE_PREFIX_NAME -tie

check_physical_design -stage pre_route_opt
check_routeability

set_delay_calculation_options -arnoldi_effort low
set_route_options -groute_timing_driven true -groute_incremental true -track_assign_timing_driven true -same_net_notch check_and_fix
set_si_options -route_xtalk_prevention true -delta_delay true -min_delta_delay true -static_noise true -timing_window true

## To Consider Hold Fix
set_fix_hold [all_clocks]
set_prefer -min [get_lib_cells "*/BUF_X2 */BUF_X1"]
set_fix_hold_options -preferred_buffer


route_opt
psynopt -only_hold_time -congestion
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS
save_mw_cel -as ${design}_6_routed

############### Finishing ####################

insert_stdcell_filler -cell_without_metal {FILLCELL_X32 FILLCELL_X16 FILLCELL_X8 FILLCELL_X4 FILLCELL_X2 FILLCELL_X1} -connect_to_power VDD -connect_to_ground VSS
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS
route_zrt_eco -open_net_driven true
insert_zrt_redundant_vias

verify_zrt_route
route_zrt_detail -incremental true -initial_drc_from_input true

verify_lvs -ignore_floating_port -ignore_floating_net -check_open_locator -check_short_locator
verify_pg_nets
check_legality -verbose
#legalize_placement

report_timing -delay_type max -max_paths 10 > ./report/pnr_timing_setup.rpt
report_timing -delay_type min -max_paths 10 > ./report/pnr_timing_hold.rpt
report_qor > ./report/pnr_qor.rpt
report_design -physical > ./report/pnr_physical.rpt
report_congestion > ./report/pnr_congestion.rpt
save_mw_cel -as ${design}_7_signoff_final

set_write_stream_options -map_layer $sc_dir/tech/strmout/FreePDK45_10m_gdsout.map -output_filling fill -child_depth 20 -output_outdated_fill -output_pin {text geometry}
write_stream -lib $design -format gds -cells $design ./output/${design}.gds

define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri true
set verilogout_equation false
write_verilog -pg -no_physical_only_cells ./output/${design}_icc.v
write_verilog -no_physical_only_cells ./output/${design}_icc_nopg.v
extract_rc
write_parasitics -output ./output/${design}.spef

close_mw_cel
close_mw_lib
