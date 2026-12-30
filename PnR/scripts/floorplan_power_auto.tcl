############### Test: automatic power grid, with small-chip numbers ####################
# Works on a copy of the library (Transceiver_auto_mw), so the manual version is not touched
set design Transceiver
set sc_dir "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"
set_app_var search_path "$sc_dir/lib/Front_End/Liberty/NLDM"
set_app_var link_library "* NangateOpenCellLibrary_tt1p1v25c.db"
set_app_var target_library "NangateOpenCellLibrary_tt1p1v25c.db"

open_mw_lib ${design}_auto_mw
open_mw_cel ${design}_setup

# Wire data (must be loaded again every time a saved design is opened)
set tlupmax "$sc_dir/tech/rcxt/FreePDK45_10m_Cmax.tlup"
set tlupmin "$sc_dir/tech/rcxt/FreePDK45_10m_Cmin.tlup"
set tech2itf "$sc_dir/tech/rcxt/FreePDK45_10m.map"
set_tlu_plus_files -max_tluplus $tlupmax -min_tluplus $tlupmin -tech2itf_map $tech2itf

############### FloorPlan ####################
# 0.7 : same utilization as the manual version, core 19.76 x 19.6 um
# 5   : border. The ring needs only 3 gaps x 0.5 + 2 wires x 0.5 = 2.5, so this can be reduced later
create_floorplan -core_utilization 0.7 \
    -start_first_row -flip_first_row \
    -left_io2core 2.5 -bottom_io2core 2.5 -right_io2core 2.5 -top_io2core 2.5
save_mw_cel -as ${design}_2_fp

############### Power Network ####################
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS

# Ring : metal5 horizontal, metal6 vertical
# Width 0.5 : real current = 0.25 mW / 1.1 V = 0.23 mA, rough rule 1 um per 1 mA, so about 2 times enough
# Gaps 0.5 : smaller than the lab's 0.8, because the lab uses metal9 and metal10, which need bigger gaps
set_fp_rail_constraints -set_ring -nets {VDD VSS} \
    -horizontal_ring_layer { metal5 } \
    -vertical_ring_layer { metal6 } \
    -ring_spacing 0.5 -ring_width 0.5 -ring_offset 0.5 -extend_strap core_ring

# Straps : 1 to 2, because the core is only about 20 um wide (lab: 20 to 128)
# Horizontal straps on metal7, not metal5 : a metal5 strap can sit over a cell row and block its vias
set_fp_rail_constraints -add_layer -layer metal7 -direction horizontal -max_strap 2 -min_strap 1 -min_width 0.5 -spacing minimum
set_fp_rail_constraints -add_layer -layer metal6 -direction vertical   -max_strap 2 -min_strap 1 -min_width 0.5 -spacing minimum

# Power entry : middle of each side. Chip = 19.76 + 2 x 5 = 29.76 wide, 19.6 + 2 x 5 = 29.6 high
create_fp_virtual_pad -net VDD -point {0 12.3}
create_fp_virtual_pad -net VDD -point {24.76 12.3}
create_fp_virtual_pad -net VSS -point {12.38 0}
create_fp_virtual_pad -net VSS -point {12.38 24.6}

# 22 mV : 2% of 1.1 V (same as lab).  1 mW : synthesis power 0.25 mW, x 4 for safety
synthesize_fp_rail -nets {VDD VSS} -synthesize_power_plan -target_voltage_drop 22 -voltage_supply 1.1 -power_budget 1
commit_fp_rail

# metal6 : connect the cell rows (metal1) up to the metal6 straps (same as lab)
set_preroute_drc_strategy -max_layer metal6
preroute_standard_cells -fill_empty_rows -remove_floating_pieces
analyze_fp_rail -nets {VDD VSS} -power_budget 1 -voltage_supply 1.1
create_fp_placement -incremental all

# 30 : distance between tap cells in um (same as lab)
add_tap_cell_array -master TAP -distance 30 -pattern stagger_every_other_row
derive_pg_connection -power_net VDD -ground_net VSS -power_pin VDD -ground_pin VSS
save_mw_cel -as ${design}_3_power
