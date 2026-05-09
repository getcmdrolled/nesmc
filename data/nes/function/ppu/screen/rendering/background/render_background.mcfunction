# verify background rendering is enabled
data modify storage nes:global arg1 set from storage nes:ppu mask_reg
data modify storage nes:global arg2 set value 0b00001000
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute if score !ppu_render_temp math matches 0 run return fail

# get bank
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b00010000
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute store result storage nes:ppu bank_num int 1 run scoreboard players operation !ppu_render_temp math /= !16 math

# hardcoded first nametable (for now)
execute store result storage nes:ppu ppu_render_idx int 1 run scoreboard players set !ppu_render_idx math 0

# loop
function nes:ppu/screen/rendering/background/render_background_loop with storage nes:ppu