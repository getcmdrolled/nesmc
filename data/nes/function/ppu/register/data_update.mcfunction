execute store result score !ppu_addr2 math run data get storage nes:ppu addr_reg
data modify storage nes:ppu ppu_idx set from storage nes:ppu addr_reg

function nes:ppu/register/ctrl_increment

# chr rom
execute if score !ppu_addr2 math matches 0..8191 run return 0

# vram
execute if score !ppu_addr2 math matches 8192..16127 run function nes:ppu/ram/vram
execute if score !ppu_addr2 math matches 8192..16127 run return run function nes:ppu/ram/vram_write with storage nes:ppu

# palette table mirrors
execute if score !ppu_addr2 math matches 16144 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16144 run return run function nes:ppu/ram/palette_table_write with storage nes:ppu
execute if score !ppu_addr2 math matches 16148 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16148 run return run function nes:ppu/ram/palette_table_write with storage nes:ppu
execute if score !ppu_addr2 math matches 16152 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16152 run return run function nes:ppu/ram/palette_table_write with storage nes:ppu
execute if score !ppu_addr2 math matches 16156 run function nes:ppu/ram/palette_table_mirrors
execute if score !ppu_addr2 math matches 16156 run return run function nes:ppu/ram/palette_table_write with storage nes:ppu

# palette table
execute if score !ppu_addr2 math matches 16128..16383 run function nes:ppu/ram/palette_table
execute if score !ppu_addr2 math matches 16128..16383 run return run function nes:ppu/ram/palette_table_write with storage nes:ppu