# get value
data modify storage nes:global arg1 set from storage nes:ppu screen_temp5
data modify storage nes:global arg2 set value 1
execute store result score !screen_temp5 math run function nes:util/bitwise/and
scoreboard players operation !screen_temp5 math *= !2 math

data modify storage nes:global arg1 set from storage nes:ppu screen_temp6
data modify storage nes:global arg2 set value 1
execute store result score !screen_temp6 math run function nes:util/bitwise/and
execute store result storage nes:ppu screen_temp7 int 1 run scoreboard players operation !screen_temp5 math += !screen_temp6 math

# right shift to get next pixel
execute store result score !screen_temp5 math run data get storage nes:ppu screen_temp5
execute store result storage nes:ppu screen_temp5 int 1 run scoreboard players operation !screen_temp5 math /= !2 math
execute store result score !screen_temp6 math run data get storage nes:ppu screen_temp6
execute store result storage nes:ppu screen_temp6 int 1 run scoreboard players operation !screen_temp6 math /= !2 math

# match value
execute if data storage nes:ppu {screen_temp7:0} run data modify storage nes:ppu screen_temp8 set from storage nes:ppu system_palette[1]
execute if data storage nes:ppu {screen_temp7:1} run data modify storage nes:ppu screen_temp8 set from storage nes:ppu system_palette[35]
execute if data storage nes:ppu {screen_temp7:2} run data modify storage nes:ppu screen_temp8 set from storage nes:ppu system_palette[39]
execute if data storage nes:ppu {screen_temp7:3} run data modify storage nes:ppu screen_temp8 set from storage nes:ppu system_palette[48]

# set pixel
$data modify storage nes:ppu screen[$(screen_temp9)] set from storage nes:ppu screen_temp8

# decrement x index
execute store result storage nes:ppu screen_temp4 int 1 run scoreboard players operation !screen_temp4 math -= !1 math

scoreboard players operation !screen_temp9 math = !screen_temp3 math
scoreboard players operation !screen_temp9 math *= !256 math
scoreboard players operation !screen_temp9 math += !screen_temp4 math
execute store result storage nes:ppu screen_temp9 int 1 run scoreboard players operation !screen_temp9 math -= !1 math

# loop time unless less than 0
execute unless score !screen_temp4 math <= !screen_temp8 math run function nes:ppu/screen/rendering/tiles/draw_tile_x with storage nes:ppu