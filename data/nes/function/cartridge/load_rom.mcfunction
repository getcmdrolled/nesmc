# get and compare nes tag
data modify storage nes:cartridge cmp set from storage nes:cartridge raw[0]
data modify storage nes:cartridge cmp2 set from storage nes:cartridge raw[1]
data modify storage nes:cartridge cmp3 set from storage nes:cartridge raw[2]
data modify storage nes:cartridge cmp4 set from storage nes:cartridge raw[3]

execute unless data storage nes:cartridge {cmp:0x4E,cmp2:0x45,cmp3:0x53,cmp4:0x1A} run tellraw @a "Cartridge failed to load: rom is not iNES format"
execute unless data storage nes:cartridge {cmp:0x4E,cmp2:0x45,cmp3:0x53,cmp4:0x1A} run return fail

# get some important stuff and clear the rest of header
data modify storage nes:cartridge prg_rom_banks set from storage nes:cartridge raw[4]
data modify storage nes:cartridge chr_banks set from storage nes:cartridge raw[5]
data modify storage nes:cartridge control1 set from storage nes:cartridge raw[6]
data modify storage nes:cartridge control2 set from storage nes:cartridge raw[7]

# make sure iNES is v1
data modify storage nes:global arg1 set from storage nes:cartridge control2
data modify storage nes:global arg2 set value 0b1100
execute store result score !cartridge_temp math run function nes:util/bitwise/and
execute unless score !cartridge_temp math matches 0 run tellraw @a "Cartridge failed to load: iNES version is not 1.0"
execute unless score !cartridge_temp math matches 0 run return fail

# get mapper value
data modify storage nes:global arg1 set from storage nes:cartridge control1
data modify storage nes:global arg2 set value 0b11110000
execute store result score !cartridge_temp math run function nes:util/bitwise/and

data modify storage nes:global arg1 set from storage nes:cartridge control2
data modify storage nes:global arg2 set value 0b11110000
execute store result score !cartridge_temp2 math run function nes:util/bitwise/and

scoreboard players operation !cartridge_temp math /= !16 math
execute store result storage nes:cartridge mapper int 1 run scoreboard players operation !cartridge_temp math += !cartridge_temp2 math

# get mirroring data
data modify storage nes:global arg1 set from storage nes:cartridge control1
data modify storage nes:global arg2 set value 0b0001
execute store result storage nes:cartridge mirroring int 1 run function nes:util/bitwise/and

# get fourscreen setting
data modify storage nes:global arg1 set from storage nes:cartridge control1
data modify storage nes:global arg2 set value 0b1000
execute store result score !cartridge_temp math run function nes:util/bitwise/and
execute store result storage nes:cartridge fourscreen int 1 run scoreboard players operation !cartridge_temp math /= !8 math

# custom mirroring "enum" for ppu:
# 0: horizontal
# 1: vertical
# 2: four screen
execute if data storage nes:cartridge {fourscreen:0,mirroring:0} run data modify storage nes:ppu mirroring set value 0
execute if data storage nes:cartridge {fourscreen:0,mirroring:1} run data modify storage nes:ppu mirroring set value 1
execute if data storage nes:cartridge {fourscreen:1} run data modify storage nes:ppu mirroring set value 2

# get trainer
data modify storage nes:global arg1 set from storage nes:cartridge control1
data modify storage nes:global arg2 set value 0b0100
execute store result score !cartridge_temp math run function nes:util/bitwise/and
execute store result storage nes:cartridge trainer int 1 run scoreboard players operation !cartridge_temp math /= !4 math

# convert rom banks to bytes
execute store result storage nes:cartridge prg_rom_bytes int 16384 run data get storage nes:cartridge prg_rom_banks
execute store result storage nes:cartridge chr_bytes int 8192 run data get storage nes:cartridge chr_banks

# log found data
tellraw @a [{"text":"cartridge data! \nmapper: ","color":"aqua"}, {storage:"nes:cartridge",nbt:"mapper","color":"gold"}, {"text":"\nmirroring: ","color":"aqua"}, {storage:"nes:cartridge",nbt:"mirroring","color":"gold"}, {"text":"\nfour screen: ","color":"aqua"}, {storage:"nes:cartridge",nbt:"fourscreen","color":"gold"}, {"text":"\nhas trainer: ","color":"aqua"}, {storage:"nes:cartridge",nbt:"trainer","color":"gold"}, {"text":"\nprg rom bytes: ","color":"aqua"}, {storage:"nes:cartridge",nbt:"prg_rom_bytes","color":"gold"}, {"text":"\nchr bytes: ","color":"aqua"}, {storage:"nes:cartridge",nbt:"chr_bytes","color":"gold"}]

# calculate prg rom start
scoreboard players set !cartridge_temp math 16
execute if data storage nes:cartridge {trainer:1} run scoreboard players operation !cartridge_temp math += !512 math
execute store result storage nes:cartridge prg_rom_start int 1 run scoreboard players get !cartridge_temp math

# calculate chr start
scoreboard players operation !cartridge_temp2 math = !cartridge_temp math
execute store result score !cartridge_temp math run data get storage nes:cartridge prg_rom_bytes
execute store result storage nes:cartridge chr_start int 1 run scoreboard players operation !cartridge_temp2 math += !cartridge_temp math

# write roms
function nes:cartridge/writing/write_prg_rom
function nes:cartridge/writing/write_chr_rom