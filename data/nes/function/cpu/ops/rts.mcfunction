# pull pc + 1
execute store result score !cpu_temp math run function nes:bus/stack_pull
execute store result score !cpu_temp2 math run function nes:bus/stack_pull
scoreboard players operation !cpu_temp2 math *= !256 math
scoreboard players operation !cpu_temp math += !cpu_temp2 math
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !1 math