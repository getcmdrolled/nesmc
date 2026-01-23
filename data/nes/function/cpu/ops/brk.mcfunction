# return if in testing mode
execute if data storage nes:cpu {testing:1} run return fail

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

# get and push flags while forcing interrupt disable, break flag and extra bit to 1
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00110100
execute store result storage nes:bus arg1 int 1 run function nes:util/bitwise/or
function nes:bus/stack_push

# set pc indirectly to 0xFFFE
data modify storage nes:bus bus_idx set value 0xFFFE
execute store result storage nes:cpu pc int 1 run function nes:bus/mem_read_long