# make sure sprite is opaque and confirm it's not x=255
execute unless data storage nes:ppu {mirror_addr:0} run return fail
execute if data storage nes:ppu {screen_temp4:255} run return fail

# fail on x=0..7 if clipping window enabled
data modify storage nes:global arg1 set from storage nes:ppu mask_reg
data modify storage nes:global arg2 set value 0b00001100
execute store result score !screen_temp10 math run function nes:util/bitwise/and
execute if score !screen_temp10 math < !12 math if score !screen_temp4 math matches 0..7 run return fail

# fail if rendering disabled
data modify storage nes:global arg1 set from storage nes:ppu mask_reg
data modify storage nes:global arg2 set value 0b00110000
execute store result score !screen_temp10 math run function nes:util/bitwise/and
execute if score !screen_temp10 math < !48 math run return fail

# figure out if background pixel is opaque


# checks done, set sprite zero hit
data modify storage nes:global arg1 set from storage nes:ppu status_reg
data modify storage nes:global arg2 set value 64
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/or