# get ram index based on mode
execute if data storage nes:cpu {op:0xA9} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0xA5} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0xB5} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0xAD} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0xBD} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx
execute if data storage nes:cpu {op:0xB9} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy
execute if data storage nes:cpu {op:0xA1} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indx
execute if data storage nes:cpu {op:0xB1} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indy

# set register a to mem at index
execute store result storage nes:cpu a_reg int 1 run function nes:bus/mem_read with storage nes:bus

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc