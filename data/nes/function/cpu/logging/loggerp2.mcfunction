# append op
data modify storage nes:cpu log_temp set from storage nes:cpu op
function nes:cpu/logging/temp_hex_match with storage nes:cpu

# set log pc for arguments
scoreboard players operation !log_pc math = !old_pc math

# get op bytes from op
function nes:cpu/logging/op_bytes_match with storage nes:cpu

# add args based on op bytes pc changed
data modify storage nes:cpu log_args set value []
execute if score !log_bytes math matches 1 run data modify storage nes:cpu log_out append value {"text":"      ","color":"white"}
execute if score !log_bytes math matches 2..3 run function nes:cpu/logging/arg
execute if score !log_bytes math matches 2 run data modify storage nes:cpu log_out append value {"text":"   ","color":"white"}
execute if score !log_bytes math matches 3 run function nes:cpu/logging/arg
data modify storage nes:cpu log_out append value {"text":"  ","color":"white"}

# yoink pneumonic for assembly equivalent
function nes:cpu/logging/op_pneumonic_match with storage nes:cpu
data modify storage nes:cpu log_out append value {"text":" ","color":"white"}

# get and apply mode for assembly equivalent
function nes:cpu/logging/op_mode_match with storage nes:cpu

execute if data storage nes:cpu {log_mode:"abs"} run function nes:cpu/logging/modes/abs
execute if data storage nes:cpu {log_mode:"absx"} run function nes:cpu/logging/modes/absx
execute if data storage nes:cpu {log_mode:"absy"} run function nes:cpu/logging/modes/absy
execute if data storage nes:cpu {log_mode:"acc"} run function nes:cpu/logging/modes/acc
execute if data storage nes:cpu {log_mode:"imm"} run function nes:cpu/logging/modes/imm
execute if data storage nes:cpu {log_mode:"imp"} run function nes:cpu/logging/modes/imp
execute if data storage nes:cpu {log_mode:"ind"} run function nes:cpu/logging/modes/ind
execute if data storage nes:cpu {log_mode:"indx"} run function nes:cpu/logging/modes/indx
execute if data storage nes:cpu {log_mode:"indy"} run function nes:cpu/logging/modes/indy
execute if data storage nes:cpu {log_mode:"rel"} run function nes:cpu/logging/modes/rel
execute if data storage nes:cpu {log_mode:"zpg"} run function nes:cpu/logging/modes/zpg
execute if data storage nes:cpu {log_mode:"zpgx"} run function nes:cpu/logging/modes/zpgx
execute if data storage nes:cpu {log_mode:"zpgy"} run function nes:cpu/logging/modes/zpgy

# log registers
data modify storage nes:cpu log_out append value {"text":"A:","color":"white"}
data modify storage nes:cpu log_temp set from storage nes:cpu log_a
function nes:cpu/logging/temp_hex_match with storage nes:cpu
data modify storage nes:cpu log_out append value {"text":" X:","color":"white"}
data modify storage nes:cpu log_temp set from storage nes:cpu log_x
function nes:cpu/logging/temp_hex_match with storage nes:cpu
data modify storage nes:cpu log_out append value {"text":" Y:","color":"white"}
data modify storage nes:cpu log_temp set from storage nes:cpu log_y
function nes:cpu/logging/temp_hex_match with storage nes:cpu
data modify storage nes:cpu log_out append value {"text":" P:","color":"white"}
data modify storage nes:cpu log_temp set from storage nes:cpu log_status
function nes:cpu/logging/temp_hex_match with storage nes:cpu
data modify storage nes:cpu log_out append value {"text":" SP:","color":"white"}
data modify storage nes:cpu log_temp set from storage nes:cpu log_sp
function nes:cpu/logging/temp_hex_match with storage nes:cpu

# log the final output
tellraw @a {storage:"nes:cpu",nbt:"log_out",interpret:true}