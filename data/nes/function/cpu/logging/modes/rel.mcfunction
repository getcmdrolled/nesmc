data modify storage nes:cpu log_out append value {"text":"$","color":"dark_green"}
scoreboard players operation !log_rel_pc math = !old_pc math

# get arg
scoreboard players operation !log_rel_pc2 math = !log_rel_pc math
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !log_rel_pc2 math += !1 math
execute store result score !log_rel_pc2 math run function nes:bus/mem_read

# subtract by 256 if above 128 to make it signed
execute if score !log_rel_pc2 math >= !128 math run scoreboard players operation !log_rel_pc2 math -= !256 math

scoreboard players operation !log_rel_pc math += !2 math
execute store result storage nes:cpu log_temp int 1 run scoreboard players operation !log_rel_pc math += !log_rel_pc2 math

function nes:cpu/logging/temp_long_hex_match with storage nes:cpu
data modify storage nes:cpu log_out2.color set value "dark_green"
data modify storage nes:cpu log_out append from storage nes:cpu log_out2
data modify storage nes:cpu log_out append value {"text":"        ","color":"dark_green"}