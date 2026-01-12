# set and load program
data modify storage nes:cpu program set value [0x90, 66, 0x00]
function nes:cpu/run_test

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {pc:32837} run tellraw @a {"text":"Test bcc passed!","color":"green"}
execute unless data storage nes:cpu {pc:32837} run tellraw @a [{"text":"Test bcc failed: cpu pc is ","color":"red"},{storage:"nes:cpu",nbt:"pc","color":"red"},{"text":" instead of 69.","color":"red"}]