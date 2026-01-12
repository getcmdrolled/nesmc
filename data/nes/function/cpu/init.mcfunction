# all data types are ints, they will be clamped to their correct values when needed
data modify storage nes:cpu register_a set value 0
data modify storage nes:cpu register_x set value 0
data modify storage nes:cpu register_y set value 0
data modify storage nes:cpu sp set value 0xfd
data modify storage nes:cpu status set value 0b00100100

# additional testing flag, ignores brk
data modify storage nes:cpu testing set value 0

# set pc directly to 0x8000
data modify storage nes:cpu pc set value 0x8000