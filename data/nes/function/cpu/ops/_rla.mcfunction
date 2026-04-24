# ROL (w/o accumulator mode logic)
data modify storage nes:bus bus_idx set from storage nes:cpu modeout
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:bus/mem_read with storage nes:bus
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp2
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:cpu cpu_temp3 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {cpu_temp3:128} run data modify storage nes:global arg2 set value 0b00000001
execute if data storage nes:cpu {cpu_temp3:128} store result storage nes:cpu cpu_temp3 int 1 run function nes:util/bitwise/or
execute if data storage nes:cpu {cpu_temp3:0} run data modify storage nes:global arg2 set value 0b11111110
execute if data storage nes:cpu {cpu_temp3:0} store result storage nes:cpu cpu_temp3 int 1 run function nes:util/bitwise/and
execute store result score !cpu_temp math run data get storage nes:cpu cpu_temp2
execute store result storage nes:cpu cpu_temp2 int 1 run scoreboard players operation !cpu_temp math *= !2 math
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp2
data modify storage nes:global arg2 set value 0b11111111
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00000001
execute store result storage nes:cpu cpu_temp4 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp2
execute if data storage nes:cpu {cpu_temp4:1} run data modify storage nes:global arg2 set value 0b00000001
execute if data storage nes:cpu {cpu_temp4:1} store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/or
execute if data storage nes:cpu {cpu_temp4:0} run data modify storage nes:global arg2 set value 0b11111110
execute if data storage nes:cpu {cpu_temp4:0} store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/and
data modify storage nes:cpu status set from storage nes:cpu cpu_temp3
data modify storage nes:bus arg1 set from storage nes:cpu cpu_temp2
function nes:bus/mem_write

# AND
data modify storage nes:global arg1 set from storage nes:bus arg1
data modify storage nes:global arg2 set from storage nes:cpu a_reg
execute store result storage nes:cpu a_reg int 1 run function nes:util/bitwise/and

# flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn