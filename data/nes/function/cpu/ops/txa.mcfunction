# set register A to X
data modify storage nes:cpu register_a set from storage nes:cpu register_x

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_a
function nes:cpu/util/update_zn