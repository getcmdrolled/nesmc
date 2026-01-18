# pull status from stack
execute store result storage nes:cpu temp1 int 1 run function nes:cpu/ram/stack_pull
data modify storage nes:global arg1 set from storage nes:cpu temp1

# ignore b flag and extra bit (I flag is *not* delayed)
data modify storage nes:global arg2 set value 0b11001111
execute store result storage nes:cpu temp2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00110000
execute store result storage nes:global arg2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu temp2
execute store result storage nes:cpu status int 1 run function nes:util/bitwise/or

# pull pc
execute store result score !cpu_temp math run function nes:cpu/ram/stack_pull
execute store result score !cpu_temp2 math run function nes:cpu/ram/stack_pull
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_temp math += !cpu_temp2 math