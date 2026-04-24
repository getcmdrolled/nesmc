# AND logic A & X
data modify storage nes:global arg1 set from storage nes:cpu a_reg
data modify storage nes:global arg2 set from storage nes:cpu x_reg
execute store result score !cpu_temp math run function nes:util/bitwise/and

# Subtract IMM
execute store result score !cpu_temp2 math run data get storage nes:cpu modeout
scoreboard players operation !cpu_temp math -= !cpu_temp2 math
execute if score !cpu_temp math matches ..-1 run scoreboard players operation !cpu_temp math += !256 math

# store in X
execute store result storage nes:cpu x_reg int 1 run scoreboard players get !cpu_temp math

# flags (from CMP)
data modify storage nes:global arg1 set from storage nes:cpu status
execute if score !cpu_temp math >= !0 math run data modify storage nes:global arg2 set value 1
execute if score !cpu_temp math >= !0 math store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless score !cpu_temp math >= !0 math run data modify storage nes:global arg2 set value 0b11111110
execute unless score !cpu_temp math >= !0 math store result storage nes:cpu status int 1 run function nes:util/bitwise/and

data modify storage nes:cpu flag_comp set from storage nes:cpu x_reg
function nes:cpu/util/update_zn