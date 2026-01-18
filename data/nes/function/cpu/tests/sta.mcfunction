# set and load program
data modify storage nes:cpu program set value [0xA9, 69, 0x85, 67, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# check values
data modify storage nes:bus bus_idx set value 67
execute store result storage nes:cpu test_comp int 1 run function nes:bus/mem_read with storage nes:bus
execute if data storage nes:cpu {test_comp:69} run tellraw @a {"text":"Test sta passed!","color":"green"}
execute unless data storage nes:cpu {test_comp:69} run tellraw @a [{"text":"Test sta failed: ram data is ","color":"red"},{storage:"nes:cpu",nbt:"test_comp","color":"red"},{"text":" instead of 69.","color":"red"}]