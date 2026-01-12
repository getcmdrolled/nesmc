# set register A to Y
data modify storage nes:cpu register_a set from storage nes:cpu register_y

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_a
function nes:cpu/util/update_zn