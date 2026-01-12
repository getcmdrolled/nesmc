# pull pc
execute store result score !cpu_temp math run function nes:cpu/ram/stack_pull
execute store result score !cpu_temp2 math run function nes:cpu/ram/stack_pull
scoreboard players operation !cpu_temp2 math *= !twofiftysix math
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !cpu_temp2 math

# increment pc
#execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !one math