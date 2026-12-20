

# ---------------------------------------------------------------
# --------------- Setting some variables ------------------------
# ---------------------------------------------------------------


set DESIGN $env(CIRCUIT)
set ROOT_DIR $env(ROOT)
set freq_mhz $env(FREQ_MHZ)
set CORNER $env(OP_CORNER)
set NODE $env(TECH)
set DATASET $env(DATASET)
set P $env(P)

# ---------------------------------------------------------------
# ------------ Setting paths from archivers ---------------------
# ---------------------------------------------------------------

source ${ROOT_DIR}/ASIC_flow/logic_synthesis/inputs/setup22nm.tcl


# Set the paths to search the HDL files
set_db init_hdl_search_path { \
    ${ROOT_DIR}/HDLs/ASIC/src/comon     \
    ${ROOT_DIR}/HDLs/ASIC/src/${DATASET}     \
}


# Set the paths to search the libs and LEF files
set_db init_lib_search_path $LIB_LEF_PATH

# Set the path to search SDC files
set SDC_SEARCH_PATH         ${ROOT_DIR}/ASIC_flow/logic_synthesis/inputs/

# Set the path to save the reports and deliverables
set REPORTS_PATH            ${ROOT_DIR}/ASIC_flow/logic_synthesis/outputs/reports/
set DELIVERABLES_PATH       ${ROOT_DIR}/ASIC_flow/logic_synthesis/outputs/deliverables/


# ---------------------------------------------------------------
# ------------ Setting and load the archivers -------------------
# ---------------------------------------------------------------

# Load the TLEF and LEF files
lappend LEFS <path and name of CHVs memory lef file>
lappend LEFS <path and name of INDEX memory lef file>

lappend LIBS_TYPICAL <path and name of CHVs memory library file to typical-typical 0.8V 25C>
lappend LIBS_TYPICAL <path and name of INDEX memory library file to typical-typical 0.8V 25C>

lappend LIBS_SLOW <path and name of CHVs memory library file to slow-slow 0.72V 125C>
lappend LIBS_SLOW <path and name of INDEX memory library file to slow-slow 0.72V 125C>

lappend LIBS_FAST <path and name of CHVs memory library file to fast-fast 0.88V 0C>
lappend LIBS_FAST <path and name of INDEX memory library file to fast-fast 0.88V 0C>

# Load the standard cells libraries : STD, MB, IO
switch -- $CORNER {

    "slow" {
        read_libs $LIBS_SLOW
    }

    "fast" {
        read_libs $LIBS_FAST
    }

    "typical" {
        read_libs $LIBS_TYPICAL
    }

    default {
        puts "\n\n ERROR: The specified corner '$CORNER' is not valid.\n"
        exit
    }
}



read_physical -lefs $LEFS
if {$NODE == 45} {
  set_db qrc_tech_file  $QRC
} else {
  set_db cap_table_file  $QRC
}

read_hdl -language vhdl ${ROOT_DIR}/src/comon/HVBits.vhd
read_hdl -language vhdl ${ROOT_DIR}/src/comon/Util_pkg.vhd
read_hdl -language sv   ${ROOT_DIR}/src/comon/sram_INDEXES_wrapper.sv
read_hdl -language sv   ${ROOT_DIR}/src/${DATASET}/sram_${DATASET}_wrapper.sv
read_hdl -language vhdl ${ROOT_DIR}/src/${DATASET}/BitEncoder.vhd
read_hdl -language vhdl ${ROOT_DIR}/src/${DATASET}/Encoder.vhd
read_hdl -language vhdl ${ROOT_DIR}/src/${DATASET}/HyperInference.vhd


# ---------------------------------------------------------------
# ------ Elabore the design and defines constraints -------------
# ---------------------------------------------------------------

# Enable clock gating cells insertion
set_db insert_clock_gating true

# Elaborate the design
elaborate HyperInference -parameters $P

# Read VCD from RTL simulation
read_vcd ${ROOT_DIR}/../../work/VCD_${DATASET}_P${P}.vcd
report_sdb_annotation
report_sdb_annotation > "${REPORTS_PATH}${DATASET}/${freq_mhz}/P_${P}/${CORNER}/${DESIGN}_vcd_reading.rpt"


set_db design:[get_db current_design] .clock_gating_hierarchical true
set_db use_multibit_cells true
set_db merge_non_scan_to_scan_flops true
set_db multibit_mapping_effort_level high
set_db design_power_effort high 

check_design > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_check_design.rpt"
check_design -unresolved > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_unresolved.rpt"

# Read constraints SDC files
read_sdc "${SDC_SEARCH_PATH}constraints.sdc"
report_timing -lint > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_constraints_summary.rpt"

# Defines the instances that could not ungroup (memories)
set_db hinst:HyperInference_PARALLEL${P}/CLASS_HVS .ungroup_ok false
set_db hinst:HyperInference_PARALLEL${P}/CLASS_HVS .preserve true
set_db hinst:HyperInference_PARALLEL${P}/HV_ENCODER/INDEXES .ungroup_ok false
set_db hinst:HyperInference_PARALLEL${P}/HV_ENCODER/INDEXES .preserve true


# Set the effort in the synthesis stages
set_db syn_generic_effort        high
set_db syn_map_effort            high
set_db syn_opt_effort            extreme

set_db design_power_effort       high
set_db optimize_constant_0_flops true
set_db optimize_constant_1_flops true


# ---------------------------------------------------------------
# ----------------------- Synthesizes ---------------------------
# ---------------------------------------------------------------

syn_gen
syn_map 
syn_opt
syn_opt -incremental   

# ---------------------------------------------------------------
# ------------------- Save the archives -------------------------
# ---------------------------------------------------------------

# Deliverables
write_hdl > "${DELIVERABLES_PATH}/${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}.v"
write_sdf > "${DELIVERABLES_PATH}/${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}.sdf"
write_saif > "${DELIVERABLES_PATH}/${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}.saif"

# Reports
report_timing > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_timing.rpt"
report_area > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_area.rpt"
report_area -normalize_with_gate $NAND2X1_NAME > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_EG.rpt"
report_area -detail > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_area_detail.rpt"
report_power -unit uW > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_power.rpt"
report_gates > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_gates.rpt"
report_hierarchy > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_hierarchy.rpt"
report_clock_gates > "${REPORTS_PATH}${DATASET}/${freq_mhz}MHZ/P_${P}/${CORNER}/${DESIGN}_clock_gates.rpt"

report_timing