# set pc to reset vector
data modify storage nes:bus bus_idx set value 65533
execute store result storage nes:cpu pc int 1 run function nes:bus/mem_read_long