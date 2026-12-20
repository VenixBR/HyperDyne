export DESIGNS="HyperInference"
export USER=vinicius.schultz
export PROJECT_DIR=/home/ciexpert/${USER}/Documents/Truly_Tiny_HDC_Inference_Architecture/HDLs/HyperInference
export BACKEND_DIR=${PROJECT_DIR}
export LAYOUT_DIR=${BACKEND_DIR}/layout
export TECH_DIR=/home/tools/design_kits/tsmc/22/digital
export CMOS_DIR=/home/tools/design_kits/tsmc/22/CMOS/ULL/2.5V/STAGGERED/tphn22ullgv2od3_150a
export HDL_NAME=${DESIGNS}
export FREQ_MHZ=200

cd ${LAYOUT_DIR}/work
innovus -stylus -overwrite -cpus 16 -files ../scripts/layout.tcl