# LDA
data modify storage nes:bus bus_idx set from storage nes:cpu modeout
execute store result storage nes:cpu a_reg int 1 run function nes:bus/mem_read with storage nes:bus
# TAX
data modify storage nes:cpu x_reg set from storage nes:cpu a_reg

# flags
data modify storage nes:cpu flag_comp set from storage nes:cpu x_reg
function nes:cpu/util/update_zn