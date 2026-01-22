execute store result score !ppu_mirror math run data get storage nes:ppu ppu_idx
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_mirror math -= !16128 math