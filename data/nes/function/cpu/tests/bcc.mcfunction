# set and load program
data modify storage nes:cpu program set value [0x90, 66, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# set passing
data modify storage nes:cpu test_pass set value true

# check values (cycles is 3 from bcc and 7 from brk)
execute unless data storage nes:cpu {cycles:10} run tellraw @a [{"text":"Test bcc failed: cpu cycle count is ","color":"red"},{storage:"nes:cpu",nbt:"cycles","color":"red"},{"text":" instead of 3.","color":"red"}]
execute unless data storage nes:cpu {cycles:10} run data modify storage nes:cpu test_pass set value false

execute unless data storage nes:cpu {pc:32837} run tellraw @a [{"text":"Test bcc failed: cpu pc is ","color":"red"},{storage:"nes:cpu",nbt:"pc","color":"red"},{"text":" instead of 69.","color":"red"}]
execute unless data storage nes:cpu {pc:32837} run data modify storage nes:cpu test_pass set value false

# output yes :D
execute if data storage nes:cpu {test_pass:true} run tellraw @a {"text":"Test bcc passed!","color":"green"}