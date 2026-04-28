function nes:ppu/screen/rendering/background/render_background
function nes:ppu/screen/rendering/sprites/render_sprites

# update screen
execute as @e[type=item_display,tag=screen] run data modify entity @s item.components."minecraft:custom_model_data".colors set from storage nes:ppu screen