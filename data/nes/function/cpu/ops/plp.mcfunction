# pull status from stack
execute store result storage nes:cpu temp1 int 1 run function nes:cpu/ram/stack_pull
data modify storage nes:global arg1 set from storage nes:cpu temp1

# ignore b flag and extra bit (i register is delayed)
data modify storage nes:global arg2 set value 0b11001011
execute store result storage nes:cpu temp2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00110000
execute store result storage nes:global arg2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu temp2
execute store result storage nes:cpu status int 1 run function nes:util/bitwise/or

# delay i register
data modify storage nes:global arg1 set from storage nes:cpu temp1
data modify storage nes:global arg2 set value 0b00000100
execute store result storage nes:cpu delayed_i int 1 run function nes:util/bitwise/and
scoreboard players set !cpu_delayed_i math 2