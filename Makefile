export ROOT       = $(CURDIR)
export CIRCUIT    ?= HyperInference
export FREQ_MHZ   ?= 200
export TECH       ?= 22
export OP_CORNER  ?= slow
export RTL_DIR    = ${ROOT}/HDLs/ASIC/HyperInference/src
       TESTS_DIR  = ${ROOT}/HDLs/ASIC/HyperInference/sim
export DATASET    ?= UCIHAR
export P          ?= 20

GUI        ?= 0
TB         ?= 0
MUL        ?= 0
GUI        ?= 0
TESTS      ?= 16
FLAGS_X += -access +rwc +define+TB 

ifeq ($(GUI),1)
	FLAGS_X += -gui
endif


ifneq ($(TESTS),16)
	FLAGS_X += +define+TESTS_NUM=$(TESTS)
endif

VERILOG_PATH = <paths to pdk verilog files of the libs, to post-synthesis simulation>

truly_tiny_xcelium:
	cd ${ROOT}/work && \
	xrun -v93 -sv -v200x -v2001 \
		${RTL_DIR}/comon/HVBits.vhd \
	    ${RTL_DIR}/comon/Util_pkg.vhd \
		${RTL_DIR}/comon/Memory.vhd \
		${RTL_DIR}/${DATASET}/BitEncoder.vhd \
		${RTL_DIR}/${DATASET}/Encoder.vhd \
		${RTL_DIR}/${DATASET}/HyperInference.vhd \
		${RTL_DIR}/${DATASET}/sram_${DATASET}_wrapper.sv \
		${RTL_DIR}/${DATASET}/${DATASET}_mem_emulation.v  \
		${RTL_DIR}/comon/sram_INDEXES_wrapper.sv \
		${RTL_DIR}/comon/INDEXES_mem_emulation.v \
		${TESTS_DIR}/${DATASET}/HyperInference_tb.sv \
		-top HyperInference_tb $(FLAGS_X); \

Run_Logical_Synth:
	cd ${ROOT}/HDLs/HyperInference/synthesis/work && \
	genus -f $(ROOT)/HDLs/HyperInference/synthesis/scripts/synth.tcl -overwrite \

Run_Netlist_Simulation: Generate_SDF_CMD_FILE
	cd ${ROOT}/work && \
	xmsdfc -iocondsort -compile $(ROOT)/HDLs/HyperInference/synthesis/outputs/deliverables/last/HyperInference.sdf && \
	xrun -timescale 1ns/10ps -64bit -v200x -v93 -v2001 $(VERILOG_PATH) ${RTL_DIR}/comon/Util_pkg.vhd ${RTL_DIR}/comon/Memory.vhd $(ROOT)/HDLs/HyperInference/synthesis/outputs/deliverables/last/HyperInference.v ${TESTS_DIR}/${DATASET}/HyperInference_tb.vhd $(FLAGS_X) -top HyperInference_tb -sdf_cmd_file $(ROOT)/HDLs/HyperInference/synthesis/outputs/deliverables/last/sdf_cmd_file.cmd


Generate_SDF_CMD_FILE:
	cd ${ROOT}/HDLs/HyperInference/synthesis/outputs/deliverables/last && \
	printf '%s\n' \
		'COMPILED_SDF_FILE = "../HDLs/HyperInference/synthesis/outputs/deliverables/last/HyperInference.sdf.X",' \
		'SCOPE = ":HYPER_INFERENCE",' \
		'LOG_FILE = "sdf.log",' \
		'MTM_CONTROL = "MAXIMUM",' \
		'SCALE_FACTORS = "1.0:1.0:1.0",' \
		'SCALE_TYPE = "FROM_MTM";' \
		> sdf_cmd_file.cmd

test_mem:
	cd ${ROOT}/work && \
	xrun -v93 -sv -v200x -v2001 ${RTL_DIR}/MNIST/sram_wrapper.sv ${RTL_DIR}/MNIST/memory_tb.sv ${RTL_DIR}/Memories/SRAM_MNIST/MNIST_mem_emulation.v $(FLAGS_X); \