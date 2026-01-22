function nes:ppu/ram/oam_data

execute store result score !ppu_ram_temp2 math run data get storage nes:ppu oam_addr
scoreboard players operation !ppu_ram_temp2 math += !1 math
execute store result storage nes:ppu oam_addr int 1 run scoreboard players operation !ppu_ram_temp2 math %= !256 math
$data modify storage nes:ppu oam_data[$(mirror_addr)] set from storage nes:ppu arg1