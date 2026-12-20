#-----------------------------------------------------------------------------
# Initial configurations
#-----------------------------------------------------------------------------

#-----------------------------------------------------------------------------
# (!) same as $DESIGNS.tcl (!) Main Custom Variables Design Dependent (set local)
#-----------------------------------------------------------------------------
set PROJECT_DIR $env(PROJECT_DIR)
set TECH_DIR $env(TECH_DIR)
set CMOS_DIR $env(CMOS_DIR)
set DESIGNS $env(DESIGNS)
set HDL_NAME $env(HDL_NAME)
set freq_mhz $env(FREQ_MHZ)

#-----------------------------------------------------------------------------
# (!) same as $DESIGNS.tcl (!) MAIN Custom Variables to be used in SDC (constraints file)
#-----------------------------------------------------------------------------
set MAIN_CLOCK_NAME clk
set MAIN_RST_NAME rst
set NET_ZERO VSS ;# power net: see the lef file
set NET_ONE VDD ;# power net: see the lef file

#-----------------------------------------------------------------------------
# set tech files to be used in ".view"
#-----------------------------------------------------------------------------
set SLOW_LIST "<paths and names of used libraries, the same of logic synthesis, for slow corner>"

set FAST_LIST "<paths and names of used libraries, the same of logic synthesis, for fast corner>"

set TYP_LIST "<paths and names of used libraries, the same of logic synthesis, for typical corner>"

set SLOW_CAP "<paths and names of captable for slow corner>"

set FAST_CAP "<paths and names of captable for fast corner>"

set TYP_CAP "<paths and names of captable for typical corner>"

set SLOW_QRC "<paths and names of QRC file for slow corner>"

set FAST_QRC "<paths and names of QRC file for fast corner>"

set TYP_QRC"<paths and names of QRC file for typical corner>"

set LEF_INIT { <paths and names of lef files, the same from logic synthesis> }

#-----------------------------------------------------------------------------
# Initiates the design files (netlist, LEFs, timing libraries)
#-----------------------------------------------------------------------------
set_db init_power_nets $NET_ONE
set_db init_ground_nets $NET_ZERO
read_mmmc ../scripts/HyperInference.mmmc.tcl
read_physical -lef $LEF_INIT

#read_netlist ../../logic_synthesis/outputs/deliverables/UCIHAR/200MHZ/P_1/slow/HyperInference.v
#read_netlist ../../logic_synthesis/outputs/deliverables/UCIHAR/200MHZ/P_20/slow/HyperInference.v
read_netlist ../../logic_synthesis/outputs/deliverables/200MHZ/P_256/slow/HyperInference.v



init_design

# p=1
#read_activity_file -scope HyperInference_PARALLEL1 -format saif /home/ciexpert/vinicius.schultz/Documents/Truly_Tiny_HDC_Inference_Architecture/HDLs/HyperInference/synthesis/outputs/deliverables/UCIHAR/200MHZ/P_1/slow/HyperInference.saif
# p=20
#read_activity_file -scope HyperInference_PARALLEL20 -format saif /home/ciexpert/vinicius.schultz/Documents/Truly_Tiny_HDC_Inference_Architecture/HDLs/HyperInference/synthesis/outputs/deliverables/UCIHAR/200MHZ/P_20/slow/HyperInference.saif
# p=256
read_activity_file -scope HyperInference_PARALLEL256 -format saif /home/ciexpert/vinicius.schultz/Documents/Truly_Tiny_HDC_Inference_Architecture/HDLs/HyperInference/synthesis/outputs/deliverables/UCIHAR/200MHZ/P_256/slow/HyperInference.saif

suspend

set_multi_cpu_usage -local_cpu 16

#-----------------------------------------------------------------------------
# Tells Innovus the technology being used
#-----------------------------------------------------------------------------
set_db design_process_node 22
set_db opt_power_effort high
set_db design_power_effort high
set_db power_view analysis_normal_slow_max

