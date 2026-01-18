# set a temp value to argument
execute store result storage nes:bus bus_idx int 1 store result score !addr_temp math run function nes:cpu/util/get_op

# get the mem at that location
execute store result score !ram_low math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !addr_temp math += !1 math
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !addr_temp math %= !256 math
execute store result score !ram_high math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !ram_high math *= !256 math
scoreboard players operation !ram_high math += !ram_low math

# page crossing logic
execute store result storage nes:cpu pgcross2 int 1 run scoreboard players get !ram_high math

# get y then add the argument and y together
execute store result score !addr_temp math run data get storage nes:cpu y_reg
scoreboard players operation !ram_high math += !addr_temp math

# wrap
execute if score !ram_high math matches 65536.. run scoreboard players operation !ram_high math -= !65536 math

# check page cross
execute store result storage nes:cpu pgcross int 1 run scoreboard players get !ram_high math
function nes:cpu/util/page_cross

# return
return run scoreboard players get !ram_high math