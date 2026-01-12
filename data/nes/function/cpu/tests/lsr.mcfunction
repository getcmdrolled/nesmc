# set and load program
data modify storage nes:cpu program set value [0xA9, 68, 0x4A, 0x00]
function nes:cpu/run_test

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {register_a:34} run tellraw @a {"text":"Test lsr passed!","color":"green"}
execute unless data storage nes:cpu {register_a:34} run tellraw @a [{"text":"Test lsr failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"register_a","color":"red"},{"text":" instead of 34.","color":"red"}]