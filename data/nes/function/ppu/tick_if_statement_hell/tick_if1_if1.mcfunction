data modify storage nes:global arg1 set from storage nes:ppu ctrl_reg
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:ppu cmp int 1 run function nes:util/bitwise/and

execute if data storage nes:ppu {cmp:128} run function nes:ppu/tick_if_statement_hell/tick_if1_if1_if1