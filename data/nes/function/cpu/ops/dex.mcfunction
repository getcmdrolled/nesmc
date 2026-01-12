# decrement register x
execute store result score !cpu_temp math run data get storage nes:cpu register_x
scoreboard players operation !cpu_temp math -= !one math

# wrap register if it goes below 0
execute if score !cpu_temp math = !minusone math run scoreboard players set !cpu_temp math 255

# store it in register x
execute store result storage nes:cpu register_x int 1 run scoreboard players get !cpu_temp math

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_x
function nes:cpu/util/update_zn