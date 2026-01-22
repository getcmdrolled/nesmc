execute store result score !ppu_mirror math run data get storage nes:ppu ppu_idx
execute store result storage nes:ppu ppu_idx int 1 run scoreboard players operation !ppu_mirror math -= !16 math
function nes:ppu/ram/palette_table