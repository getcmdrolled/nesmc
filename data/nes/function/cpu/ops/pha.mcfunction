# push register a to stack
data modify storage nes:bus arg1 set from storage nes:cpu register_a
function nes:cpu/ram/stack_push