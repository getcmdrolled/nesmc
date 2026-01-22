data modify storage nes:bus nmi_before set from storage nes:cpu nmi

scoreboard players operation !ppu_cycles math = !cpu_cycles math
scoreboard players operation !ppu_cycles math *= !3 math
function nes:ppu/tick

data modify storage nes:bus nmi_after set from storage nes:cpu nmi

#execute if data storage nes:bus {nmi_before:0,nmi_after:0} run function nes:ppu/screen/rendering/background/render_background