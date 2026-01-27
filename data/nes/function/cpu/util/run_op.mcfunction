$execute store result storage nes:cpu modeout int 1 run function nes:cpu/modes/$(opmode)

execute store result score !cpu_pc math run data get storage nes:cpu pc
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_pc math += !cpu_op_bytes math

$function nes:cpu/ops/$(opfunc)