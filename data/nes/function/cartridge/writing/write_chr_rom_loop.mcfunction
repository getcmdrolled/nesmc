# cancel if prg index >= prg size
execute if score !chr_idx math >= !vrom_size math run return 0

# add from raw to program
$data modify storage nes:ppu chr_rom append from storage nes:cartridge raw[$(raw_idx)]

# increment both the ram index and program index
execute store result storage nes:cartridge chr_idx int 1 run scoreboard players operation !chr_idx math += !one math
execute store result storage nes:cartridge raw_idx int 1 run scoreboard players operation !raw_idx math += !one math

# continue loop
function nes:cartridge/writing/write_chr_rom_loop with storage nes:cartridge