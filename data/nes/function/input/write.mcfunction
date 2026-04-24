data modify storage nes:input controller set from storage nes:input controllers[0]
data modify storage nes:input arg1 set from storage nes:bus arg1
execute if data storage nes:input {controller:{type:"joypad"}} run function nes:input/joypad/write
data modify storage nes:input controllers[0] set from storage nes:input controller
data modify storage nes:input controller set from storage nes:input controllers[1]
data modify storage nes:input arg1 set from storage nes:bus arg1
execute if data storage nes:input {controller:{type:"joypad"}} run function nes:input/joypad/write
data modify storage nes:input controllers[1] set from storage nes:input controller