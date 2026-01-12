# set a temp value to argument
execute store result storage nes:bus bus_idx int 1 store result score !addr_temp math run function nes:cpu/util/get_op

# return the mem at that location
execute store result score !ram_low math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !addr_temp math += !one math
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !addr_temp math %= !twofiftysix math
execute store result score !ram_high math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !ram_high math *= !twofiftysix math
scoreboard players operation !ram_high math += !ram_low math

# get y then add the argument and y together also return
execute store result score !addr_temp math run data get storage nes:cpu register_y
return run scoreboard players operation !ram_high math += !addr_temp math