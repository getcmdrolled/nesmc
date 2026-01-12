# set register Y to A
data modify storage nes:cpu register_y set from storage nes:cpu register_a

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_y
function nes:cpu/util/update_zn