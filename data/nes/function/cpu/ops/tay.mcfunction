# set register Y to A
data modify storage nes:cpu y_reg set from storage nes:cpu a_reg

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu y_reg
function nes:cpu/util/update_zn