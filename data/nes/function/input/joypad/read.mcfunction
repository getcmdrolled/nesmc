data modify storage nes:input temp set from storage nes:input controller.button_idx

execute store result score !input_temp math run data get storage nes:input controller.button_idx
execute store result storage nes:input controller.button_idx int 1 run scoreboard players operation !input_temp math += !1 math
execute if data storage nes:input {controller:{button_idx:8}} run data modify storage nes:input controller.button_idx set value 0
execute if data storage nes:input {controller:{strobe:true}} run data modify storage nes:input controller.button_idx set value 0
execute if data storage nes:input {controller:{strobe:true}} run data modify storage nes:input temp set value 0

execute if data storage nes:input {temp:0} run return run data get storage nes:input controller.button_status[0]
execute if data storage nes:input {temp:1} run return run data get storage nes:input controller.button_status[1]
execute if data storage nes:input {temp:2} run return run data get storage nes:input controller.button_status[2]
execute if data storage nes:input {temp:3} run return run data get storage nes:input controller.button_status[3]
execute if data storage nes:input {temp:4} run return run data get storage nes:input controller.button_status[4]
execute if data storage nes:input {temp:5} run return run data get storage nes:input controller.button_status[5]
execute if data storage nes:input {temp:6} run return run data get storage nes:input controller.button_status[6]
execute if data storage nes:input {temp:7} run return run data get storage nes:input controller.button_status[7]