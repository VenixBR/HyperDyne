# LISTS OF PATHS AND ARCHIVES
set LIB_LEF_PATH []
set LIBS_FAST []
set LIBS_TYPICAL []
set LIBS_SLOW []
set LEFS []

# USED TO GATE EQUIVALENT METRIC
set NAND2X1_NAME <name of nand2x1 cell>

# SET PATHS TO .LIB AND .LEF
lappend LIB_LEF_PATH <path to ultra hight vt std cell libraries>
lappend LIB_LEF_PATH <path to hight vt std cell libraries>
lappend LIB_LEF_PATH <path to std vt std cell libraries>
lappend LIB_LEF_PATH <path to low vt std cell libraries>
lappend LIB_LEF_PATH <path to ultra hight vt multibit cell libraries>
lappend LIB_LEF_PATH <path to hight vt multibit cell libraries>
lappend LIB_LEF_PATH <path to std vt multibit cell libraries>
lappend LIB_LEF_PATH <path to low vt multibit cell libraries>
lappend LIB_LEF_PATH <path to tech lef file>
lappend LIB_LEF_PATH <path to ultra hight vt std cell lef files>
lappend LIB_LEF_PATH <path to hight vt std cell lef files>
lappend LIB_LEF_PATH <path to std vt std cell lef files>
lappend LIB_LEF_PATH <path to low vt std cell lef files>
lappend LIB_LEF_PATH <path to ultra hight vt multibit cell lef files>
lappend LIB_LEF_PATH <path to hight vt multibit cell lef files>
lappend LIB_LEF_PATH <path to std vt multibit cell lef files>
lappend LIB_LEF_PATH <path to low vt multibit cell lef files>


# SET QRC OR CAPTABLE FILE
set QRC <path to captable file and your name>

# SET ARCHIVES
lappend LIBS_FAST <name of ultra hight vt fast-fast 0.88v 0c std cell library file>
lappend LIBS_FAST <name of hight vt fast-fast 0.88v 0c std cell library file>
lappend LIBS_FAST <name of std vt fast-fast 0.88v 0c std cell library file>
lappend LIBS_FAST <name of low vt fast-fast 0.88v 0c std cell library file>
lappend LIBS_FAST <name of ultra hight vt fast-fast 0.88v 0c multibit cell library file>
lappend LIBS_FAST <name of hight vt fast-fast 0.88v 0c multibit cell library file>
lappend LIBS_FAST <name of std vt fast-fast 0.88v 0c multibit cell library file>
lappend LIBS_FAST <name of low vt fast-fast 0.88v 0c multibit cell library file>

lappend LIBS_SLOW <name of ultra hight vt slow-slow 0.72v 125c std cell library file>
lappend LIBS_SLOW <name of hight vt slow-slow 0.72v 125c std cell library file>
lappend LIBS_SLOW <name of std vt slow-slow 0.72v 125c std cell library file>
lappend LIBS_SLOW <name of low vt slow-slow 0.72v 125c std cell library file>
lappend LIBS_SLOW <name of ultra hight vt slow-slow 0.72v 125c multibit cell library file>
lappend LIBS_SLOW <name of hight vt slow-slow 0.72v 125c multibit cell library file>
lappend LIBS_SLOW <name of std vt slow-slow 0.72v 125c multibit cell library file>
lappend LIBS_SLOW <name of low vt slow-slow 0.72v 125c multibit cell library file>

lappend LIBS_TYPICAL <name of ultra hight vt typical-typical 0.8v 25c std cell library file>
lappend LIBS_TYPICAL <name of hight vt typical-typical 0.8v 25c std cell library file>
lappend LIBS_TYPICAL <name of std vt typical-typical 0.8v 25c std cell library file>
lappend LIBS_TYPICAL <name of low vt typical-typical 0.8v 25c std cell library file>
lappend LIBS_TYPICAL <name of ultra hight vt typical-typical 0.8v 25c multibit cell library file>
lappend LIBS_TYPICAL <name of hight vt typical-typical 0.8v 25c multibit cell library file>
lappend LIBS_TYPICAL <name of std vt typical-typical 0.8v 25c 125c multibit cell library file>
lappend LIBS_TYPICAL <name of low vt typical-typical 0.8v 25c 125c multibit cell library file>

lappend LEFS <name of tlef file>
lappend LEFS <name of ultra hight vt std cell lef file>
lappend LEFS <name of hight vt std cell lef file>
lappend LEFS <name of std vt std cell lef file>
lappend LEFS <name of low vt std cell lef file>
lappend LEFS <name of ultra hight vt multibit cell lef file>
lappend LEFS <name of hight vt multibit cell lef file>
lappend LEFS <name of std vt multibit cell lef file>
lappend LEFS <name of low vt multibit cell lef file>
