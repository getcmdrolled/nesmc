execute store result score !bus_idx math run data get storage nes:bus bus_idx

execute if score !bus_idx math <= !cpu_vram_end math run function nes:bus/mem/cpu_vram
execute if score !bus_idx math <= !cpu_vram_end math run return run function nes:bus/mem/cpu_vram_read with storage nes:bus

execute if score !bus_idx math <= !ppu_regs_end math run return 0

execute if score !bus_idx math <= !prg_rom_end math run function nes:bus/mem/prg_rom
execute if score !bus_idx math <= !prg_rom_end math run return run function nes:bus/mem/prg_rom_read with storage nes:bus

return 0