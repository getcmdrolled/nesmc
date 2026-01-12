# set a temp value to argument
execute store result score !addr_temp math run function nes:cpu/util/get_op

# get x then add the argument and x together
execute store result score !addr_temp2 math run data get storage nes:cpu register_x
scoreboard players operation !addr_temp math += !addr_temp2 math

# clamp to byte range and set ram index
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !addr_temp math %= !twofiftysix math

# return the mem at that location by yoinking code from mem_read_long while doing an intermediate round
execute store result score !ram_low math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !addr_temp math += !one math
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !addr_temp math %= !twofiftysix math
execute store result score !ram_high math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !ram_high math *= !twofiftysix math
return run scoreboard players operation !ram_high math += !ram_low math