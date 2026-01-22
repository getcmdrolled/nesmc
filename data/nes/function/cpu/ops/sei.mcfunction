# delay i register
data modify storage nes:cpu delayed_i set value 0b00000100
scoreboard players set !cpu_delayed_i math 1