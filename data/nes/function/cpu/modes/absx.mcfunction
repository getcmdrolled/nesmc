# set a temp value to argument
execute store result score !addr_temp math run function nes:cpu/util/get_op_long

# page crossing logic
execute store result storage nes:cpu pgcross2 int 1 run scoreboard players get !addr_temp math

# get x then add the argument and x together
execute store result score !addr_temp2 math run data get storage nes:cpu x_reg
scoreboard players operation !addr_temp math += !addr_temp2 math

# wrap
execute if score !addr_temp math matches 65536.. run scoreboard players operation !addr_temp math -= !65536 math

# check page cross
execute store result storage nes:cpu pgcross int 1 run scoreboard players get !ram_high math
function nes:cpu/util/page_cross

# return
return run scoreboard players get !addr_temp math