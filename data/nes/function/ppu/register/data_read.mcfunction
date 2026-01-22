execute store result score !ppu_addr2 math run data get storage nes:ppu addr_reg
data modify storage nes:ppu ppu_idx set from storage nes:ppu addr_reg

function nes:ppu/register/ctrl_increment

# chr rom
execute if score !ppu_addr2 math matches 0..8191 run data modify storage nes:ppu data_read_out set from storage nes:ppu data_buffer
execute if score !ppu_addr2 math matches 0..8191 run function nes:ppu/ram/chr_rom
execute if score !ppu_addr2 math matches 0..8191 store result storage nes:ppu data_buffer int 1 run function nes:ppu/ram/chr_rom_read with storage nes:ppu
execute if score !ppu_addr2 math matches 0..8191 run return run data get storage nes:ppu data_read_out

# vram
execute if score !ppu_addr2 math matches 8192..16127 run data modify storage nes:ppu data_read_out set from storage nes:ppu data_buffer
execute if score !ppu_addr2 math matches 8192..16127 run function nes:ppu/ram/vram
execute if score !ppu_addr2 math matches 8192..16127 run function nes:ppu/ram/vram_read with storage nes:ppu
execute if score !ppu_addr2 math matches 8192..16127 run return run data get storage nes:ppu data_read_out

# palette table mirrors
execute if score !ppu_addr2 math matches 16144 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16144 run return run function nes:ppu/ram/palette_table_read with storage nes:ppu
execute if score !ppu_addr2 math matches 16148 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16148 run return run function nes:ppu/ram/palette_table_read with storage nes:ppu
execute if score !ppu_addr2 math matches 16152 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16152 run return run function nes:ppu/ram/palette_table_read with storage nes:ppu
execute if score !ppu_addr2 math matches 16156 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16156 run return run function nes:ppu/ram/palette_table_read with storage nes:ppu

# palette table
execute if score !ppu_addr2 math matches 16128..16383 run function nes:ppu/ram/palette_table
execute if score !ppu_addr2 math matches 16128..16383 run return run function nes:ppu/ram/palette_table_read with storage nes:ppu