# get ram index based on mode
execute if data storage nes:cpu {op:0xC9} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0xC5} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0xD5} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0xCD} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0xDD} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx
execute if data storage nes:cpu {op:0xD9} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy
execute if data storage nes:cpu {op:0xC1} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indx
execute if data storage nes:cpu {op:0xD1} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indy

# set temp values from register a and mem
execute store result score !cpu_temp math run data get storage nes:cpu a_reg
execute store result score !cpu_temp2 math run function nes:bus/mem_read with storage nes:bus

# add
execute store result storage nes:cpu cpu_temp int 1 run scoreboard players operation !cpu_temp math -= !cpu_temp2 math

# convert *scoreboards* to signed for simpler carry flag logic (also revert cpu_temp back)
scoreboard players operation !cpu_temp math += !cpu_temp2 math

execute if score !cpu_temp math matches 128.. run scoreboard players operation !cpu_temp math -= !256 math
execute if score !cpu_temp2 math matches 128.. run scoreboard players operation !cpu_temp2 math -= !256 math

# carry flag logic
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp math >= !cpu_temp2 math run data modify storage nes:global arg2 set value 1
execute if score !cpu_temp math >= !cpu_temp2 math store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp math >= !cpu_temp2 math run data modify storage nes:global arg2 set value 0b11111110
execute unless score !cpu_temp math >= !cpu_temp2 math store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# update zn flags
data modify storage nes:cpu flag_comp set from storage nes:cpu cpu_temp
function nes:cpu/util/update_zn

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc