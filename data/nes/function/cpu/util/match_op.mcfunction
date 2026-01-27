$data modify storage nes:cpu opcomb set from storage nes:cpu op2comb[$(op)]
execute store result score !cpu_op_bytes math run data get storage nes:cpu opcomb.bytes