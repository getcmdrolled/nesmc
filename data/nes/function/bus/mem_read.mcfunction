# get bus idx as score
execute store result score !bus_idx math run data get storage nes:bus bus_idx

# cpu ram
execute if score !bus_idx math matches 0..8191 run function nes:bus/mem/cpu_ram
execute if score !bus_idx math matches 0..8191 run execute store result storage nes:bus open_bus int 1 run function nes:bus/mem/cpu_ram_read with storage nes:bus

# ppu stuff
execute if score !bus_idx math matches 8192..16383 run function nes:bus/mem/ppu
execute if score !bus_idx math matches 8192..16383 run execute store result storage nes:bus open_bus int 1 run function nes:ppu/mem_read
execute if score !bus_idx math matches 16404 run function nes:bus/mem/ppu
execute if score !bus_idx math matches 16404 run execute store result storage nes:bus open_bus int 1 run function nes:ppu/mem_read

# apu (unimplemented)
# execute if score !bus_idx math matches 16384..16403 run 

# input
execute if score !bus_idx math matches 16406 run execute store result storage nes:bus open_bus int 1 run function nes:input/read1
execute if score !bus_idx math matches 16407 run execute store result storage nes:bus open_bus int 1 run function nes:input/read2

# prg rom
execute if score !bus_idx math matches 32768..65535 run function nes:bus/mem/prg_rom
execute if score !bus_idx math matches 32768..65535 run execute store result storage nes:bus open_bus int 1 run function nes:bus/mem/prg_rom_read with storage nes:bus

# open bus
return run data get storage nes:bus open_bus