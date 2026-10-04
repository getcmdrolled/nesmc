# side effect for status register, reading sets write latch to 0
data modify storage nes:ppu w_latch set value 0

# get old status reg
data modify storage nes:ppu data_read_out set from storage nes:ppu status_reg

# clear bottom 4 bytes to inject open bus
data modify storage nes:global arg1 set from storage nes:ppu data_read_out
data modify storage nes:global arg2 set value 0b11110000
execute store result storage nes:ppu data_read_out int 1 run function nes:util/bitwise/and

# add open bus to data_read_out
data modify storage nes:global arg1 set from storage nes:ppu open_bus
data modify storage nes:global arg2 set value 0b00001111
execute store result storage nes:global arg2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:ppu data_read_out
execute store result storage nes:ppu data_read_out int 1 run function nes:util/bitwise/or

#tellraw @a {storage:"nes:ppu",nbt:"status_reg"}
#tellraw @a {storage:"nes:ppu",nbt:"open_bus"}
#tellraw @a {storage:"nes:ppu",nbt:"data_read_out"}

# reading status register resets vblank flag
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b01111111
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/and

# return
return run data get storage nes:ppu data_read_out