#-----------------------------------------------------------------------------
# Connects nets in the design
#-----------------------------------------------------------------------------
connect_global_net $NET_ONE -type pg_pin -pin_base_name $NET_ONE -inst_base_name *
connect_global_net $NET_ZERO -type pg_pin -pin_base_name $NET_ZERO -inst_base_name *
connect_global_net $NET_ONE -type tie_hi
connect_global_net $NET_ZERO -type tie_lo
connect_global_net $NET_ONE -type tie_hi -pin $NET_ONE -inst *
connect_global_net $NET_ZERO -type tie_lo  -pin $NET_ZERO -inst *

connect_global_net VDD -type pgpin -pin VDDPE -verbose
connect_global_net VDD -type pgpin -pin VDDCE -verbose
connect_global_net VSS -type pgpin -pin VSSE  -verbose

#-----------------------------------------------------------------------------
# Specify floorplan
#-----------------------------------------------------------------------------
#-core_size <w h left bottom right top>

# p=1
#create_floorplan -core_size 294 168 6 6 6 6
# p=20
#create_floorplan -core_size 320 168 6 6 6 6
# p=256 (area=59976)
create_floorplan -core_size 390 276 6 6 6 6

suspend

# 0 = left
# 1 = top
# 2 = right
# 3 = bottom


# alinhado no canto inferior direito
create_relative_floorplan \
   -place HV_ENCODER/INDEXES/sram \
   -ref_type core_boundary \
   -horizontal_edge_separate {3 0 3} \
   -vertical_edge_separate {0 0 0} \
   -orient my

create_place_halo \
   -halo_deltas 6 6 10 6 \
   -insts HV_ENCODER/INDEXES/sram    

create_relative_floorplan \
   -place CLASS_HVS/sram \
   -ref_type object \
   -ref HV_ENCODER/INDEXES/sram \
   -horizontal_edge_separate {1 9 3} \
   -vertical_edge_separate {0 0 0} \
   -orient my

create_place_halo \
   -halo_deltas 6 6 10 6 \
   -insts CLASS_HVS/sram


#-----------------------------------------------------------------------------
# Add ring (Power planning) 
#-----------------------------------------------------------------------------
#-----------------------------------------------------------------------------
# Add stripes (Power planning)
#-----------------------------------------------------------------------------

set_db add_rings_skip_shared_inner_ring none
set_db add_rings_avoid_short 1
set_db add_rings_ignore_rows 0
set_db add_rings_extend_over_row 0


gui_deselect -all
add_rings \
    -nets {VSS VDD} \
    -type core_rings \
    -follow core \
    -layer {top M6 bottom M6 left M7 right M7} \
    -width 2 \
    -spacing 1 \
    -offset 0.5 \
    -center 0 \
    -threshold 5 \
    -jog_distance 1

select_obj {HV_ENCODER/INDEXES/sram CLASS_HVS/sram}
add_rings \
    -nets {VDD VSS} \
    -type block_rings \
    -around selected \
    -layer {top M6 bottom M6 left M7 right M7} \
    -width 2 \
    -spacing 1 \
    -offset 0.5 \
    -center 0 \
    -threshold 5 \
    -jog_distance 0 \
    -snap_wire_center_to_grid None


set_db add_stripes_extend_to_closest_target same_dir_stripe
add_stripes -nets {VDD VSS} \
    -layer M5 \
    -direction vertical \
    -width .5 \
    -spacing 0.13 \
    -set_to_set_distance 10 \
    -start_from left \
    -start_offset 7 \
    -stop_offset 1 \
    -over_power_domain 1 \
    -switch_layer_over_obs false \
    -max_same_layer_jog_length 2 \
    -block_ring_top_layer_limit M5 \
    -block_ring_bottom_layer_limit M1 \
    -use_wire_group 0 \
    -snap_wire_center_to_grid grid \
    -merge_stripes_value 20

set_db add_stripes_extend_to_closest_target ring
add_stripes -nets {VDD VSS} \
    -layer M5 \
    -direction vertical \
    -width .5 \
    -spacing 0.13 \
    -set_to_set_distance 10 \
    -start_from left \
    -start_offset 7 \
    -stop_offset 1 \
    -over_power_domain 1 \
    -switch_layer_over_obs false \
    -max_same_layer_jog_length 2 \
    -block_ring_top_layer_limit M5 \
    -block_ring_bottom_layer_limit M1 \
    -use_wire_group 0 \
    -snap_wire_center_to_grid grid \
    -merge_stripes_value 20
    
