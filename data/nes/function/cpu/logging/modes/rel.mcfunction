data modify storage nes:cpu log_out append value "$"
data modify storage nes:cpu log_temp set from storage nes:cpu pc
function nes:cpu/logging/temp_long_hex_match with storage nes:cpu
data modify storage nes:cpu log_out append value "    "