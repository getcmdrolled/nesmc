# get tile num
$data modify storage nes:ppu tile_num set from storage nes:ppu vram[$(ppu_render_idx)]

# get palette
function nes:ppu/screen/rendering/background/bg_palette

# get tile pos
scoreboard players operation !ppu_render_temp math = !ppu_render_idx math
scoreboard players operation !ppu_render_temp math %= !32 math
execute store result storage nes:ppu tile_x int 1 run scoreboard players operation !ppu_render_temp math *= !8 math
scoreboard players operation !ppu_render_temp math = !ppu_render_idx math
scoreboard players operation !ppu_render_temp math /= !32 math
execute store result storage nes:ppu tile_y int 1 run scoreboard players operation !ppu_render_temp math *= !8 math

#tellraw @a [{storage:"nes:ppu",nbt:"tile_x"},", ",{storage:"nes:ppu",nbt:"tile_y"}," -> ",{storage:"nes:ppu",nbt:"tile_num"}]

# render *background* tile
data modify storage nes:ppu tile_state set value 0
function nes:ppu/screen/rendering/tiles/draw_tile

# go again
execute store result storage nes:ppu ppu_render_idx int 1 run scoreboard players operation !ppu_render_idx math += !1 math
execute unless score !ppu_render_idx math matches 960.. run function nes:ppu/screen/rendering/background/render_background_loop with storage nes:ppu