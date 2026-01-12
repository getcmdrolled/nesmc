# get ram index based on mode
execute if data storage nes:cpu {op:0x85} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x95} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0x8D} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0x9D} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx
execute if data storage nes:cpu {op:0x99} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy
execute if data storage nes:cpu {op:0x81} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indx
execute if data storage nes:cpu {op:0x91} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indy

# set ram to register a
data modify storage nes:bus arg1 set from storage nes:cpu register_a
function nes:bus/mem_write with storage nes:bus