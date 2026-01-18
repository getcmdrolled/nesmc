# set ram index to push to based on stack pointer, starting at 0x0100 then write it
execute store result score !ram_temp math run data get storage nes:cpu sp
execute store result storage nes:bus bus_idx int 1 run scoreboard players operation !ram_temp math += !256 math
function nes:bus/mem_write with storage nes:bus

# decrement sp
execute store result score !ram_temp math run data get storage nes:cpu sp
scoreboard players operation !ram_temp math -= !1 math
execute store result storage nes:cpu sp int 1 run scoreboard players operation !ram_temp math %= !256 math