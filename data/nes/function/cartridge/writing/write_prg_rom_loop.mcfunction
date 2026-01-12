# cancel if prg index >= prg size
execute if score !prg_idx math >= !prg_rom_size math run return 0

# add from raw to program
$data modify storage nes:cpu program append from storage nes:cartridge raw[$(raw_idx)]

# increment both the ram index and program index
execute store result storage nes:cartridge prg_idx int 1 run scoreboard players operation !prg_idx math += !one math
execute store result storage nes:cartridge raw_idx int 1 run scoreboard players operation !raw_idx math += !one math

# continue loop
function nes:cartridge/writing/write_prg_rom_loop with storage nes:cartridge