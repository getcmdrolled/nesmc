# add a space
data modify storage nes:cpu log_out append value " "

# get next arg
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !log_pc math += !one math
execute store result storage nes:cpu log_temp int 1 run function nes:bus/mem_read

# append arg, out and to args array
function nes:cpu/logging/arg_hex_match with storage nes:cpu