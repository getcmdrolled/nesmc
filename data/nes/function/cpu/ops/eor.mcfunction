# get ram index based on mode
execute if data storage nes:cpu {op:0x49} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0x45} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0x55} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0x4D} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0x5D} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx
execute if data storage nes:cpu {op:0x59} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy
execute if data storage nes:cpu {op:0x41} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indx
execute if data storage nes:cpu {op:0x51} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indy

# set args based on register a and mem
execute store result storage nes:global arg1 int 1 run function nes:bus/mem_read with storage nes:bus
data modify storage nes:global arg2 set from storage nes:cpu a_reg

# bitwise XOR into register a
execute store result storage nes:cpu a_reg int 1 run function nes:util/bitwise/xor

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc