data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/or

# TODO: nmi interrupt logic