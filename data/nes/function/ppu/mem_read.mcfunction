# this is basically a second bus system for the ppu
# bus gets asked to read 0x2000 (8192), it sends that directly to ppu and the ppu sees it's write only and returns 0
execute store result score !ppu_addr math run data get storage nes:ppu ppu_idx

# return 0 on write-only addresses
execute if score !ppu_addr math matches 8192 run return 0
execute if score !ppu_addr math matches 8193 run return 0
execute if score !ppu_addr math matches 8195 run return 0
execute if score !ppu_addr math matches 8197 run return 0
execute if score !ppu_addr math matches 8198 run return 0
execute if score !ppu_addr math matches 16404 run return 0

# side effect for status register, reading sets write latch to 0
execute if score !ppu_addr math matches 8194 run data modify storage nes:ppu w_latch set value 0
# reading ppu_data does the ctrl increment logic
execute if score !ppu_addr math matches 8199 run function nes:ppu/register/ctrl_increment

# readable registers
execute if score !ppu_addr math matches 8194 run return run data get storage nes:ppu status_reg
execute if score !ppu_addr math matches 8196 run return run data get storage nes:ppu oam_data
execute if score !ppu_addr math matches 8199 run return run data get storage nes:ppu ppu_data

# chr rom (will never get accessed by the normal bus)
execute if score !ppu_addr math matches 0..8191 run function nes:ppu/ram/chr_rom
execute if score !ppu_addr math matches 0..8191 run return run function nes:ppu/ram/chr_rom_read with storage nes:ppu

# vram (also wont be accessed due to mirroring)
execute if score !ppu_addr math matches 8192..16127 run function nes:ppu/ram/vram
execute if score !ppu_addr math matches 8192..16127 run return run function nes:ppu/ram/vram_read with storage nes:ppu