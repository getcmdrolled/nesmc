execute store result score !ppu_scanline math run data get storage nes:ppu scanline

# update cycles & scanlines
execute store result storage nes:ppu cycles int 1 run scoreboard players operation !ppu_cycles2 math -= !341 math
execute store result storage nes:ppu scanline int 1 run scoreboard players operation !ppu_scanline math += !1 math

# check scanlines
execute if score !ppu_scanline math matches 241 run function nes:ppu/tick_if_statement_hell/tick_if1_if1
execute if score !ppu_scanline math matches 262.. run function nes:ppu/tick_if_statement_hell/tick_if1_if2