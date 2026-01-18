# set and load program
data modify storage nes:cpu program set value [0xA9, 0, 0x00]
function nes:cpu/test_init

# run
function nes:cpu/util/run_until_brk

# check values
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00000010
execute store result storage nes:cpu test_comp int 1 run function nes:util/bitwise/and
execute if data storage nes:cpu {test_comp:2} run tellraw @a {"text":"Test lda_zero passed!","color":"green"}
execute unless data storage nes:cpu {test_comp:2} run tellraw @a {"text":"Test lda_zero failed: zero flag is not set.","color":"red"}