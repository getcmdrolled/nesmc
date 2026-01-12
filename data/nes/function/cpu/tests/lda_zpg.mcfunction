# set and load program
data modify storage nes:cpu program set value [0xA5, 67, 0x00]
function nes:cpu/run_test

# preset ram value
data modify storage nes:bus bus_idx set value 67
data modify storage nes:bus arg1 set value 69
function nes:bus/mem_write with storage nes:bus

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {register_a:69} run tellraw @a {"text":"Test lda_zpg passed!","color":"green"}
execute unless data storage nes:cpu {register_a:69} run tellraw @a [{"text":"Test lda_zpg failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"register_a","color":"red"},{"text":" instead of 69.","color":"red"}]