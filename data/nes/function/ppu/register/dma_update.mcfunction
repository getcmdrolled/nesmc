data modify storage nes:ppu oam_temp set from storage nes:ppu arg1
data modify storage nes:ppu oam_addr set value 0

data modify storage nes:ppu oam_data set value []

function nes:ppu/register/dma_update_loop with storage nes:ppu