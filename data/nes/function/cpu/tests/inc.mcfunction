# set and load program
data modify storage nes:cpu program set value [0xE6, 67, 0x00]
function nes:cpu/run_test

# set additional starting value
data modify storage nes:bus bus_idx set value 67
data modify storage nes:bus arg1 set value 41
function nes:bus/mem_write with storage nes:bus
# run
function nes:cpu/util/run_until_brk

# check values
data modify storage nes:bus bus_idx set value 67
execute store result storage nes:cpu test_comp int 1 run function nes:bus/mem_read with storage nes:bus
execute if data storage nes:cpu {test_comp:42} run tellraw @a {"text":"Test inc passed!","color":"green"}
execute unless data storage nes:cpu {test_comp:42} run tellraw @a [{"text":"Test inc failed: cpu ram #67 is ","color":"red"},{storage:"nes:cpu",nbt:"register_x","color":"red"},{"text":" instead of 42.","color":"red"}]