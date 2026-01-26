# read x and y
$data modify storage nes:ppu tile_y set from storage nes:ppu oam_data[$(render_temp)]
$data modify storage nes:ppu tile_x set from storage nes:ppu oam_data[$(render_temp4)]

# get sprite size
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b01000000
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute store result storage nes:ppu render_temp int 1 run scoreboard players operation !ppu_render_temp math /= !64 math

# get bank
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b00010000
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute store result storage nes:ppu bank_num int 1 run scoreboard players operation !ppu_render_temp math /= !16 math

# get tile index
$data modify storage nes:ppu render_temp2 set from storage nes:ppu oam_data[$(render_temp2)]

# directly set tile num on 8x8
execute if data storage nes:ppu {render_temp:0} run data modify storage nes:ppu tile_num set from storage nes:ppu render_temp2

# 8x16 sprite specific logic
execute store result score !ppu_render_temp math run data get storage nes:ppu render_temp2
execute if data storage nes:ppu {render_temp:1} store result storage nes:ppu bank_num int 1 run scoreboard players operation !ppu_render_temp math %= !2 math
execute store result score !ppu_render_temp math run data get storage nes:ppu render_temp2
execute if data storage nes:ppu {render_temp:1} store result storage nes:ppu tile_num int 1 run scoreboard players operation !ppu_render_temp math /= !2 math

# get attributes flag
$data modify storage nes:ppu render_temp3 set from storage nes:ppu oam_data[$(render_temp3)]

# set palette from attributes
execute store result score !ppu_render_temp2 math run data get storage nes:ppu render_temp3
scoreboard players operation !ppu_render_temp2 math %= !4 math
scoreboard players operation !ppu_render_temp2 math *= !4 math
scoreboard players operation !ppu_render_temp2 math += !3 math

data modify storage nes:ppu tile_palette set value []
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_table[0]
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players get !ppu_render_temp2 math
execute store result storage nes:ppu palette_temp int 1 run function nes:ppu/ram/palette_table_read with storage nes:ppu
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_temp
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_render_temp2 math += !1 math
execute store result storage nes:ppu palette_temp int 1 run function nes:ppu/ram/palette_table_read with storage nes:ppu
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_temp
execute store result storage nes:ppu mirror_addr int 1 run scoreboard players operation !ppu_render_temp2 math += !1 math
execute store result storage nes:ppu palette_temp int 1 run function nes:ppu/ram/palette_table_read with storage nes:ppu
data modify storage nes:ppu tile_palette append from storage nes:ppu palette_temp

# draw tile (or just upper if 8x16)
function nes:ppu/screen/rendering/tiles/draw_tile

# draw lower if 8x16
execute if data storage nes:ppu {render_temp:1} store result score !ppu_render_temp2 math run data get storage nes:ppu tile_y
execute if data storage nes:ppu {render_temp:1} store result storage nes:ppu tile_y int 1 run scoreboard players operation !ppu_render_temp2 math += !16 math
execute if data storage nes:ppu {render_temp:1} store result storage nes:ppu tile_num int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute if data storage nes:ppu {render_temp:1} run function nes:ppu/screen/rendering/tiles/draw_tile

# increment
scoreboard players operation !ppu_render_idx math += !1 math

# calculate the next indices
scoreboard players operation !ppu_render_temp math = !ppu_render_idx math
execute store result storage nes:ppu render_temp int 1 run scoreboard players operation !ppu_render_temp math *= !4 math
execute store result storage nes:ppu render_temp2 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp3 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp4 int 1 run scoreboard players operation !ppu_render_temp math += !1 math

# loop unless it's already done 64
execute unless score !ppu_render_idx math >= !64 math run function nes:ppu/screen/rendering/sprites/render_sprite with storage nes:ppu