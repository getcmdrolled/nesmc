# get ram index based on mode
execute if data storage nes:cpu {op:0x29} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0x25} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x35} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0x2D} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0x3D} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx
execute if data storage nes:cpu {op:0x39} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy
execute if data storage nes:cpu {op:0x21} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indx
execute if data storage nes:cpu {op:0x31} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indy

# set args based on register a and mem
execute store result storage nes:global arg1 int 1 run function nes:bus/mem_read with storage nes:bus
data modify storage nes:global arg2 set from storage nes:cpu a_reg

# bitwise AND into register a
execute store result storage nes:cpu a_reg int 1 run function nes:util/bitwise/and

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc