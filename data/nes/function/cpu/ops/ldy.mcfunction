# get ram index based on mode
execute if data storage nes:cpu {op:0xA0} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0xA4} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0xB4} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0xAC} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0xBC} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx

# set register y to mem at index
execute store result storage nes:cpu y_reg int 1 run function nes:bus/mem_read with storage nes:bus

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu y_reg
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc