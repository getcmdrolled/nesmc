# set and load program (SEC is used because sbc treats carry inversely)
data modify storage nes:cpu program set value [0xA9, 69, 0x38, 0xE9, 2, 0x00]
function nes:cpu/run_test

# run
function nes:cpu/util/run_until_brk

# set passing
data modify storage nes:cpu test_pass set value true

# check values
execute unless data storage nes:cpu {register_a:67} run tellraw @a [{"text":"Test sbc failed: cpu register a is ","color":"red"},{storage:"nes:cpu",nbt:"register_a","color":"red"},{"text":" instead of 67.","color":"red"}]
execute unless data storage nes:cpu {register_a:67} run data modify storage nes:cpu test_pass set value false

data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00000001
execute store result storage nes:cpu test_comp int 1 run function nes:util/bitwise/and
execute unless data storage nes:cpu {test_comp:1} run tellraw @a {"text":"Test sbc failed: carry flag is not set.","color":"red"}
execute unless data storage nes:cpu {test_comp:1} run data modify storage nes:cpu test_pass set value false

data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b01000000
execute store result storage nes:cpu test_comp int 1 run function nes:util/bitwise/and
execute unless data storage nes:cpu {test_comp:0} run tellraw @a {"text":"Test sbc failed: overflow flag is set.","color":"red"}
execute unless data storage nes:cpu {test_comp:0} run data modify storage nes:cpu test_pass set value false

# output yes :D
execute if data storage nes:cpu {test_pass:true} run tellraw @a {"text":"Test sbc passed!","color":"green"}