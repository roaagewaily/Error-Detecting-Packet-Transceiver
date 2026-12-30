# PnR step 1: create the Milkyway library and load the design.
# Run from the run folder:  icc_shell -f ../scripts/01_setup.tcl | tee ../report/01_setup.log
set design Transceiver
set sc_dir   /home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12

#Timing library -> startung with TT cause it has the smallest passing setup slack (0.010 ns)
#(typical corner; the fast corner for hold is added in a later step)
set_app_var search_path    ". $sc_dir/lib/Front_End/Liberty/NLDM"
set_app_var target_library "NangateOpenCellLibrary_tt1p1v25c.db"
set_app_var link_library   "* NangateOpenCellLibrary_tt1p1v25c.db"

#Power net names
set_app_var mw_logic1_net VDD
set_app_var mw_logic0_net VSS

#Design library = metal rules (.tf) + cell shapes (mdb)
set mwlib ${design}_mw
sh rm -rf $mwlib
create_mw_lib $mwlib -technology $sc_dir/tech/techfile/milkyway/FreePDK45_10m.tf -mw_reference_library $sc_dir/lib/Back_End/mdb
open_mw_lib $mwlib

#Wire resistance and capacitance (TLU+)
set tlupmax "$sc_dir/tech/rcxt/FreePDK45_10m_Cmax.tlup"
set tlupmin "$sc_dir/tech/rcxt/FreePDK45_10m_Cmin.tlup"
set tech2itf "$sc_dir/tech/rcxt/FreePDK45_10m.map"
set_tlu_plus_files -max_tluplus $tlupmax -min_tluplus $tlupmin -tech2itf_map $tech2itf

#Netlist, power connections, constraints
import_designs ../input/${design}.v -format verilog -top $design -cel $design
current_design $design
link
derive_pg_connection -power_net VDD -power_pin VDD -ground_net VSS -ground_pin VSS
read_sdc ../input/${design}.sdc

#Checks
check_library > ../report/01_check_library.rpt
check_timing  > ../report/01_check_timing.rpt
report_area   > ../report/01_area.rpt
report_timing -significant_digits 4 > ../report/01_timing.rpt

save_mw_cel -as ${design}_setup
echo "Setup_done cells: [sizeof_collection [get_cells -hierarchical -filter {is_hierarchical==false}]]"
exit
