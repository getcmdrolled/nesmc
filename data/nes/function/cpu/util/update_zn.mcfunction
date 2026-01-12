# load status & set/clear zero flag
data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {flag_comp:0} run data modify storage nes:global arg2 set value 0b00000010
execute if data storage nes:cpu {flag_comp:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless data storage nes:cpu {flag_comp:0} run data modify storage nes:global arg2 set value 0b11111101
execute unless data storage nes:cpu {flag_comp:0} store result storage nes:cpu status int 1 run function nes:util/bitwise/and

# load status but mask it & set/clear negative flag
data modify storage nes:global arg1 set from storage nes:cpu flag_comp
data modify storage nes:global arg2 set value 0b10000000
execute store result storage nes:cpu flag_comp2 int 1 run function nes:util/bitwise/and
data modify storage nes:global arg1 set from storage nes:cpu status
execute if data storage nes:cpu {flag_comp2:128} run data modify storage nes:global arg2 set value 0b10000000
execute if data storage nes:cpu {flag_comp2:128} store result storage nes:cpu status int 1 run function nes:util/bitwise/or
execute unless data storage nes:cpu {flag_comp2:128} run data modify storage nes:global arg2 set value 0b01111111
execute unless data storage nes:cpu {flag_comp2:128} store result storage nes:cpu status int 1 run function nes:util/bitwise/and