# set index
scoreboard players set !ppu_render_idx math 0

# temp value for each byte of the first sprite
execute store result storage nes:ppu render_temp int 1 run scoreboard players operation !ppu_render_temp math = !ppu_render_idx math
execute store result storage nes:ppu render_temp2 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp3 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp4 int 1 run scoreboard players operation !ppu_render_temp math += !1 math

# start loop
function nes:ppu/screen/rendering/sprites/render_sprite with storage nes:ppu

# update screen
execute as @e[type=item_display,tag=screen] run data modify entity @s item.components."minecraft:custom_model_data".colors set from storage nes:ppu screen