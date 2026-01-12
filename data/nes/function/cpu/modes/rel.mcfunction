# get 1 op
execute store result score !addr_temp math run function nes:cpu/util/get_op

# subtract by 256 if above 128 to make it signed
execute if score !addr_temp math >= !onetwentyeight math run scoreboard players operation !addr_temp math -= !twofiftysix math

# return
return run scoreboard players get !addr_temp math