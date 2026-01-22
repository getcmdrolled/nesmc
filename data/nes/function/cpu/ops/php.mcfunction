# push break flag and extra bit as 1
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00110000
execute store result storage nes:bus arg1 int 1 run function nes:util/bitwise/or

# push status to stack
function nes:bus/stack_push