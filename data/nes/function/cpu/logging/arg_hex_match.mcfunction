$data modify storage nes:cpu log_temp set from storage nes:cpu hex2b[$(log_temp)]
data modify storage nes:cpu log_args append from storage nes:cpu log_temp
data modify storage nes:cpu log_out append from storage nes:cpu log_temp