# AND logic but A & X -> RAM
data modify storage nes:bus bus_idx set from storage nes:cpu modeout

data modify storage nes:global arg1 set from storage nes:cpu a_reg
data modify storage nes:global arg2 set from storage nes:cpu x_reg

execute store result storage nes:bus arg1 int 1 run function nes:util/bitwise/and
function nes:bus/mem_write