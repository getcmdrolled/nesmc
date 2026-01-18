# get relative addressing and pc
execute store result score !cpu_temp math run function nes:cpu/modes/rel
execute store result score !cpu_temp2 math run data get storage nes:cpu pc

# get zero set
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b000000010
execute store result storage nes:cpu cpu_temp int 1 run function nes:util/bitwise/and

# page crossing logic
execute store result storage nes:cpu pgcross2 int 1 run scoreboard players get !cpu_temp math

# add to pc if cpu temp is 2 (since it's bit 2)
execute if data storage nes:cpu {cpu_temp:2} store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !cpu_temp2 math

# cycle logic
execute if data storage nes:cpu {cpu_temp:0} run function nes:cpu/util/cycle_inc

execute store result storage nes:cpu pgcross int 1 run scoreboard players get !cpu_temp math
function nes:cpu/util/page_cross

execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc