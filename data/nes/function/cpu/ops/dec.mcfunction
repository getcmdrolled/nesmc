# get ram index based on mode
execute if data storage nes:cpu {op:0xC6} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0xD6} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0xCE} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0xDE} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx

# read mem then increment
execute store result score !cpu_temp math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !cpu_temp math -= !1 math

# wrap register if it goes below 0
execute if score !cpu_temp math matches -1 run scoreboard players set !cpu_temp math 255

# store and write the new ram value
execute store result storage nes:bus arg1 int 1 run scoreboard players get !cpu_temp math
function nes:bus/mem_write with storage nes:bus

# update flags
data modify storage nes:cpu flag_comp set from storage nes:bus arg1
function nes:cpu/util/update_zn