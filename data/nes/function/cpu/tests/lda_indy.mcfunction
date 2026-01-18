# set and load program
data modify storage nes:cpu program set value [0xB1, 67, 0x00]
function nes:cpu/test_init

# preset values
data modify storage nes:bus bus_idx set value 67
data modify storage nes:bus arg1 set value 0x53
function nes:bus/mem_write with storage nes:bus
data modify storage nes:bus bus_idx set value 68
data modify storage nes:bus arg1 set value 0x10
function nes:bus/mem_write with storage nes:bus
data modify storage nes:bus bus_idx set value 4184
data modify storage nes:bus arg1 set value 69
function nes:bus/mem_write with storage nes:bus
data modify storage nes:cpu y_reg set value 5

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {a_reg:69} run tellraw @a {"text":"Test lda_indy passed!","color":"green"}
execute unless data storage nes:cpu {a_reg:69} run tellraw @a [{"text":"Test lda_indy failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"a_reg","color":"red"},{"text":" instead of 69.","color":"red"}]