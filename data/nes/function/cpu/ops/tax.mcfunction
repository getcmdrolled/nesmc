# set register X to A
data modify storage nes:cpu register_x set from storage nes:cpu register_a

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_x
function nes:cpu/util/update_zn