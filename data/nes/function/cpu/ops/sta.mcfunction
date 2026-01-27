# get ram index based on mode
data modify storage nes:bus bus_idx set from storage nes:cpu modeout

# set ram to register a
data modify storage nes:bus arg1 set from storage nes:cpu a_reg
function nes:bus/mem_write with storage nes:bus