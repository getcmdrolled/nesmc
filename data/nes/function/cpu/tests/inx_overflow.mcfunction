# set and load program
data modify storage nes:cpu program set value [0xE8, 0xE8, 0x00]
function nes:cpu/test_init

# set additional starting value
data modify storage nes:cpu x_reg set value 0xff

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {x_reg:1} run tellraw @a {"text":"Test inx_overflow passed!","color":"green"}
execute unless data storage nes:cpu {x_reg:1} run tellraw @a [{"text":"Test inx_overflow failed: cpu register x is ","color":"red"},{storage:"nes:cpu",nbt:"x_reg","color":"red"},{"text":" instead of 1.","color":"red"}]