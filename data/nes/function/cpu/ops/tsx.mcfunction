# set X to sp
data modify storage nes:cpu register_x set from storage nes:cpu sp

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_x
function nes:cpu/util/update_zn