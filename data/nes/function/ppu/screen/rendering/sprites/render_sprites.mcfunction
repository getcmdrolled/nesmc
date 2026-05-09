# verify sprite rendering is enabled
data modify storage nes:global arg1 set from storage nes:ppu mask_reg
data modify storage nes:global arg2 set value 0b00010000
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute if score !ppu_render_temp math matches 0 run return fail

# set index
scoreboard players set !ppu_render_idx math 0

# temp value for each byte of the first sprite
execute store result storage nes:ppu render_temp int 1 run scoreboard players operation !ppu_render_temp math = !ppu_render_idx math
execute store result storage nes:ppu render_temp2 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp3 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp4 int 1 run scoreboard players operation !ppu_render_temp math += !1 math

# start loop
function nes:ppu/screen/rendering/sprites/render_sprite_loop