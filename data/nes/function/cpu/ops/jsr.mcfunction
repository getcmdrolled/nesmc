# get pc (+1 from tick, +1 from here)
execute store result score !addr_temp math run data get storage nes:cpu pc
execute store result storage nes:global arg1 int 1 run scoreboard players operation !addr_temp math += !1 math

# get and push high byte
data modify storage nes:global arg2 set value 0b1111111100000000
execute store result score !cpu_temp math run function nes:util/bitwise/and
execute store result storage nes:bus arg1 int 1 run scoreboard players operation !cpu_temp math /= !256 math
function nes:bus/stack_push

# get and push low byte
execute store result storage nes:global arg1 int 1 run scoreboard players get !addr_temp math
data modify storage nes:global arg2 set value 0b0000000011111111
execute store result storage nes:bus arg1 int 1 run function nes:util/bitwise/and
function nes:bus/stack_push

# set pc (only abs)
execute store result storage nes:cpu pc int 1 run function nes:cpu/modes/abs