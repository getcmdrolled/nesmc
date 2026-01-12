# set and load program
data modify storage nes:cpu program set value [0xA9, 0b1100, 0x29, 0b1010, 0x00]
function nes:cpu/run_test

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {register_a:0b1000} run tellraw @a {"text":"Test and passed!","color":"green"}
execute unless data storage nes:cpu {register_a:0b1000} run tellraw @a [{"text":"Test and failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"register_a","color":"red"},{"text":" instead of 0b1000.","color":"red"}]