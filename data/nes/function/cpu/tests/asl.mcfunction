# set and load program
data modify storage nes:cpu program set value [0xA9, 34, 0x0A, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {a_reg:68} run tellraw @a {"text":"Test asl passed!","color":"green"}
execute unless data storage nes:cpu {a_reg:68} run tellraw @a [{"text":"Test asl failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"a_reg","color":"red"},{"text":" instead of 68.","color":"red"}]