data modify storage nes:cpu log_out2 set value {"color":"aqua"}
$data modify storage nes:cpu log_out2.text set from storage nes:cpu hex2b[$(log_temp)]
data modify storage nes:cpu log_temp set from storage nes:cpu log_out2
data modify storage nes:cpu log_args append from storage nes:cpu log_temp
data modify storage nes:cpu log_out append from storage nes:cpu log_temp