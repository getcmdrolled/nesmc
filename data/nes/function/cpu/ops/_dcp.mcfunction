# DEC
data modify storage nes:bus bus_idx set from storage nes:cpu modeout
execute store result score !cpu_temp math run function nes:bus/mem_read with storage nes:bus
scoreboard players operation !cpu_temp math -= !1 math
execute if score !cpu_temp math matches -1 run scoreboard players set !cpu_temp math 255
execute store result storage nes:bus arg1 int 1 run scoreboard players get !cpu_temp math
function nes:bus/mem_write

# CMP
execute store result score !cpu_temp2 math run data get storage nes:cpu a_reg
execute store result storage nes:cpu cpu_temp int 1 run scoreboard players operation !cpu_temp2 math -= !cpu_temp math
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp2 math >= !0 math run data modify storage nes:global arg2 set value 1
execute if score !cpu_temp2 math >= !0 math store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp2 math >= !0 math run data modify storage nes:global arg2 set value 0b11111110
execute unless score !cpu_temp2 math >= !0 math store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# update zn flags
data modify storage nes:cpu flag_comp set from storage nes:cpu cpu_temp
function nes:cpu/util/update_zn