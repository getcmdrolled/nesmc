function nes:cpu/tick
execute if data storage nes:cpu {op:0x00} run return 0
execute if data storage nes:cpu {op:0x10} run return 0
execute if data storage nes:cpu {op:0x20} run return 0
execute if data storage nes:cpu {op:0x30} run return 0
execute if data storage nes:cpu {op:0x4C} run return 0
execute if data storage nes:cpu {op:0x50} run return 0
execute if data storage nes:cpu {op:0x6C} run return 0
execute if data storage nes:cpu {op:0x70} run return 0
execute if data storage nes:cpu {op:0x90} run return 0
execute if data storage nes:cpu {op:0xB0} run return 0
execute if data storage nes:cpu {op:0xD0} run return 0
execute if data storage nes:cpu {op:0xF0} run return 0
function nes:cpu/util/run_until_branch