function nes:ppu/screen/rendering/sprites/render_sprite with storage nes:ppu

# increment
scoreboard players operation !ppu_render_idx math += !1 math

# calculate the next indices
scoreboard players operation !ppu_render_temp math = !ppu_render_idx math
execute store result storage nes:ppu render_temp int 1 run scoreboard players operation !ppu_render_temp math *= !4 math
execute store result storage nes:ppu render_temp2 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp3 int 1 run scoreboard players operation !ppu_render_temp math += !1 math
execute store result storage nes:ppu render_temp4 int 1 run scoreboard players operation !ppu_render_temp math += !1 math

# continue loop unless it's already done 64
execute unless score !ppu_render_idx math >= !64 math run function nes:ppu/screen/rendering/sprites/render_sprite_loop