# LDA
execute if data storage nes:cpu {op:0xA9} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xA5} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xB5} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xAD} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xBD} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xB9} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xA1} run return run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xB1} run return run function nes:cpu/ops/lda
# STA
execute if data storage nes:cpu {op:0x85} run return run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x95} run return run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x8D} run return run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x9D} run return run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x99} run return run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x81} run return run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x91} run return run function nes:cpu/ops/sta
# LDX
execute if data storage nes:cpu {op:0xA2} run return run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xA6} run return run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xB6} run return run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xAE} run return run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xBE} run return run function nes:cpu/ops/ldx
# STX
execute if data storage nes:cpu {op:0x86} run return run function nes:cpu/ops/stx
execute if data storage nes:cpu {op:0x96} run return run function nes:cpu/ops/stx
execute if data storage nes:cpu {op:0x8E} run return run function nes:cpu/ops/stx
# LDY
execute if data storage nes:cpu {op:0xA0} run return run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xA4} run return run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xB4} run return run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xAC} run return run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xBC} run return run function nes:cpu/ops/ldy
# STY
execute if data storage nes:cpu {op:0x84} run return run function nes:cpu/ops/sty
execute if data storage nes:cpu {op:0x94} run return run function nes:cpu/ops/sty
execute if data storage nes:cpu {op:0x8C} run return run function nes:cpu/ops/sty

# TAX
execute if data storage nes:cpu {op:0xAA} run return run function nes:cpu/ops/tax
# TXA
execute if data storage nes:cpu {op:0x8A} run return run function nes:cpu/ops/txa
# TAY
execute if data storage nes:cpu {op:0xA8} run return run function nes:cpu/ops/tay
# TYA
execute if data storage nes:cpu {op:0x98} run return run function nes:cpu/ops/tya

# ADC
execute if data storage nes:cpu {op:0x69} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x65} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x75} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x6D} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x7D} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x79} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x61} run return run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x71} run return run function nes:cpu/ops/adc
# SBC
execute if data storage nes:cpu {op:0xE9} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xE5} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xF5} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xED} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xFD} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xF9} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xE1} run return run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xF1} run return run function nes:cpu/ops/sbc
# INC
execute if data storage nes:cpu {op:0xE6} run return run function nes:cpu/ops/inc
execute if data storage nes:cpu {op:0xF6} run return run function nes:cpu/ops/inc
execute if data storage nes:cpu {op:0xEE} run return run function nes:cpu/ops/inc
execute if data storage nes:cpu {op:0xFE} run return run function nes:cpu/ops/inc
# DEC
execute if data storage nes:cpu {op:0xC6} run return run function nes:cpu/ops/dec
execute if data storage nes:cpu {op:0xD6} run return run function nes:cpu/ops/dec
execute if data storage nes:cpu {op:0xCE} run return run function nes:cpu/ops/dec
execute if data storage nes:cpu {op:0xDE} run return run function nes:cpu/ops/dec
# INX
execute if data storage nes:cpu {op:0xE8} run return run function nes:cpu/ops/inx
# DEX
execute if data storage nes:cpu {op:0xCA} run return run function nes:cpu/ops/dex
# INY
execute if data storage nes:cpu {op:0xC8} run return run function nes:cpu/ops/iny
# DEY
execute if data storage nes:cpu {op:0x88} run return run function nes:cpu/ops/dey

# ASL
execute if data storage nes:cpu {op:0x0A} run return run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x06} run return run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x16} run return run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x0E} run return run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x1E} run return run function nes:cpu/ops/asl
# LSR
execute if data storage nes:cpu {op:0x4A} run return run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x46} run return run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x56} run return run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x4E} run return run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x5E} run return run function nes:cpu/ops/lsr
# ROL
execute if data storage nes:cpu {op:0x2A} run return run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x26} run return run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x36} run return run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x2E} run return run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x3E} run return run function nes:cpu/ops/rol
# ROR
execute if data storage nes:cpu {op:0x6A} run return run function nes:cpu/ops/ror
execute if data storage nes:cpu {op:0x66} run return run function nes:cpu/ops/ror
execute if data storage nes:cpu {op:0x76} run return run function nes:cpu/ops/ror
execute if data storage nes:cpu {op:0x6E} run return run function nes:cpu/ops/ror
execute if data storage nes:cpu {op:0x7E} run return run function nes:cpu/ops/ror

