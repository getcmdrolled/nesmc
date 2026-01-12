# get ram index based on mode
execute if data storage nes:cpu {op:0x84} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x94} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgy
execute if data storage nes:cpu {op:0x8C} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs

# set ram to register y
data modify storage nes:bus arg1 set from storage nes:cpu register_y
function nes:bus/mem_write with storage nes:bus