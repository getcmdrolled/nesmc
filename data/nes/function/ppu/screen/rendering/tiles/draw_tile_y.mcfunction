# get lower and upper
$data modify storage nes:ppu screen_temp5 set from storage nes:ppu chr_rom[$(screen_temp)]
$data modify storage nes:ppu screen_temp6 set from storage nes:ppu chr_rom[$(screen_temp2)]

# set x end
execute store result score !screen_temp8 math run data get storage nes:ppu tile_x

# calculate x start index
scoreboard players operation !screen_temp4 math = !screen_temp8 math
execute store result storage nes:ppu screen_temp4 int 1 run scoreboard players operation !screen_temp4 math += !8 math

# calculate real index
scoreboard players operation !screen_temp9 math = !screen_temp3 math
scoreboard players operation !screen_temp9 math *= !256 math
scoreboard players operation !screen_temp9 math += !screen_temp4 math
execute store result storage nes:ppu screen_temp9 int 1 run scoreboard players operation !screen_temp9 math -= !1 math

# draw x
function nes:ppu/screen/rendering/tiles/draw_tile_x with storage nes:ppu

# increment y index
execute store result storage nes:ppu screen_temp3 int 1 run scoreboard players operation !screen_temp3 math += !1 math

# increment indices
execute store result storage nes:ppu screen_temp int 1 run scoreboard players operation !screen_temp math += !1 math
scoreboard players operation !screen_temp2 math = !screen_temp math
execute store result storage nes:ppu screen_temp2 int 1 run scoreboard players operation !screen_temp2 math += !8 math

# loop time unless 8..
execute unless score !screen_temp3 math >= !screen_temp7 math run function nes:ppu/screen/rendering/tiles/draw_tile_y with storage nes:ppu