#-----------------------------------------------------------------------------
# Sroute
#-----------------------------------------------------------------------------
 route_special  -nets { VDD VSS } \
    -connect {core_pin} \
    -layer_change_range { M1(1) M7(7) } \
    -block_pin_target {nearest_target} \
    -core_pin_target {first_after_row_end} \
    -allow_jogging 1 \
    -crossover_via_layer_range { M1(1) AP(8) } \
    -allow_layer_change 1 \
    -target_via_layer_range { M1(1) AP(8) }

set_db add_stripes_extend_to_closest_target same_dir_stripe
gui_deselect -all
add_stripes -nets {VDD VSS} \
    -layer M5 \
    -direction vertical \
    -width .5 \
    -spacing 0.13 \
    -set_to_set_distance 20 \
    -start_from left \
    -start_offset 7 \
    -stop_offset 1 \
    -switch_layer_over_obs false \
    -max_same_layer_jog_length 2 \
    -block_ring_top_layer_limit M5 \
    -block_ring_bottom_layer_limit M1 \
    -use_wire_group 0 \
    -snap_wire_center_to_grid grid \
    -merge_stripes_value 20


set_db assign_pins_edit_in_batch true

edit_pin -fix_overlap 1 -spread_direction clockwise -edge 2 -layer 5 -spread_type side -pin {{class[0]} {class[1]} {class[2]} {class[3]} {class[4]} clk done {feature[0]} {feature[1]} {feature[2]} {feature[3]} {feature[4]} {feature[5]} {feature[6]} {feature[7]} rst {samples_addr[0]} {samples_addr[1]} {samples_addr[2]} {samples_addr[3]} {samples_addr[4]} {samples_addr[5]} {samples_addr[6]} {samples_addr[7]} {samples_addr[8]} {samples_addr[9]} start}

set_db assign_pins_edit_in_batch false


#-----------------------------------------------------------------------------
# Endcaps and Welltaps
#-----------------------------------------------------------------------------
add_endcaps -start_row_cap <left endcap cell name> -end_row_cap <right endcap cell name> -prefix ENDCAP

add_well_taps -cell <tap cell name> -cell_interval 20 -in_row_offset 7 -prefix WELLTAP

#suspend
#-----------------------------------------------------------------------------
# Placement Fillers & Legalization
#-----------------------------------------------------------------------------
set_db place_detail_legalization_inst_gap 2
set_db add_fillers_cells {<list of filler cell names>}
set_db add_fillers_no_single_site_gap true

#-----------------------------------------------------------------------------
# Placement
#-----------------------------------------------------------------------------
place_design

suspend

#-----------------------------------------------------------------------------
# Pre-CTS optimization
#-----------------------------------------------------------------------------
set_db opt_drv_fix_max_cap true
set_db opt_drv_fix_max_tran true
set_db opt_fix_fanout_load false
opt_design -pre_cts

#-----------------------------------------------------------------------------
# Pre-CTS timing verification
#-----------------------------------------------------------------------------
set_db timing_analysis_type best_case_worst_case
time_design -pre_cts

#-----------------------------------------------------------------------------
# CTS - Clock Concurrent Optimization Flow
#-----------------------------------------------------------------------------
set_interactive_constraint_modes [ all_constraint_modes -active ]
reset_ideal_network $MAIN_CLOCK_NAME

set BUFFERS_CTS "<list of clock buffer cell names>"
set_db cts_buffer_cells $BUFFERS_CTS
get_db cts_buffer_cells

set INVERTERS_CTS "<list of clock inverter cell names>"
set_db cts_inverter_cells $INVERTERS_CTS
get_db cts_inverter_cells

set_db [get_db lib_cells CK] .dont_use false;
create_clock_tree_spec -out_file ../deliverables/cts_.spec
clock_opt_design

#-----------------------------------------------------------------------------
# Post-CTS cell verification
#-----------------------------------------------------------------------------
source ../scripts/user_statCCOpt_cui.tcl
user_statCCOpt

