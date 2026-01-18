# get cycles from lookup table
$execute store result score !cpu_cycles math run data get storage nes:cpu op2cycles[$(op)]

# add cycles to cpu
execute store result score !cpu_cycles2 math run data get storage nes:cpu cycles
execute store result storage nes:cpu cycles int 1 run scoreboard players operation !cpu_cycles2 math += !cpu_cycles math

# get change in cycles from previous tick
execute store result score !cpu_cycles math run data get storage nes:cpu cycles
execute store result score !cpu_cycles2 math run data get storage nes:cpu last_cycles
scoreboard players operation !cpu_cycles math -= !cpu_cycles2 math

# set last cycles to current cycles
data modify storage nes:cpu last_cycles set from storage nes:cpu cycles

# tick bus
function nes:bus/tick