# initial values
execute store result storage nes:cartridge prg_idx int 1 run scoreboard players set !prg_idx math 0
execute store result score !prg_rom_size math run data get storage nes:cartridge prg_rom_bytes
execute store result score !raw_idx math run data get storage nes:cartridge prg_rom_start
data modify storage nes:cartridge raw_idx set from storage nes:cartridge prg_rom_start
data modify storage nes:cpu program set value []

# do loop
function nes:cartridge/writing/write_prg_rom_loop with storage nes:cartridge