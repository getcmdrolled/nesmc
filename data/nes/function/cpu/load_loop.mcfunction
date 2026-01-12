# cancel if no program left
$execute unless data storage nes:cpu program[$(prg_idx)] run return 0

# set ram at ram index to program at program index
$data modify storage nes:bus arg1 set from storage nes:cpu program[$(prg_idx)]
function nes:bus/mem_write with storage nes:bus

# increment both the ram index and program index
execute store result storage nes:cpu prg_idx int 1 run scoreboard players operation !prg_idx math += !one math
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !ram_idx math += !one math

# continue loop
function nes:cpu/load_loop with storage nes:cpu