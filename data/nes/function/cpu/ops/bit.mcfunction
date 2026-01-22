# get ram index based on mode
execute if data storage nes:cpu {op:0x24} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x2C} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs

# set temp values from register a and mem
execute store result storage nes:global arg1 int 1 store result storage nes:cpu cpu_temp3 int 1 run function nes:bus/mem_read with storage nes:bus
data modify storage nes:global arg2 set from storage nes:cpu a_reg

# AND
execute store result storage nes:cpu cpu_temp int 1 run function nes:util/bitwise/and

# overflow flag logic (modified negative flag logic from update_zn)
data modify storage nes:global arg1 set from storage nes:cpu cpu_temp3
data modify storage nes:global arg2 set value 0b01000000
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {cpu_temp2:64} run data modify storage nes:global arg2 set value 0b01000000
execute if data storage nes:cpu {cpu_temp2:64} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless data storage nes:cpu {cpu_temp2:64} run data modify storage nes:global arg2 set value 0b10111111
execute unless data storage nes:cpu {cpu_temp2:64} store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# update n flag, redoing zero flag in a sec
data modify storage nes:cpu flag_comp set from storage nes:cpu cpu_temp3
function nes:cpu/util/update_zn

# load status & set/clear zero flag
data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {cpu_temp:0} run data modify storage nes:global arg2 set value 0b00000010
execute if data storage nes:cpu {cpu_temp:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless data storage nes:cpu {cpu_temp:0} run data modify storage nes:global arg2 set value 0b11111101
execute unless data storage nes:cpu {cpu_temp:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/and