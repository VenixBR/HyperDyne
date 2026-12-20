## library_sets
create_library_set -name slow -timing $SLOW_LIST
create_library_set -name fast -timing $FAST_LIST

## opcond
create_opcond -name oc_slow \
    -process 1.0 \
    -voltage 0.72 \
    -temperature 125.0

create_opcond -name oc_fast \
    -process 1.0 \
    -voltage 0.88 \
    -temperature 0.0

## timing_condition
create_timing_condition -name timing_slow \
    -opcond oc_slow \
    -library_sets { slow }

create_timing_condition -name timing_fast \
    -opcond oc_fast \
    -library_sets { fast }

## rc_corner
create_rc_corner -name rc_slow \
    -temperature 125.0 \
    -cap_table $SLOW_CAP \
    -qrc_tech $SLOW_QRC

create_rc_corner -name rc_fast \
    -temperature 0.0 \
    -cap_table $FAST_CAP \
    -qrc_tech $FAST_QRC

## delay_corner
create_delay_corner -name delay_slow \
    -timing_condition { timing_slow } \
    -rc_corner rc_slow \

create_delay_corner -name delay_fast \
    -timing_condition { timing_fast } \
    -rc_corner rc_fast \

## constraint_mode
create_constraint_mode -name default_emulate_constraint_mode \
    -sdc_files { ../../synthesis/constraints/constraints.sdc }

## analysis_view
create_analysis_view -name analysis_normal_slow_max \
    -constraint_mode default_emulate_constraint_mode \
    -delay_corner delay_slow

create_analysis_view -name analysis_normal_fast_min \
    -constraint_mode default_emulate_constraint_mode \
    -delay_corner delay_fast

## set_analysis_view
set_analysis_view -setup { analysis_normal_slow_max } \
                  -hold { analysis_normal_fast_min }