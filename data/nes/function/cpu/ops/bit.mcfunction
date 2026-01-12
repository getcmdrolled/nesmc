# get ram index based on mode
execute if data storage nes:cpu {op:0x24} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x2C} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs

# set temp values from register a and mem
execute store result storage nes:global arg1 int 1 run function nes:bus/mem_read with storage nes:bus
execute store result storage nes:global arg2 int 1 run data get storage nes:cpu register_a

# AND
execute store result storage nes:cpu cpu_temp int 1 run function nes:util/bitwise/and

# overflow flag logic (modified negative flag logic from update_zn)
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp
data modify storage nes:global arg2 set value 0b01000000
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {cpu_temp2:64} run data modify storage nes:global arg2 set value 0b01000000
execute if data storage nes:cpu {cpu_temp2:64} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless data storage nes:cpu {cpu_temp2:64} run data modify storage nes:global arg2 set value 0b10111111
execute unless data storage nes:cpu {cpu_temp2:64} store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# update zn flags
data modify storage nes:cpu flag_comp set from storage nes:cpu cpu_temp
function nes:cpu/util/update_zn