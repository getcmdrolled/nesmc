# don't use get_op_long due to a cpu bug that stops page wrapping (doesn't affect other indirect adjacent modes)

# get pc
execute store result score !ram_idx math run data get storage nes:cpu pc
data modify storage nes:bus bus_idx set from storage nes:cpu pc

# add 2 to cpu pc
execute store result score !cpu_pc math run data get storage nes:cpu pc
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_pc math += !two math

# steal some stuff from mem_read_long
execute store result score !ram_low math run function nes:bus/mem_read with storage nes:bus

# subtract by 256 if higher byte is divisible by 256 after increment (stops page wrapping)
scoreboard players operation !ram_idx math += !one math
scoreboard players operation !addr_temp math = !ram_idx math
scoreboard players operation !addr_temp math %= !twofiftysix math
execute if score !addr_temp math matches 0 run scoreboard players operation !ram_idx math -= !twofiftysix math
execute store result storage nes:bus bus_idx int 1 run scoreboard players get !ram_idx math

# the rest of mem_read_long stolen
execute store result score !ram_high math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !ram_high math *= !twofiftysix math
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !ram_high math += !ram_low math

# return the mem at that location
return run function nes:bus/mem_read_long