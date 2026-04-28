# this is basically a second bus system for the ppu
# bus gets asked to read 0x2000 (8192), it sends that directly to ppu and the ppu sees it's write only and returns 0
execute store result score !ppu_addr math run data get storage nes:ppu ppu_idx

# logging
execute if data storage nes:global {debug:1} if data storage nes:ppu {debug:1} run function nes:ppu/logging/logger_read

# return 0 on write-only addresses
execute if score !ppu_addr math matches 8192 run return 0
execute if score !ppu_addr math matches 8193 run return 0
execute if score !ppu_addr math matches 8195 run return 0
execute if score !ppu_addr math matches 8197 run return 0
execute if score !ppu_addr math matches 8198 run return 0
execute if score !ppu_addr math matches 16404 run return 0

# readable registers
execute if score !ppu_addr math matches 8194 run return run function nes:ppu/register/status_read
execute if score !ppu_addr math matches 8196 run return run function nes:ppu/ram/oam_data_read with storage nes:ppu
execute if score !ppu_addr math matches 8199 run return run function nes:ppu/register/data_read

# chr rom (will never get accessed by the normal bus)
execute if score !ppu_addr math matches 0..8191 run function nes:ppu/ram/chr_rom
execute if score !ppu_addr math matches 0..8191 run return run function nes:ppu/ram/chr_rom_read with storage nes:ppu

# vram (also wont be accessed due to mirroring)
execute if score !ppu_addr math matches 8192..16127 run function nes:ppu/ram/vram
execute if score !ppu_addr math matches 8192..16127 run return run function nes:ppu/ram/vram_read with storage nes:ppu