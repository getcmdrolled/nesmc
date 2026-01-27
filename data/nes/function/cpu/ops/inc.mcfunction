# get ram index based on mode
data modify storage nes:bus bus_idx set from storage nes:cpu modeout

# read mem then increment
execute store result score !cpu_temp math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !cpu_temp math += !1 math

# wrap register if it goes past 0xff
execute if score !cpu_temp math = !256 math run scoreboard players set !cpu_temp math 0

# store and write the new ram value
execute store result storage nes:bus arg1 int 1 run scoreboard players get !cpu_temp math
function nes:bus/mem_write with storage nes:bus

# update flags
data modify storage nes:cpu flag_comp set from storage nes:bus arg1
function nes:cpu/util/update_zn