# set and load program
data modify storage nes:cpu program set value [0x6C, 0x10, 0x10, 0x00]
function nes:cpu/test_init

# set preset ram values
data modify storage nes:bus bus_idx set value 4112
data modify storage nes:bus arg1 set value 0x54
function nes:bus/mem_write with storage nes:bus
data modify storage nes:bus bus_idx set value 4113
data modify storage nes:bus arg1 set value 0xA4
function nes:bus/mem_write with storage nes:bus

# run
function nes:cpu/util/run_until_brk

# check values
execute if data storage nes:cpu {pc:42069} run tellraw @a {"text":"Test jmp_ind passed!","color":"green"}
execute unless data storage nes:cpu {pc:42069} run tellraw @a [{"text":"Test jmp_ind failed: cpu pc is ","color":"red"},{storage:"nes:cpu",nbt:"pc","color":"red"},{"text":" instead of 42069.","color":"red"}]