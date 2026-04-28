execute store result storage nes:global arg1 int 1 run scoreboard players get !bus_idx math
data modify storage nes:global arg2 set value 0b0010000000000111
execute store result storage nes:ppu ppu_idx int 1 run function nes:util/bitwise/and
execute if score !bus_idx math matches 16404 run data modify storage nes:ppu ppu_idx set from storage nes:global arg1

data modify storage nes:ppu arg1 set from storage nes:bus arg1