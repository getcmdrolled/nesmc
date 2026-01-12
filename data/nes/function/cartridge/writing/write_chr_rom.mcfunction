# initial values
execute store result storage nes:cartridge chr_idx int 1 run scoreboard players set !chr_idx math 0
execute store result score !vrom_size math run data get storage nes:cartridge vrom_bytes
execute store result score !raw_idx math run data get storage nes:cartridge vrom_start
data modify storage nes:cartridge raw_idx set from storage nes:cartridge vrom_start
data modify storage nes:ppu chr_rom set value []

# do loop
function nes:cartridge/writing/write_chr_rom_loop with storage nes:cartridge