# get bus idx as score
execute store result score !bus_idx math run data get storage nes:bus bus_idx

# cpu ram
execute if score !bus_idx math matches ..8191 run function nes:bus/mem/cpu_ram
execute if score !bus_idx math matches ..8191 run return run function nes:bus/mem/cpu_ram_write with storage nes:bus

# ppu stuff
execute if score !bus_idx math matches ..32767 run function nes:bus/mem/ppu
execute if score !bus_idx math matches ..32767 run return run function nes:ppu/mem_write

# prg rom
execute if score !bus_idx math matches ..65535 run function nes:bus/mem/prg_rom
execute if score !bus_idx math matches ..65535 run return run function nes:bus/mem/prg_rom_write with storage nes:bus