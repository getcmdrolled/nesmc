data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b11111110
execute store result storage nes:cpu status int 1 run function nes:util/bitwise/and