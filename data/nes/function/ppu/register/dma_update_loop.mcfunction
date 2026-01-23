$data modify storage nes:ppu oam_data append from storage nes:cpu ram[$(oam_temp)]

execute store result score !ppu_temp math run data get storage nes:ppu oam_temp
execute store result storage nes:ppu oam_temp int 1 run scoreboard players operation !ppu_temp math += !1 math

execute store result score !ppu_temp math run data get storage nes:ppu oam_addr
execute store result storage nes:ppu oam_addr int 1 run scoreboard players operation !ppu_temp math += !1 math

execute unless score !ppu_temp math matches 256.. run function nes:ppu/register/dma_update_loop with storage nes:ppu