# set and load program
data modify storage nes:cpu program set value [0xA9, 68, 0x4A, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {a_reg:34} run tellraw @a {"text":"Test lsr passed!","color":"green"}
execute unless data storage nes:cpu {a_reg:34} run tellraw @a [{"text":"Test lsr failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"a_reg","color":"red"},{"text":" instead of 34.","color":"red"}]