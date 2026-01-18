# increment register y
execute store result score !cpu_temp math run data get storage nes:cpu y_reg
scoreboard players operation !cpu_temp math += !1 math

# wrap register if it goes past 0xff
execute if score !cpu_temp math = !256 math run scoreboard players set !cpu_temp math 0

# store it in register y
execute store result storage nes:cpu y_reg int 1 run scoreboard players get !cpu_temp math

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu y_reg
function nes:cpu/util/update_zn