#-----------------------------------------------------------------------------
# Extract RC (pre-route after clock tree synthesis)
#-----------------------------------------------------------------------------
set_db extract_rc_engine pre_route
extract_rc

#-----------------------------------------------------------------------------
# Post-CTS timing verification
#-----------------------------------------------------------------------------
set_db timing_analysis_type best_case_worst_case
set_db timing_analysis_clock_propagation_mode sdc_control
time_design -post_cts
time_design -post_cts -hold

#-----------------------------------------------------------------------------
# postCTS optimization
#-----------------------------------------------------------------------------
opt_design -post_cts
opt_design -post_cts -hold

#-----------------------------------------------------------------------------
# Routing
#-----------------------------------------------------------------------------
# graphical or command
route_design

#-----------------------------------------------------------------------------
# Post-route timing verification and Optimization
#-----------------------------------------------------------------------------
set_db timing_analysis_cppr both

set_db timing_analysis_type ocv

opt_design -post_route -setup -hold

set_interactive_constraint_modes {default_emulate_constraint_mode}
set_propagated_clock [all_clocks]

set_db timing_analysis_check_type setup
time_design -post_route
report_timing

set_db timing_analysis_check_type hold
time_design -post_route -hold
report_timing

#-----------------------------------------------------------------------------
# Filler Cells Insertion
#-----------------------------------------------------------------------------
add_fillers

#-----------------------------------------------------------------------------
# REPORTS / Checks
#-----------------------------------------------------------------------------
set_db timing_analysis_check_type setup
report_timing > ../reports/${DESIGNS}_timing_setup.rpt

set_db timing_analysis_check_type hold
report_timing > ../reports/${DESIGNS}_timing_hold.rpt

report_area -detail > ../reports/${DESIGNS}_area.rpt

#Power
report_power -power_unit uW > ../reports/${DESIGNS}_power_report.rpt

#Connectivity
check_connectivity -type all -geometry_connect -ignore_soft_pg_connects -out_file ../reports/${DESIGNS}_connectivity.rpt -error 1000 -warning 50

#DRC
set_db check_drc_report ../reports/${DESIGNS}_drc.rpt
check_drc

#Antenna
check_process_antenna -out_file ../reports/${DESIGNS}_antenna.rpt -error 1000

#Check Placement
check_place ../reports/${DESIGNS}_checkPlace.rpt

#Check Floorplan
check_floorplan -out_file ../reports/${DESIGNS}_FPlan.rpt

#Filler 
check_filler -out_file ../reports/${DESIGNS}_filler.rpt

#Metal Density
check_metal_density -layer {1 2 3 4 5 6} -report ../reports/${DESIGNS}_metaldensity.rpt

#Cut density
check_cut_density -out_file ../reports/${DESIGNS}_cutdensity.rpt

#Power vias
check_power_vias -report ../reports/${DESIGNS}_powervias.rpt

#-----------------------------------------------------------------------------
# Fix DRC violations after routing (some commands maybe optional)
#-----------------------------------------------------------------------------
check_drc

#-----------------------------------------------------------------------------
# Write verilog
#-----------------------------------------------------------------------------
set exclude_list {<list of filler, tap and endcap cell names>}

write_netlist -phys -exclude_insts_of_cells $exclude_list ../deliverables/${DESIGNS}_exclude_phys_layout.v

write_netlist -phys ../deliverables/${DESIGNS}_phys_layout.v

write_netlist ../deliverables/${DESIGNS}_layout.v

#-----------------------------------------------------------------------------
# Write SDF for gate level simulation and VCD creation
#-----------------------------------------------------------------------------
write_sdf -edge check_edge -map_setuphold merge_always -map_recrem merge_always -version 3.0  ../deliverables/${DESIGNS}_layout.sdf

#-----------------------------------------------------------------------------
# Write SDC
#-----------------------------------------------------------------------------
# write_sdc ../constraints/${DESIGNS}_innovus.sdc
gui_fit
delete_markers
set_layer_preference node_blockage -is_visible 0
set_layer_preference node_cell -is_visible 1
write_to_gif layout.gif
write_db ./HyperInference.enc

gui_show
