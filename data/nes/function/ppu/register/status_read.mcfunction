# side effect for status register, reading sets write latch to 0
data modify storage nes:ppu w_latch set value 0

# get old status reg
data modify storage nes:ppu data_read_out set from storage nes:ppu status_reg

# reading status register resets vblank flag
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 0b01111111
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/and

# return
return run data get storage nes:ppu data_read_out