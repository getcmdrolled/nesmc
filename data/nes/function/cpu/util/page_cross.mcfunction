# get high byte of new
data modify storage nes:global arg1 set from storage nes:cpu pgcross
data modify storage nes:global arg2 set value 0xFF00
execute store result score !pg_cross_temp math run function nes:util/bitwise/and

# get high byte of old
data modify storage nes:global arg1 set from storage nes:cpu pgcross2
data modify storage nes:global arg2 set value 0xFF00
execute store result score !pg_cross_temp2 math run function nes:util/bitwise/and

# set page_cross if it crosses a page
execute if score !pg_cross_temp math = !pg_cross_temp2 math run data modify storage nes:cpu page_cross set value 0
execute unless score !pg_cross_temp math = !pg_cross_temp2 math run data modify storage nes:cpu page_cross set value 1