execute store result storage nes:ppu ppu_idx int 1 run scoreboard players get !bus_idx math

# mirror registers
execute store result storage nes:global arg1 int 1 run scoreboard players get !bus_idx math
data modify storage nes:global arg2 set value 0b0010000000000111
execute if score !bus_idx math matches 8200..16383 store result storage nes:ppu ppu_idx int 1 run function nes:util/bitwise/and