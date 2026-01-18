# set register X to A
data modify storage nes:cpu x_reg set from storage nes:cpu a_reg

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu x_reg
function nes:cpu/util/update_zn