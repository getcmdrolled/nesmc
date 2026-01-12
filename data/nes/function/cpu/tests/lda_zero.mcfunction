# set and load program
data modify storage nes:cpu program set value [0xA9, 0, 0x00]
function nes:cpu/run_test

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {status:34} run tellraw @a {"text":"Test lda_zero passed!","color":"green"}
execute unless data storage nes:cpu {status:34} run tellraw @a [{"text":"Test lda_zero failed: cpu status is ","color":"red"},{storage:"nes:cpu",nbt:"status","color":"red"},{"text":" instead of 34.","color":"red"}]