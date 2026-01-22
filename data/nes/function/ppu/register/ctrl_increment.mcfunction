# increment addr reg based on vram increment in control flags
data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b00000100
execute store result score !ppu_reg_temp math run function nes:util/bitwise/and

execute if score !ppu_reg_temp math matches 4 run scoreboard players set !ppu_reg_temp math 32
execute if score !ppu_reg_temp math matches 0 run scoreboard players set !ppu_reg_temp math 1

execute store result score !ppu_reg_temp2 math run data get storage nes:ppu addr_reg
execute store result storage nes:ppu addr_reg int 1 run scoreboard players operation !ppu_reg_temp2 math += !ppu_reg_temp math

execute if score !ppu_reg_temp2 math >= !16384 math store result storage nes:ppu addr_reg int 1 run scoreboard players operation !ppu_reg_temp2 math %= !16384 math