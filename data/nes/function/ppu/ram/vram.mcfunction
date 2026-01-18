# Horizontal:
# [A1] [A2] [B1] [B2]
# Vertical:
# [A1] [B1] [A2] [B2]

# mirror down 0x3000-0x3eff to 0x2000-0x2eff
data modify storage nes:global arg1 set from storage nes:ppu ppu_idx
data modify storage nes:global arg2 set value 0b10111111111111
execute store result score !ppu_ram_temp math run function nes:util/bitwise/and

# calculate vram index
scoreboard players operation !ppu_ram_temp2 math = !ppu_ram_temp math
scoreboard players operation !ppu_ram_temp2 math -= !8192 math

# calculate name table index
scoreboard players operation !ppu_ram_temp3 math = !ppu_ram_temp2 math
scoreboard players operation !ppu_ram_temp3 math /= !1024 math

# match name table and mirroring type
execute if data storage nes:ppu {mirroring:1} if score !ppu_ram_temp3 math matches 2..3 run scoreboard players operation !ppu_ram_temp2 math -= !2048 math
execute if data storage nes:ppu {mirroring:0} if score !ppu_ram_temp3 math matches 1..2 run scoreboard players operation !ppu_ram_temp2 math -= !1024 math
execute if data storage nes:ppu {mirroring:0} if score !ppu_ram_temp3 math matches 3 run scoreboard players operation !ppu_ram_temp2 math -= !2048 math
# anything else has no changes

# return vram index
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players get !ppu_ram_temp2 math