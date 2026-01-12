# set a temp value to argument
execute store result score !addr_temp math run function nes:cpu/util/get_op

# get x then add the argument and x together
execute store result score !addr_temp2 math run data get storage nes:cpu register_x
scoreboard players operation !addr_temp math += !addr_temp2 math

# clamp to byte range and return
return run scoreboard players operation !addr_temp math %= !twofiftysix math