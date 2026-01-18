# pull register a from stack
execute store result storage nes:cpu a_reg int 1 run function nes:cpu/ram/stack_pull

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn