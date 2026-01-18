# set and load program
data modify storage nes:cpu program set value [0x4C, 0xff, 0x2f, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {pc:12288} run tellraw @a {"text":"Test jmp_abs passed!","color":"green"}
execute unless data storage nes:cpu {pc:12288} run tellraw @a [{"text":"Test jmp_abs failed: cpu pc is ","color":"red"},{storage:"nes:cpu",nbt:"pc","color":"red"},{"text":" instead of 0x3000.","color":"red"}]