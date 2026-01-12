data modify storage nes:cpu cpu_temp set value 0

# get ram index (or accumulator) based on mode
execute if data storage nes:cpu {op:0x2A} run data modify storage nes:cpu cpu_temp set value 1
execute if data storage nes:cpu {op:0x26} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x36} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0x2E} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0x3E} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx

# set temp value from ram or accumulator
execute if data storage nes:cpu {cpu_temp:1} run data modify storage nes:cpu cpu_temp2 set from storage nes:cpu register_a
execute if data storage nes:cpu {cpu_temp:0} store result storage nes:cpu cpu_temp2 int 1 run function nes:bus/mem_read with storage nes:bus

# set temp status carry to bit 7 before shifting
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp2
data modify storage nes:global arg2 set value 0b10000000
execute store result score !cpu_temp math run function nes:util/bitwise/and
execute store result storage nes:cpu cpu_temp3 int 1 run scoreboard players operation !cpu_temp math /= !onetwentyeight math

data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {cpu_temp3:1} run data modify storage nes:global arg2 set value 0b00000001
execute if data storage nes:cpu {cpu_temp3:1} store result storage nes:cpu cpu_temp3 int 1 run function nes:util/bitwise/or
execute if data storage nes:cpu {cpu_temp3:0} run data modify storage nes:global arg2 set value 0b11111110
execute if data storage nes:cpu {cpu_temp3:0} store result storage nes:cpu cpu_temp3 int 1 run function nes:util/bitwise/and

# shift
execute store result score !cpu_temp math run data get storage nes:cpu cpu_temp2
execute store result storage nes:cpu cpu_temp2 int 1 run scoreboard players operation !cpu_temp math *= !two math

# cut off last bit
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp2
data modify storage nes:cpu arg2 set value 0b11111111
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/and

# set first bit to carry
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00000001
execute store result storage nes:cpu cpu_temp4 int 1 run function nes:util/bitwise/and

data modify storage nes:global arg1 set from storage nes:cpu cpu_temp2
execute if data storage nes:cpu {cpu_temp4:1} run data modify storage nes:global arg2 set value 0b00000001
execute if data storage nes:cpu {cpu_temp4:1} store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/or
execute if data storage nes:cpu {cpu_temp4:0} run data modify storage nes:global arg2 set value 0b11111110
execute if data storage nes:cpu {cpu_temp4:0} store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/and

# update flags
data modify storage nes:cpu status set from storage nes:cpu cpu_temp3

data modify storage nes:cpu flag_comp set from storage nes:cpu cpu_temp2
function nes:cpu/util/update_zn

# readd the value to ram or accumulator
data modify storage nes:bus arg1 set from storage nes:cpu cpu_temp2
execute if data storage nes:cpu {cpu_temp:1} run data modify storage nes:cpu register_a set from storage nes:cpu cpu_temp2
execute if data storage nes:cpu {cpu_temp:0} run function nes:bus/mem_write with storage nes:bus