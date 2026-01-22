# init the out value
data modify storage nes:cpu log_out set value []

# set old values for usage in part 2
execute store result score !old_pc math run data get storage nes:cpu pc
data modify storage nes:cpu log_a set from storage nes:cpu a_reg
data modify storage nes:cpu log_x set from storage nes:cpu x_reg
data modify storage nes:cpu log_y set from storage nes:cpu y_reg
data modify storage nes:cpu log_status set from storage nes:cpu status
data modify storage nes:cpu log_sp set from storage nes:cpu sp

# cpu tag
data modify storage nes:cpu log_out append value {"text":"[CPU] ","color":"gold"}

# append pc
data modify storage nes:cpu log_temp set from storage nes:cpu pc
function nes:cpu/logging/temp_long_hex_match with storage nes:cpu
data modify storage nes:cpu log_out append from storage nes:cpu log_out2

# append two spaces
data modify storage nes:cpu log_out append value {"text":"  ","color":"white"}