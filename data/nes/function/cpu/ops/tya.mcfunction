# set register A to Y
data modify storage nes:cpu a_reg set from storage nes:cpu y_reg

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn