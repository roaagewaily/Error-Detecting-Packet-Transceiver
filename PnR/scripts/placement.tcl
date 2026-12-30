############### Open the saved power step ####################
set design Transceiver
set sc_dir "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"
set_app_var search_path "$sc_dir/lib/Front_End/Liberty/NLDM"

# 4 libraries, one for each corner (lab: one)
set tt   "NangateOpenCellLibrary_tt1p1v25c"
set ss40 "NangateOpenCellLibrary_ss0p95vn40c"
set ff40 "NangateOpenCellLibrary_ff1p25vn40c"
set ff0  "NangateOpenCellLibrary_ff1p25v0c"
set_app_var link_library   "* $tt.db $ss40.db $ff40.db $ff0.db"
set_app_var target_library "$tt.db $ss40.db $ff40.db $ff0.db"

open_mw_lib ${design}_auto_mw
open_mw_cel ${design}_3_power

set tlupmax "$sc_dir/tech/rcxt/FreePDK45_10m_Cmax.tlup"
set tlupmin "$sc_dir/tech/rcxt/FreePDK45_10m_Cmin.tlup"
set tech2itf "$sc_dir/tech/rcxt/FreePDK45_10m.map"

############### Corners ####################
# One scenario = one corner : constraints + library + wire data
# Setup is checked at the slow corners, with the largest wire capacitance (Cmax)
# TT 25C has the smallest setup slack before layout (0.010 ns), SS -40C is next (0.082 ns)
create_scenario setup_tt
read_sdc ../input/${design}.sdc
set_operating_conditions typical -library $tt
set_tlu_plus_files -max_tluplus $tlupmax -min_tluplus $tlupmin -tech2itf_map $tech2itf
set_scenario_options -scenarios setup_tt -setup true -hold false

create_scenario setup_ss40
read_sdc ../input/${design}.sdc
set_operating_conditions worst_low -library $ss40
set_tlu_plus_files -max_tluplus $tlupmax -min_tluplus $tlupmin -tech2itf_map $tech2itf
set_scenario_options -scenarios setup_ss40 -setup true -hold false

# Hold is checked at the fast corners, with the smallest wire capacitance (Cmin)
create_scenario hold_ff40
read_sdc ../input/${design}.sdc
set_operating_conditions low_temp -library $ff40
set_tlu_plus_files -max_tluplus $tlupmin -min_tluplus $tlupmin -tech2itf_map $tech2itf
set_scenario_options -scenarios hold_ff40 -setup false -hold true

create_scenario hold_ff0
read_sdc ../input/${design}.sdc
set_operating_conditions fast -library $ff0
set_tlu_plus_files -max_tluplus $tlupmin -min_tluplus $tlupmin -tech2itf_map $tech2itf
set_scenario_options -scenarios hold_ff0 -setup false -hold true

set_active_scenarios {setup_tt setup_ss40 hold_ff40 hold_ff0}
report_scenarios

############### Placement ####################
# Same as lab
report_ignored_layers
check_physical_design -stage pre_place_opt
check_physical_constraints

place_opt
psynopt
check_legality
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS
save_mw_cel -as ${design}_4_placed

############### Reports ####################
report_timing -scenarios {setup_tt setup_ss40} -delay_type max > ../report/04_setup.rpt
report_timing -scenarios {hold_ff40 hold_ff0}  -delay_type min > ../report/04_hold.rpt
report_congestion                   > ../report/04_congestion.rpt
report_design_physical -utilization > ../report/04_utilization.rpt
report_qor                          > ../report/04_qor.rpt
