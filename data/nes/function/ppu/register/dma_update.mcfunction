execute store result score !ppu_temp math run data get storage nes:ppu arg1
execute store result storage nes:ppu oam_temp int 1 run scoreboard players operation !ppu_temp math *= !256 math
data modify storage nes:ppu oam_addr set value 0

data modify storage nes:ppu oam_data set value []

function nes:ppu/register/dma_update_loop with storage nes:ppu

function nes:ppu/screen/rendering/sprites/render_sprites