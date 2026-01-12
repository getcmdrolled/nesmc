# get relative addressing and pc
execute store result score !cpu_temp math run function nes:cpu/modes/rel
execute store result score !cpu_temp2 math run data get storage nes:cpu pc

# get carry clear
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b010000000
execute store result storage nes:cpu cpu_temp int 1 run function nes:util/bitwise/and

# add to pc if cpu temp is 128 (2^7)
execute if data storage nes:cpu {cpu_temp:128} store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !cpu_temp2 math

# increment pc only if it is true
#execute if data storage nes:cpu {cpu_temp:128} store result score !cpu_temp math run data get storage nes:cpu pc
#execute if data storage nes:cpu {cpu_temp:128} store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !one math