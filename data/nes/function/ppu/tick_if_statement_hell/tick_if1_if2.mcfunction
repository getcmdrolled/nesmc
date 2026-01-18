# reset scanline and nmi
data modify storage nes:ppu scanline set value 0
data modify storage nes:cpu nmi set value 0

# unset vblank and sprite zero hit flags
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b00111111
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/and