# set and load program
data modify storage nes:cpu program set value [0xA9, 0b1100, 0x29, 0b1010, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {a_reg:0b1000} run tellraw @a {"text":"Test and passed!","color":"green"}
execute unless data storage nes:cpu {a_reg:0b1000} run tellraw @a [{"text":"Test and failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"a_reg","color":"red"},{"text":" instead of 0b1000.","color":"red"}]