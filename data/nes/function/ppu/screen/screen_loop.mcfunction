data modify storage nes:ppu screen append value 0
scoreboard players operation !screen_loop_idx math += !1 math
execute unless score !screen_loop_idx math matches 240.. run function nes:ppu/screen/screen_loop