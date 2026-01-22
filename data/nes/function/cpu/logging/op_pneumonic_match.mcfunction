data modify storage nes:cpu log_out2 set value {"color":"green"}
$data modify storage nes:cpu log_out2.text set from storage nes:cpu op2pneumonic[$(op)]
data modify storage nes:cpu log_out append from storage nes:cpu log_out2