# get ram index based on mode
data modify storage nes:bus bus_idx set from storage nes:cpu modeout

# set register a to mem at index
execute store result storage nes:cpu a_reg int 1 run function nes:bus/mem_read with storage nes:bus

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc