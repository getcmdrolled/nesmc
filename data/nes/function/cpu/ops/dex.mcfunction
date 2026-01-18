# decrement register x
execute store result score !cpu_temp math run data get storage nes:cpu x_reg
scoreboard players operation !cpu_temp math -= !1 math

# wrap register if it goes below 0
execute if score !cpu_temp math matches -1 run scoreboard players set !cpu_temp math 255

# store it in register x
execute store result storage nes:cpu x_reg int 1 run scoreboard players get !cpu_temp math

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu x_reg
function nes:cpu/util/update_zn