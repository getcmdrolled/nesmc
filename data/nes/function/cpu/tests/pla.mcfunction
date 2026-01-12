# set and load program
data modify storage nes:cpu program set value [0x68, 0x00]
function nes:cpu/run_test

# preset values
data modify storage nes:bus bus_idx set value 511
data modify storage nes:bus arg1 set value 67
function nes:bus/mem_write with storage nes:bus
data modify storage nes:cpu sp set value 254

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {register_a:67} run tellraw @a {"text":"Test pla passed!","color":"green"}
execute unless data storage nes:cpu {register_a:67} run tellraw @a [{"text":"Test pla failed: register a is ","color":"red"},{storage:"nes:cpu",nbt:"register_a","color":"red"},{"text":" instead of 67.","color":"red"}]