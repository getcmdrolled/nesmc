execute store result storage nes:global arg1 int 1 run scoreboard players get !bus_idx math
data modify storage nes:global arg2 set value 0b111_11111111
execute store result storage nes:bus mirror_addr int 1 run function nes:util/bitwise/and