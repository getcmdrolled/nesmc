# convert bank num to bytes
execute store result score !screen_temp math run data get storage nes:ppu bank_num
scoreboard players operation !screen_temp math *= !4096 math

# get tile start
execute store result score !screen_temp2 math run data get storage nes:ppu tile_num
scoreboard players operation !screen_temp2 math *= !16 math
execute store result storage nes:ppu screen_temp int 1 run scoreboard players operation !screen_temp math += !screen_temp2 math

# get lower bit index of tile
scoreboard players operation !screen_temp2 math = !screen_temp math
execute store result storage nes:ppu screen_temp2 int 1 run scoreboard players operation !screen_temp2 math += !8 math

# set y index
execute store result storage nes:ppu screen_temp3 int 1 store result score !screen_temp3 math run data get storage nes:ppu tile_y

# calculate y end
scoreboard players operation !screen_temp7 math = !screen_temp3 math
scoreboard players operation !screen_temp7 math += !8 math

# loop time
function nes:ppu/screen/rendering/tiles/draw_tile_y with storage nes:ppu