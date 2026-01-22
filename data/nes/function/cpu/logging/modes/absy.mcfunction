data modify storage nes:cpu log_out append value {"text":"$","color":"dark_green"}
data modify storage nes:cpu log_out2 set from storage nes:cpu log_args[1]
data modify storage nes:cpu log_out2.color set value "dark_green"
data modify storage nes:cpu log_out append from storage nes:cpu log_out2
data modify storage nes:cpu log_out2 set from storage nes:cpu log_args[0]
data modify storage nes:cpu log_out2.color set value "dark_green"
data modify storage nes:cpu log_out append from storage nes:cpu log_out2
data modify storage nes:cpu log_out append value {"text":",Y      ","color":"dark_green"}