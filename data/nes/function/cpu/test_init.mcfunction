function nes:cpu/init
data modify storage nes:cpu skipinit set value 1
data modify storage nes:cpu pc set value 0x8000