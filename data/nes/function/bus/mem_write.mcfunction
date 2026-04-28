# get bus idx as score
execute store result score !bus_idx math run data get storage nes:bus bus_idx

# cpu ram
execute if score !bus_idx math matches 0..8191 run function nes:bus/mem/cpu_ram
execute if score !bus_idx math matches 0..8191 run return run function nes:bus/mem/cpu_ram_write with storage nes:bus

# ppu stuff
execute if score !bus_idx math matches 8192..16383 run function nes:bus/mem/ppu
execute if score !bus_idx math matches 8192..16383 run return run function nes:ppu/mem_write
execute if score !bus_idx math matches 16404 run function nes:bus/mem/ppu
execute if score !bus_idx math matches 16404 run return run function nes:ppu/mem_write

# apu (unimplemented)
execute if score !bus_idx math matches 16384..16403 run return 0

# input
execute if score !bus_idx math matches 16406 run return run function nes:input/write

# prg rom
execute if score !bus_idx math matches 32768..65535 run function nes:bus/mem/prg_rom
execute if score !bus_idx math matches 32768..65535 run return run function nes:bus/mem/prg_rom_write