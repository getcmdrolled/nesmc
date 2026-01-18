# add cycles to cpu
execute store result score !cpu_cycles math run data get storage nes:cpu cycles
execute store result storage nes:cpu cycles int 1 run scoreboard players operation !cpu_cycles math += !1 math