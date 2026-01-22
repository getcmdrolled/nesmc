# init text display
kill @e[tag=screen]
summon item_display 0.5 63.0 -7.5 {"Tags":["screen"],"transformation":{"left_rotation":[0, 0, 0, 1],"right_rotation":[0, 1, 0, 0],"scale":[5.0, 5.0, 5.0],"translation":[-1.22, 2.5, 2.5]},"item":{"id":"minecraft:stick","count":1,"components":{"minecraft:item_model":"nes:screen","minecraft:custom_model_data":{}}}}

# set screen directly to 61440 zero
function nes:ppu/screen/init_raw

# put the screen on the display
execute as @e[type=item_display,tag=screen] run data modify entity @s item.components."minecraft:custom_model_data".colors set from storage nes:ppu screen