# add cycles to ppu
execute store result score !ppu_cycles2 math run data get storage nes:ppu cycles
execute store result storage nes:ppu cycles int 1 run scoreboard players operation !ppu_cycles2 math += !ppu_cycles math

# if statement hell (exaggerated the need for if statements a bit to add more comedy)
execute if score !ppu_cycles2 math matches 341.. run function nes:ppu/tick_if_statement_hell/tick_if1