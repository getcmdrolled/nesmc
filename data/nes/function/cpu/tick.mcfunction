execute if data storage nes:global {debug:1} if data storage nes:cpu {debug:1} run function nes:cpu/logging/loggerp1

# get and run
data modify storage nes:bus bus_idx set from storage nes:cpu pc
execute store result storage nes:cpu op int 1 run function nes:bus/mem_read with storage nes:bus

function nes:cpu/util/match_op with storage nes:cpu

execute store result score !cpu_pc math run data get storage nes:cpu pc
execute store result storage nes:cpu pc int 1 run scoreboard players operation !cpu_pc math += !1 math
scoreboard players operation !cpu_op_bytes math -= !1 math

function nes:cpu/util/run_op with storage nes:cpu opcomb
function nes:cpu/util/cycles

# sample interrupts
function nes:cpu/util/sample_interrupts

# do delayed i register from plp, cli, sei
execute if score !cpu_delayed_i math matches 1 run data modify storage nes:global arg2 set from storage nes:cpu status
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:4} run data modify storage nes:global arg1 set value 0b00000100
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:4} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:0} run data modify storage nes:global arg1 set value 0b11111011
execute if score !cpu_delayed_i math matches 1 if data storage nes:cpu {delayed_i:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/and
execute if score !cpu_delayed_i math matches 1 run scoreboard players operation !cpu_delayed_i math -= !1 math

execute if data storage nes:global {debug:1} if data storage nes:cpu {debug:1} run function nes:cpu/logging/loggerp2