# get value
execute store result score !screen_temp5 math run data get storage nes:ppu screen_temp5
scoreboard players operation !screen_temp5 math %= !2 math

execute store result score !screen_temp6 math run data get storage nes:ppu screen_temp6
scoreboard players operation !screen_temp6 math %= !2 math
scoreboard players operation !screen_temp6 math *= !2 math

execute store result storage nes:ppu screen_temp7 int 1 run scoreboard players operation !screen_temp5 math += !screen_temp6 math

# right shift to get next pixel
execute store result score !screen_temp5 math run data get storage nes:ppu screen_temp5
execute store result storage nes:ppu screen_temp5 int 1 run scoreboard players operation !screen_temp5 math /= !2 math
execute store result score !screen_temp6 math run data get storage nes:ppu screen_temp6
execute store result storage nes:ppu screen_temp6 int 1 run scoreboard players operation !screen_temp6 math /= !2 math

# match value
execute if data storage nes:ppu {screen_temp7:0} run data modify storage nes:ppu mirror_addr set from storage nes:ppu tile_palette[0]
execute if data storage nes:ppu {screen_temp7:1} run data modify storage nes:ppu mirror_addr set from storage nes:ppu tile_palette[1]
execute if data storage nes:ppu {screen_temp7:2} run data modify storage nes:ppu mirror_addr set from storage nes:ppu tile_palette[2]
execute if data storage nes:ppu {screen_temp7:3} run data modify storage nes:ppu mirror_addr set from storage nes:ppu tile_palette[3]

execute store result storage nes:ppu screen_temp8 int 1 run function nes:ppu/ram/system_palette_read with storage nes:ppu

# set pixel if background
$execute if data storage nes:ppu {tile_state:0} run data modify storage nes:ppu screen[$(screen_temp9)] set from storage nes:ppu screen_temp8

# set pixel unless mirror addr=0 if sprite
$execute if data storage nes:ppu {tile_state:1} unless data storage nes:ppu {mirror_addr:0} run data modify storage nes:ppu screen[$(screen_temp9)] set from storage nes:ppu screen_temp8

# check sprite zero hit
execute if data storage nes:ppu {tile_state:1} if score !ppu_render_idx math matches 0 run function nes:ppu/screen/rendering/sprites/sprite_zero_hit

# decrement x index
execute store result storage nes:ppu screen_temp4 int 1 run scoreboard players operation !screen_temp4 math -= !1 math

# calculate real index
scoreboard players operation !screen_temp9 math = !screen_temp3 math
scoreboard players operation !screen_temp9 math *= !256 math
scoreboard players operation !screen_temp9 math += !screen_temp4 math
execute store result storage nes:ppu screen_temp9 int 1 run scoreboard players operation !screen_temp9 math -= !1 math

# loop time unless less than 0
execute unless score !screen_temp4 math <= !screen_temp8 math run function nes:ppu/screen/rendering/tiles/draw_tile_x with storage nes:ppu