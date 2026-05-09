execute store result score !ppu_scanline math run data get storage nes:ppu scanline

# check sprite 0 hit
execute store result score !ppu_render_temp3 math run data get storage nes:ppu oam_data[0]
scoreboard players set !ppu_render_temp2 math 64
execute unless score !ppu_render_temp3 math = !ppu_scanline math run scoreboard players set !ppu_render_temp2 math 0
execute if score !ppu_render_temp3 math matches 255 run scoreboard players set !ppu_render_temp2 math 0
execute store result score !ppu_render_temp math run data get storage nes:ppu oam_data[3]
execute unless score !ppu_render_temp math <= !ppu_cycles2 math run scoreboard players set !ppu_render_temp2 math 0
data modify storage nes:global arg1 set from storage nes:ppu mask_reg
data modify storage nes:global arg2 set value 0b00011000
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute unless score !ppu_render_temp math matches 24 run scoreboard players set !ppu_render_temp2 math 0
data modify storage nes:global arg2 set value 0b00000110
execute store result score !ppu_render_temp math run function nes:util/bitwise/and
execute if score !ppu_render_temp math matches 0 if score !ppu_render_temp3 math matches 0..7 run scoreboard players set !ppu_render_temp2 math 0

# write sprite 0 hit
data modify storage nes:global arg1 set from storage nes:ppu status_reg
execute store result storage nes:global arg2 int 1 run scoreboard players get !ppu_render_temp2 math
execute store result storage nes:ppu status_reg int 1 run function nes:util/bitwise/or

# update cycles & scanlines
execute store result storage nes:ppu cycles int 1 run scoreboard players operation !ppu_cycles2 math -= !341 math
execute store result storage nes:ppu scanline int 1 run scoreboard players operation !ppu_scanline math += !1 math

# check scanlines
execute if score !ppu_scanline math matches 241 run function nes:ppu/tick_if_statement_hell/tick_if1_if1
execute if score !ppu_scanline math matches 262.. run function nes:ppu/tick_if_statement_hell/tick_if1_if2