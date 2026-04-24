data modify storage nes:input controller set from storage nes:input controllers[0]
execute as @a[tag=input1] if data storage nes:input {controller:{type:"joypad"}} run function nes:input/joypad/handle_player
data modify storage nes:input controllers[0] set from storage nes:input controller
data modify storage nes:input controller set from storage nes:input controllers[1]
execute as @a[tag=input2] if data storage nes:input {controller:{type:"joypad"}} run function nes:input/joypad/handle_player
data modify storage nes:input controllers[1] set from storage nes:input controller