# AND
execute if data storage nes:cpu {op:0x29} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x25} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x35} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x2D} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x3D} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x39} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x21} run return run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x31} run return run function nes:cpu/ops/and
# ORA
execute if data storage nes:cpu {op:0x09} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x05} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x15} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x0D} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x1D} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x19} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x01} run return run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x11} run return run function nes:cpu/ops/ora
# EOR
execute if data storage nes:cpu {op:0x49} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x45} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x55} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x4D} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x5D} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x59} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x41} run return run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x51} run return run function nes:cpu/ops/eor
# BIT
execute if data storage nes:cpu {op:0x24} run return run function nes:cpu/ops/bit
execute if data storage nes:cpu {op:0x2C} run return run function nes:cpu/ops/bit

# CMP
execute if data storage nes:cpu {op:0xC9} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xC5} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xD5} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xCD} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xDD} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xD9} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xC1} run return run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xD1} run return run function nes:cpu/ops/cmp
# CPX
execute if data storage nes:cpu {op:0xE0} run return run function nes:cpu/ops/cpx
execute if data storage nes:cpu {op:0xE4} run return run function nes:cpu/ops/cpx
execute if data storage nes:cpu {op:0xEC} run return run function nes:cpu/ops/cpx
# CPY
execute if data storage nes:cpu {op:0xC0} run return run function nes:cpu/ops/cpy
execute if data storage nes:cpu {op:0xC4} run return run function nes:cpu/ops/cpy
execute if data storage nes:cpu {op:0xCC} run return run function nes:cpu/ops/cpy

# BCC
execute if data storage nes:cpu {op:0x90} run return run function nes:cpu/ops/bcc
# BCS
execute if data storage nes:cpu {op:0xB0} run return run function nes:cpu/ops/bcs
# BEQ
execute if data storage nes:cpu {op:0xF0} run return run function nes:cpu/ops/beq
# BNE
execute if data storage nes:cpu {op:0xD0} run return run function nes:cpu/ops/bne
# BPL
execute if data storage nes:cpu {op:0x10} run return run function nes:cpu/ops/bpl
# BMI
execute if data storage nes:cpu {op:0x30} run return run function nes:cpu/ops/bmi
# BVC
execute if data storage nes:cpu {op:0x50} run return run function nes:cpu/ops/bvc
# BVS
execute if data storage nes:cpu {op:0x70} run return run function nes:cpu/ops/bvs

# JMP
execute if data storage nes:cpu {op:0x4C} run return run function nes:cpu/ops/jmp
execute if data storage nes:cpu {op:0x6C} run return run function nes:cpu/ops/jmp
# JSR
execute if data storage nes:cpu {op:0x20} run return run function nes:cpu/ops/jsr
# RTS
execute if data storage nes:cpu {op:0x60} run return run function nes:cpu/ops/rts
# BRK
execute if data storage nes:cpu {op:0x00} run return run function nes:cpu/ops/brk
# RTI
execute if data storage nes:cpu {op:0x40} run return run function nes:cpu/ops/rti

# PHA
execute if data storage nes:cpu {op:0x48} run return run function nes:cpu/ops/pha
# PLA
execute if data storage nes:cpu {op:0x68} run return run function nes:cpu/ops/pla
# PHP
execute if data storage nes:cpu {op:0x08} run return run function nes:cpu/ops/php
# PLP
execute if data storage nes:cpu {op:0x28} run return run function nes:cpu/ops/plp
# TXS
execute if data storage nes:cpu {op:0x9A} run return run function nes:cpu/ops/txs
# TSX
execute if data storage nes:cpu {op:0xBA} run return run function nes:cpu/ops/tsx

# CLC
execute if data storage nes:cpu {op:0x18} run return run function nes:cpu/ops/clc
# SEC
execute if data storage nes:cpu {op:0x38} run return run function nes:cpu/ops/sec
# CLI
execute if data storage nes:cpu {op:0x58} run return run function nes:cpu/ops/cli
# SEI
execute if data storage nes:cpu {op:0x78} run return run function nes:cpu/ops/sei
# CLD
execute if data storage nes:cpu {op:0xD8} run return run function nes:cpu/ops/cld
# SED
execute if data storage nes:cpu {op:0xF8} run return run function nes:cpu/ops/sed
# CLV
execute if data storage nes:cpu {op:0xB8} run return run function nes:cpu/ops/clv

# NOP
execute if data storage nes:cpu {op:0xEA} run return run function nes:cpu/ops/nop