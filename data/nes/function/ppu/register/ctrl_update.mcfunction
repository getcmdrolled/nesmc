# get old nmi flag
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu reg_temp int 1 run function nes:util/bitwise/and

# set ctrl reg
data modify storage nes:ppu ctrl_reg set from storage nes:ppu arg1

# get new nmi flag
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu reg_temp2 int 1 run function nes:util/bitwise/and

# get if in vblank
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu reg_temp3 int 1 run function nes:util/bitwise/and

# trigger interrupt if just set and in vblank
execute if data storage nes:ppu {reg_temp:0,reg_temp2:128,reg_temp3:128} run data modify storage nes:cpu nmi set value 1