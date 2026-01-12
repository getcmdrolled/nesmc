data modify storage nes:cpu log_out append value "$"
data modify storage nes:cpu log_out append from storage nes:cpu log_args[1]
data modify storage nes:cpu log_out append from storage nes:cpu log_args[0]
data modify storage nes:cpu log_out append value ",Y   "