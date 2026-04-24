# AND logic
data modify storage nes:bus bus_idx set from storage nes:cpu modeout
execute store result storage nes:global arg1 int 1 run function nes:bus/mem_read with storage nes:bus
data modify storage nes:global arg2 set from storage nes:cpu a_reg
execute store result storage nes:cpu a_reg int 1 run function nes:util/bitwise/and

# ASL *carry* logic
data modify storage nes:global arg1 set from storage nes:cpu a_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result score !cpu_temp math run function nes:util/bitwise/and
execute store result storage nes:cpu cpu_temp3 int 1 run scoreboard players operation !cpu_temp math /= !128 math

data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {cpu_temp3:1} run data modify storage nes:global arg2 set value 0b00000001
execute if data storage nes:cpu {cpu_temp3:1} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute if data storage nes:cpu {cpu_temp3:0} run data modify storage nes:global arg2 set value 0b11111110
execute if data storage nes:cpu {cpu_temp3:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# set flags from AND
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn