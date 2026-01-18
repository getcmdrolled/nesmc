# this is basically a second bus system for the ppu
# bus gets asked to write 0x2002 (8194), it sends that directly to ppu and the ppu sees it's write only and returns
execute store result score !ppu_addr math run data get storage nes:ppu ppu_idx

# return on read-only address (0x2002)
execute if score !ppu_addr math matches 8194 run return 0

# writing ppu_data does the ctrl increment logic
execute if score !ppu_addr math matches 8199 run function nes:ppu/register/ctrl_increment

# writing oam_data increments oam_addr
execute if score !ppu_addr math matches 8196 store result score !ppu_ram_temp math run data get storage nes:ppu oam_addr
execute if score !ppu_addr math matches 8196 store result storage nes:ppu oam_addr int 1 run scoreboard players operation !ppu_ram_temp math += !one math

# writable registers
execute if score !ppu_addr math matches 8192 run return run data modify storage nes:ppu ctrl_reg set from storage nes:ppu arg1
execute if score !ppu_addr math matches 8193 run return run data modify storage nes:ppu mask_reg set from storage nes:ppu arg1
execute if score !ppu_addr math matches 8195 run return run data modify storage nes:ppu oam_addr set from storage nes:ppu arg1
execute if score !ppu_addr math matches 8196 run return run data modify storage nes:ppu oam_data set from storage nes:ppu arg1
execute if score !ppu_addr math matches 8197 run return run function nes:ppu/register/scroll_update
execute if score !ppu_addr math matches 8198 run return run function nes:ppu/register/addr_update
execute if score !ppu_addr math matches 8199 run return run data modify storage nes:ppu ppu_data set from storage nes:ppu arg1

# chr rom (will never get accessed by the normal bus)
execute if score !ppu_addr math matches 0..8191 run function nes:ppu/ram/chr_rom
execute if score !ppu_addr math matches 0..8191 run return run function nes:ppu/ram/chr_rom_write with storage nes:ppu

# vram (also wont be accessed due to mirroring)
execute if score !ppu_addr math matches 8192..16127 run function nes:ppu/ram/vram
execute if score !ppu_addr math matches 8192..16127 run return run function nes:ppu/ram/vram_write with storage nes:ppu