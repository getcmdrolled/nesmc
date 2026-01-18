# set and load program
data modify storage nes:cpu program set value [0xA9, 67, 0x48, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# set passing
data modify storage nes:cpu test_pass set value true

# check values

data modify storage nes:bus bus_idx set value 509
execute store result storage nes:cpu test_comp int 1 run function nes:bus/mem_read with storage nes:bus
execute unless data storage nes:cpu {test_comp:67} run tellraw @a [{"text":"Test pha failed: stack data is ","color":"red"},{storage:"nes:cpu",nbt:"test_comp","color":"red"},{"text":" instead of 67.","color":"red"}]
execute unless data storage nes:cpu {test_comp:67} run data modify storage nes:cpu test_pass set value false

execute unless data storage nes:cpu {sp:252} run tellraw @a [{"text":"Test pha failed: stack pointer is ","color":"red"},{storage:"nes:cpu",nbt:"sp","color":"red"},{"text":" instead of 252.","color":"red"}]
execute unless data storage nes:cpu {sp:252} run data modify storage nes:cpu test_pass set value false

# output yes :D
execute if data storage nes:cpu {test_pass:true} run tellraw @a {"text":"Test pha passed!","color":"green"}