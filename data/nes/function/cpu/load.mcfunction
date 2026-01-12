# reset cpu unless skipinit is set to true
execute unless data storage nes:cpu {skipinit:1} run function nes:init

# reset skipinit
data modify storage nes:cpu skipinit set value 0

# initial values for both indexes (ram index is set to the pc which is set to the reset vector)
execute store result storage nes:cpu prg_idx int 1 run scoreboard players set !prg_idx math 0
execute store result score !ram_idx math run data get storage nes:cpu pc
data modify storage nes:bus bus_idx set from storage nes:cpu pc

# do loop
function nes:cpu/load_loop with storage nes:cpu