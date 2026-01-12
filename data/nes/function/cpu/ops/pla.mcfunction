# pull register a from stack
execute store result storage nes:cpu register_a int 1 run function nes:cpu/ram/stack_pull

# update flags
data modify storage nes:cpu flag_comp set from storage nes:cpu register_a
function nes:cpu/util/update_zn