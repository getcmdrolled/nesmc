# set and load program
data modify storage nes:cpu program set value [0xA9, 167, 0x85, 69, 0xA9, 0, 0x24, 69, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# set passing
data modify storage nes:cpu test_pass set value true

# check values
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b01000000
execute store result storage nes:cpu test_comp int 1 run function nes:util/bitwise/and
execute unless data storage nes:cpu {test_comp:0} run tellraw @a {"text":"Test bit failed: overflow flag is set.","color":"red"}
execute unless data storage nes:cpu {test_comp:0} run data modify storage nes:cpu test_pass set value false

data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00000010
execute store result storage nes:cpu test_comp int 1 run function nes:util/bitwise/and
execute unless data storage nes:cpu {test_comp:2} run tellraw @a {"text":"Test bit failed: zero flag is not set.","color":"red"}
execute unless data storage nes:cpu {test_comp:2} run data modify storage nes:cpu test_pass set value false

data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:cpu test_comp int 1 run function nes:util/bitwise/and
execute unless data storage nes:cpu {test_comp:128} run tellraw @a {"text":"Test bit failed: negative flag is not set.","color":"red"}
execute unless data storage nes:cpu {test_comp:128} run data modify storage nes:cpu test_pass set value false

# output yes :D
execute if data storage nes:cpu {test_pass:true} run tellraw @a {"text":"Test bit passed!","color":"green"}