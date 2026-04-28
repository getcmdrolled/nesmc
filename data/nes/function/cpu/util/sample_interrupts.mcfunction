# Logging NMI
execute if data storage nes:global {debug:1} if data storage nes:cpu {debug:1} if data storage nes:cpu {nmi:1} run tellraw @a [{"text":"[CPU] ","color":"gold"},{"text":"Received NMI interrupt, executing.","color":"white"}]

# NMI, if this happens it postpones an irq if they both happen at the same time
execute if data storage nes:cpu {nmi:1} run data modify storage nes:cpu interrupt_addr set value 65530
execute if data storage nes:cpu {nmi:1} run function nes:cpu/util/interrupt
execute if data storage nes:cpu {nmi:1} run return run data modify storage nes:cpu nmi set value 0

# Logging IRQ
execute if data storage nes:global {debug:1} if data storage nes:cpu {irq:1,interrupt_temp:0} run tellraw @a [{"text":"[CPU] ","color":"gold"},{"text":"Received IRQ interrupt, executing.","color":"white"}]
execute if data storage nes:global {debug:1} if data storage nes:cpu {irq:1,interrupt_temp:1} run tellraw @a [{"text":"[CPU] ","color":"gold"},{"text":"Received IRQ interrupt, but I flag is set.","color":"white"}]

# IRQ
data modify storage nes:global arg1 set from storage nes:cpu status
data modify storage nes:global arg2 set value 0b00000100
execute store result storage nes:cpu interrupt_temp int 1 run function nes:util/bitwise/and

execute if data storage nes:cpu {irq:1,interrupt_temp:0} run data modify storage nes:cpu interrupt_addr set value 65534
execute if data storage nes:cpu {irq:1,interrupt_temp:0} run function nes:cpu/util/interrupt
execute if data storage nes:cpu {irq:1} run return run data modify storage nes:cpu irq set value 0