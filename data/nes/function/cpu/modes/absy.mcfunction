# set a temp value to argument
execute store result score !addr_temp math run function nes:cpu/util/get_op_long

# get x then add the argument and x together
execute store result score !addr_temp2 math run data get storage nes:cpu register_y
return run scoreboard players operation !addr_temp math += !addr_temp2 math