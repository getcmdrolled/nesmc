scoreboard players operation !bus_temp math = !bus_idx math
scoreboard players operation !bus_temp math -= !32k math

execute unless data storage nes:cpu program[16384] run scoreboard players operation !bus_temp math %= !16k math

execute store result storage nes:bus mirror_addr int 1 run scoreboard players get !bus_temp math