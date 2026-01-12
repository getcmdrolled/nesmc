# directly return pc and increment
data modify storage nes:cpu addr_temp set from storage nes:cpu pc

execute store result score !cpu_pc math run data get storage nes:cpu pc
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_pc math += !one math

return run data get storage nes:cpu addr_temp