data modify storage nes:input controller set from storage nes:input controllers[0]
data modify storage nes:input temp2 set value 0
execute if data storage nes:input {controller:{type:"joypad"}} store result storage nes:input temp2 int 1 run function nes:input/joypad/read
data modify storage nes:input controllers[0] set from storage nes:input controller
return run data get storage nes:input temp2