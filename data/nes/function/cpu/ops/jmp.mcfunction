# set pc based on mode
execute if data storage nes:cpu {op:0x4C} store result storage nes:cpu pc int 1 run function nes:cpu/modes/abs
execute if data storage nes:cpu {op:0x6C} store result storage nes:cpu pc int 1 run function nes:cpu/modes/ind