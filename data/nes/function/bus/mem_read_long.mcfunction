# set scoreboard value to storage value for future use
execute store result score !ram_idx math run data get storage nes:bus bus_idx

# read with preexisting ram_idx
execute store result score !ram_low math run function nes:bus/mem_read with storage nes:bus

# increment ram_idx for the high byte
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !ram_idx math += !one math

# read high byte
execute store result score !ram_high math run function nes:bus/mem_read with storage nes:bus

# multiply high byte by 2^8 (size of a byte) to replicate a left shift
scoreboard players operation !ram_high math *= !twofiftysix math

# add together the shifted high byte and the low byte and return in the same line
return run scoreboard players operation !ram_high math += !ram_low math