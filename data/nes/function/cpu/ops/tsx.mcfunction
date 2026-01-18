# set X to sp
data modify storage nes:cpu x_reg set from storage nes:cpu sp

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu x_reg
function nes:cpu/util/update_zn