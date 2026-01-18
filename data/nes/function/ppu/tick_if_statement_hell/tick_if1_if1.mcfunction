# update status register vlank and sprite zero hit flags
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/or
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b10111111
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/and

# check if nmi should generate, and generate if so
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu cmp int 1 run function nes:util/bitwise/and

execute if data storage nes:ppu {cmp:128} run data modify storage nes:cpu nmi set value 1