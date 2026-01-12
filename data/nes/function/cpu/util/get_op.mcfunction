# set a temp value to return
data modify storage nes:bus bus_idx set from storage nes:cpu pc
execute store result storage nes:cpu op_temp int 1 run function nes:bus/mem_read with storage nes:bus

# increment cpu pc
execute store result score !cpu_pc math run data get storage nes:cpu pc
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_pc math += !one math

# return the temp value
return run data get storage nes:cpu op_temp