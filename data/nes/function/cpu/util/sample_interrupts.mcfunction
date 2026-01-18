# NMI, if this happens it postpones an irq if they both happen at the same time
execute if data storage nes:cpu {nmi:1} run data modify storage nes:cpu interrupt_addr set value 65530
execute if data storage nes:cpu {nmi:1} run function nes:cpu/util/interrupt
execute if data storage nes:cpu {nmi:1} run return run data modify storage nes:cpu nmi set value 0

# IRQ
execute if data storage nes:cpu {irq:1} run data modify storage nes:cpu interrupt_addr set value 65534
execute if data storage nes:cpu {irq:1} run function nes:cpu/util/interrupt
execute if data storage nes:cpu {irq:1} run return run data modify storage nes:cpu irq set value 0