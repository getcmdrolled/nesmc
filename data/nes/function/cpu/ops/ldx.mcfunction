# get ram index based on mode
execute if data storage nes:cpu {op:0xA2} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0xA6} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0xB6} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgy
execute if data storage nes:cpu {op:0xAE} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0xBE} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy

# set register x to mem at index
execute store result storage nes:cpu x_reg int 1 run function nes:bus/mem_read with storage nes:bus

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu x_reg
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc