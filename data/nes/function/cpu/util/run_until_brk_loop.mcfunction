function nes:cpu/tick
execute unless data storage nes:cpu {op:0x00} run function nes:cpu/util/run_until_brk_loop