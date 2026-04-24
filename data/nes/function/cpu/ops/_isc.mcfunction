# INC
data modify storage nes:bus bus_idx set from storage nes:cpu modeout
execute store result score !cpu_temp math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !cpu_temp math += !1 math
execute if score !cpu_temp math = !256 math run scoreboard players set !cpu_temp math 0
execute store result storage nes:bus arg1 int 1 run scoreboard players get !cpu_temp math
function nes:bus/mem_write

# SBC
data modify storage nes:cpu cpu_temp set from storage nes:cpu a_reg
scoreboard players operation !cpu_temp2 math = !cpu_temp math
execute store result score !cpu_temp math run data get storage nes:cpu a_reg
data modify storage nes:global arg2 set value 0xFF
execute store result storage nes:cpu cpu_temp2 int 1 run function nes:util/bitwise/xor
scoreboard players operation !cpu_temp math -= !cpu_temp2 math
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 1
execute store result score !cpu_temp2 math run function nes:util/bitwise/and
scoreboard players operation !cpu_temp3 math = !1 math
scoreboard players operation !cpu_temp3 math -= !cpu_temp2 math
scoreboard players operation !cpu_temp math -= !cpu_temp3 math
scoreboard players operation !cpu_temp2 math = !cpu_temp math
execute if score !cpu_temp math matches 256.. run scoreboard players operation !cpu_temp2 math -= !256 math
execute if score !cpu_temp math matches ..-1 run scoreboard players operation !cpu_temp2 math += !256 math
execute store result storage nes:cpu a_reg int 1 run scoreboard players get !cpu_temp2 math
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp math matches 0.. run data modify storage nes:global arg2 set value 1
execute if score !cpu_temp math matches 0.. store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp math matches 0.. run data modify storage nes:global arg2 set value 0b11111110
execute unless score !cpu_temp math matches 0.. store result storage nes:cpu status int 1 run function nes:util/bitwise/and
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
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp2 math matches 128 run data modify storage nes:global arg2 set value 0b01000000
execute if score !cpu_temp2 math matches 128 store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp2 math matches 128 run data modify storage nes:global arg2 set value 0b10111111
execute unless score !cpu_temp2 math matches 128 store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# update zn flags
data modify storage nes:cpu flag_comp set from storage nes:cpu a_reg
function nes:cpu/util/update_zn