execute if data storage nes:global {debug:1} run function nes:cpu/logging/loggerp1

# get and match
execute store result storage nes:cpu op int 1 run function nes:cpu/util/get_op
function nes:cpu/util/match_op

# get cycle count (it uses macros very sad)
function nes:cpu/util/cycles with storage nes:cpu

# sample interrupts
function nes:cpu/util/sample_interrupts

# do delayed i register from plp, cli, sei
execute if score !cpu_delayed_i math matches 1 run data modify storage nes:global arg2 set from storage nes:cpu status
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:4} run data modify storage nes:global arg1 set value 0b00000100
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:4} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:0} run data modify storage nes:global arg1 set value 0b11111011
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/and
execute if score !cpu_delayed_i math matches 1 run scoreboard players operation !cpu_delayed_i math -= !1 math

execute if data storage nes:global {debug:1} run function nes:cpu/logging/loggerp2