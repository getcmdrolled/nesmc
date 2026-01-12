# set and load program
data modify storage nes:cpu program set value [0xA9, 34, 0x38, 0x2A, 0x00]
function nes:cpu/run_test

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {register_a:69} run tellraw @a {"text":"Test rol passed!","color":"green"}
execute unless data storage nes:cpu {register_a:69} run tellraw @a [{"text":"Test rol failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"register_a","color":"red"},{"text":" instead of 68.","color":"red"}]