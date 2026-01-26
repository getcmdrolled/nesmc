# get x and y of tile
scoreboard players operation !ppu_render_temp2 math = !ppu_render_idx math
scoreboard players operation !ppu_render_temp2 math %= !32 math
scoreboard players operation !ppu_render_temp3 math = !ppu_render_idx math
scoreboard players operation !ppu_render_temp3 math /= !32 math

# get index of vram (block index)
scoreboard players operation !ppu_render_temp4 math = !ppu_render_temp2 math
scoreboard players operation !ppu_render_temp4 math /= !4 math
scoreboard players operation !ppu_render_temp5 math = !ppu_render_temp3 math
scoreboard players operation !ppu_render_temp5 math /= !4 math
scoreboard players operation !ppu_render_temp5 math *= !8 math
scoreboard players operation !ppu_render_temp4 math += !ppu_render_temp5 math

# read vram from (temporarily hardcoded) attribute table 0
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_render_temp4 math += !960 math
execute store result score !ppu_render_temp4 math run function nes:ppu/ram/vram_read with storage nes:ppu

# calculate x and y of the current block within byte
scoreboard players operation !ppu_render_temp5 math = !ppu_render_temp2 math
scoreboard players operation !ppu_render_temp5 math /= !2 math
scoreboard players operation !ppu_render_temp5 math %= !2 math
scoreboard players operation !ppu_render_temp6 math = !ppu_render_temp3 math
scoreboard players operation !ppu_render_temp6 math /= !2 math
scoreboard players operation !ppu_render_temp6 math %= !2 math

# get index for palette
execute if score !ppu_render_temp5 math matches 1 if score !ppu_render_temp6 math matches 0 run scoreboard players operation !ppu_render_temp4 math /= !4 math
execute if score !ppu_render_temp5 math matches 0 if score !ppu_render_temp6 math matches 1 run scoreboard players operation !ppu_render_temp4 math /= !16 math
execute if score !ppu_render_temp5 math matches 1 if score !ppu_render_temp6 math matches 1 run scoreboard players operation !ppu_render_temp4 math /= !64 math
scoreboard players operation !ppu_render_temp4 math %= !4 math
scoreboard players operation !ppu_render_temp4 math *= !4 math

# set target palette from some palette_table values
data modify storage nes:ppu tile_palette set value []
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_table[0]
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_render_temp4 math += !1 math
execute store result storage nes:ppu palette_temp int 1 run function nes:ppu/ram/palette_table_read with storage nes:ppu
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_temp
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_render_temp4 math += !1 math
execute store result storage nes:ppu palette_temp int 1 run function nes:ppu/ram/palette_table_read with storage nes:ppu
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_temp
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_render_temp4 math += !1 math
execute store result storage nes:ppu palette_temp int 1 run function nes:ppu/ram/palette_table_read with storage nes:ppu
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_temp

#tellraw @a ["tile: ",{score:{name:"!ppu_render_temp2",objective:"math"}},", ",{score:{name:"!ppu_render_temp3",objective:"math"}},"; tile num: ",{storage:"nes:ppu",nbt:"tile_num"},"; palette: ",{storage:"nes:ppu",nbt:"tile_palette"},"; within byte: ",{score:{name:"!ppu_render_temp5",objective:"math"}},", ",{score:{name:"!ppu_render_temp6",objective:"math"}}]