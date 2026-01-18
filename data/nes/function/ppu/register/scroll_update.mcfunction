# high byte only
execute if data storage nes:ppu {w_latch:0} store result score !ppu_reg_temp math run data get storage nes:ppu arg1
execute if data storage nes:ppu {w_latch:0} run scoreboard players operation !ppu_reg_temp math *= !256 math

execute if data storage nes:ppu {w_latch:0} run data modify storage nes:global arg1 set from storage nes:ppu ppu_scroll
execute if data storage nes:ppu {w_latch:0} run data modify storage nes:global arg2 set value 0x00ff
execute if data storage nes:ppu {w_latch:0} store result score !ppu_reg_temp2 math run function nes:util/bitwise/and

execute if data storage nes:ppu {w_latch:0} store result storage nes:ppu ppu_scroll int 1 run scoreboard players operation !ppu_reg_temp2 math += !ppu_reg_temp math

# low byte only
execute if data storage nes:ppu {w_latch:1} store result score !ppu_reg_temp math run data get storage nes:ppu arg1

execute if data storage nes:ppu {w_latch:1} run data modify storage nes:global arg1 set from storage nes:ppu ppu_scroll
execute if data storage nes:ppu {w_latch:1} run data modify storage nes:global arg2 set value 0xff00
execute if data storage nes:ppu {w_latch:1} store result score !ppu_reg_temp2 math run function nes:util/bitwise/and

execute if data storage nes:ppu {w_latch:1} store result storage nes:ppu ppu_scroll int 1 run scoreboard players operation !ppu_reg_temp2 math += !ppu_reg_temp math

# mirror down addr if 0x4000 or above
data modify storage nes:global arg1 set from storage nes:ppu ppu_scroll
data modify storage nes:global arg2 set value 0b11111111111111
execute if score !ppu_reg_temp2 math matches 16384.. store result storage nes:ppu ppu_scroll int 1 run function nes:util/bitwise/and

# swap ptr (ptr = 1 - ptr)
execute store result score !ppu_reg_temp math run data get storage nes:ppu w_latch
scoreboard players set !ppu_reg_temp2 math 1
execute store result storage nes:ppu w_latch int 1 run scoreboard players operation !ppu_reg_temp2 math -= !ppu_reg_temp math