# get ram index based on mode
execute if data storage nes:cpu {op:0xE9} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/imm
execute if data storage nes:cpu {op:0xE5} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpg
execute if data storage nes:cpu {op:0xF5} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/zpgx
execute if data storage nes:cpu {op:0xED} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0xFD} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absx
execute if data storage nes:cpu {op:0xF9} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/absy
execute if data storage nes:cpu {op:0xE1} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indx
execute if data storage nes:cpu {op:0xF1} store result storage nes:bus bus_idx int 1 run function nes:cpu/modes/indy

# store register a for overflow logic
data modify storage nes:cpu cpu_temp set from storage nes:cpu a_reg

# subtract register a and ram while storing ~memory for overflow logic
execute store result score !cpu_temp math run data get storage nes:cpu a_reg
execute store result score !cpu_temp2 math store result storage nes:global arg1 int 1 run function nes:bus/mem_read with storage nes:bus

data modify storage nes:global arg2 set value 0xFF
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/xor

scoreboard players operation !cpu_temp math -= !cpu_temp2 math

# get ~carry
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 1
execute store result score !cpu_temp2 math run function nes:util/bitwise/and

scoreboard players operation !cpu_temp3 math = !1 math
scoreboard players operation !cpu_temp3 math -= !cpu_temp2 math

# subtract ~carry from the difference
scoreboard players operation !cpu_temp math -= !cpu_temp3 math

# clamp value between 0..255 (keeping old value for flags)
scoreboard players operation !cpu_temp2 math = !cpu_temp math
execute if score !cpu_temp math matches 256.. run scoreboard players operation !cpu_temp2 math -= !256 math
execute if score !cpu_temp math matches ..-1 run scoreboard players operation !cpu_temp2 math += !256 math

# store clamped value into register a
execute store result storage nes:cpu a_reg int 1 run scoreboard players get !cpu_temp2 math

# update zn flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn

# carry flag logic: ~(result < $00) or simply result >= $00
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp math matches 0.. run data modify storage nes:global arg2 set value 1
execute if score !cpu_temp math matches 0.. store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp math matches 0.. run data modify storage nes:global arg2 set value 0b11111110
execute unless score !cpu_temp math matches 0.. store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# overflow flag logic: (result ^ A) & (result ^ ~memory) & $80
data modify storage nes:global arg1 set from storage nes:cpu a_reg
data modify storage nes:global arg2 set from storage nes:cpu cpu_temp
execute store result storage nes:cpu cpu_temp int 1 run function nes:util/bitwise/xor

data modify storage nes:global arg2 set from storage nes:cpu cpu_temp2
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/xor

data modify storage nes:global arg1 set from storage nes:cpu cpu_temp
data modify storage nes:global arg2 set from storage nes:cpu cpu_temp2
execute store result storage nes:global arg1 int 1 run function nes:util/bitwise/and

data modify storage nes:global arg2 set value 0x80
execute store result score !cpu_temp2 math run function nes:util/bitwise/and

# store overflow flag
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp2 math matches 128 run data modify storage nes:global arg2 set value 0b01000000
execute if score !cpu_temp2 math matches 128 store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp2 math matches 128 run data modify storage nes:global arg2 set value 0b10111111
execute unless score !cpu_temp2 math matches 128 store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# increment cycle count if page crossed
execute if data storage nes:cpu {page_cross:1} run function nes:cpu/util/cycle_inc