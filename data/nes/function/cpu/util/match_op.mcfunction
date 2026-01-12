# LDA
execute if data storage nes:cpu {op:0xA9} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xA5} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xB5} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xAD} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xBD} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xB9} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xA1} run function nes:cpu/ops/lda
execute if data storage nes:cpu {op:0xB1} run function nes:cpu/ops/lda
# STA
execute if data storage nes:cpu {op:0x85} run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x95} run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x8D} run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x9D} run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x99} run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x81} run function nes:cpu/ops/sta
execute if data storage nes:cpu {op:0x91} run function nes:cpu/ops/sta
# LDX
execute if data storage nes:cpu {op:0xA2} run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xA6} run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xB6} run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xAE} run function nes:cpu/ops/ldx
execute if data storage nes:cpu {op:0xBE} run function nes:cpu/ops/ldx
# STX
execute if data storage nes:cpu {op:0x86} run function nes:cpu/ops/stx
execute if data storage nes:cpu {op:0x96} run function nes:cpu/ops/stx
execute if data storage nes:cpu {op:0x8E} run function nes:cpu/ops/stx
# LDY
execute if data storage nes:cpu {op:0xA0} run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xA4} run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xB4} run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xAC} run function nes:cpu/ops/ldy
execute if data storage nes:cpu {op:0xBC} run function nes:cpu/ops/ldy
# STY
execute if data storage nes:cpu {op:0x84} run function nes:cpu/ops/sty
execute if data storage nes:cpu {op:0x94} run function nes:cpu/ops/sty
execute if data storage nes:cpu {op:0x8C} run function nes:cpu/ops/sty

# TAX
execute if data storage nes:cpu {op:0xAA} run function nes:cpu/ops/tax
# TXA
execute if data storage nes:cpu {op:0x8A} run function nes:cpu/ops/txa
# TAY
execute if data storage nes:cpu {op:0xA8} run function nes:cpu/ops/tay
# TYA
execute if data storage nes:cpu {op:0x98} run function nes:cpu/ops/tya

# ADC
execute if data storage nes:cpu {op:0x69} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x65} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x75} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x6D} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x7D} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x79} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x61} run function nes:cpu/ops/adc
execute if data storage nes:cpu {op:0x71} run function nes:cpu/ops/adc
# SBC
execute if data storage nes:cpu {op:0xE9} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xE5} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xF5} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xED} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xFD} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xF9} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xE1} run function nes:cpu/ops/sbc
execute if data storage nes:cpu {op:0xF1} run function nes:cpu/ops/sbc
# INC
execute if data storage nes:cpu {op:0xE6} run function nes:cpu/ops/inc
execute if data storage nes:cpu {op:0xF6} run function nes:cpu/ops/inc
execute if data storage nes:cpu {op:0xEE} run function nes:cpu/ops/inc
execute if data storage nes:cpu {op:0xFE} run function nes:cpu/ops/inc
# DEC
execute if data storage nes:cpu {op:0xC6} run function nes:cpu/ops/dec
execute if data storage nes:cpu {op:0xD6} run function nes:cpu/ops/dec
execute if data storage nes:cpu {op:0xCE} run function nes:cpu/ops/dec
execute if data storage nes:cpu {op:0xDE} run function nes:cpu/ops/dec
# INX
execute if data storage nes:cpu {op:0xE8} run function nes:cpu/ops/inx
# DEX
execute if data storage nes:cpu {op:0xCA} run function nes:cpu/ops/dex
# INY
execute if data storage nes:cpu {op:0xC8} run function nes:cpu/ops/iny
# DEY
execute if data storage nes:cpu {op:0x88} run function nes:cpu/ops/dey

# ASL
execute if data storage nes:cpu {op:0x0A} run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x06} run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x16} run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x0E} run function nes:cpu/ops/asl
execute if data storage nes:cpu {op:0x1E} run function nes:cpu/ops/asl
# LSR
execute if data storage nes:cpu {op:0x4A} run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x46} run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x56} run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x4E} run function nes:cpu/ops/lsr
execute if data storage nes:cpu {op:0x5E} run function nes:cpu/ops/lsr
# ROL
execute if data storage nes:cpu {op:0x2A} run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x26} run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x36} run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x2E} run function nes:cpu/ops/rol
execute if data storage nes:cpu {op:0x3E} run function nes:cpu/ops/rol

# AND
execute if data storage nes:cpu {op:0x29} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x25} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x35} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x2D} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x3D} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x39} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x21} run function nes:cpu/ops/and
execute if data storage nes:cpu {op:0x31} run function nes:cpu/ops/and
# ORA
execute if data storage nes:cpu {op:0x09} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x05} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x15} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x0D} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x1D} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x19} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x01} run function nes:cpu/ops/ora
execute if data storage nes:cpu {op:0x11} run function nes:cpu/ops/ora
# EOR
execute if data storage nes:cpu {op:0x49} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x45} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x55} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x4D} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x5D} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x59} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x41} run function nes:cpu/ops/eor
execute if data storage nes:cpu {op:0x51} run function nes:cpu/ops/eor
# BIT
execute if data storage nes:cpu {op:0x24} run function nes:cpu/ops/bit
execute if data storage nes:cpu {op:0x2C} run function nes:cpu/ops/bit

# CMP
execute if data storage nes:cpu {op:0xC9} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xC5} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xD5} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xCD} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xDD} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xD9} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xC1} run function nes:cpu/ops/cmp
execute if data storage nes:cpu {op:0xD1} run function nes:cpu/ops/cmp
# CPX
execute if data storage nes:cpu {op:0xE0} run function nes:cpu/ops/cpx
execute if data storage nes:cpu {op:0xE4} run function nes:cpu/ops/cpx
execute if data storage nes:cpu {op:0xEC} run function nes:cpu/ops/cpx
# CPY
execute if data storage nes:cpu {op:0xC0} run function nes:cpu/ops/cpy
execute if data storage nes:cpu {op:0xC4} run function nes:cpu/ops/cpy
execute if data storage nes:cpu {op:0xCC} run function nes:cpu/ops/cpy

# BCC
execute if data storage nes:cpu {op:0x90} run function nes:cpu/ops/bcc
# BCS
execute if data storage nes:cpu {op:0xB0} run function nes:cpu/ops/bcs
# BEQ
execute if data storage nes:cpu {op:0xF0} run function nes:cpu/ops/beq
# BNE
execute if data storage nes:cpu {op:0xD0} run function nes:cpu/ops/bne
# BPL
execute if data storage nes:cpu {op:0x10} run function nes:cpu/ops/bpl
# BMI
execute if data storage nes:cpu {op:0x30} run function nes:cpu/ops/bmi
# BVC
execute if data storage nes:cpu {op:0x50} run function nes:cpu/ops/bvc
# BVS
execute if data storage nes:cpu {op:0x70} run function nes:cpu/ops/bvs

# JMP
execute if data storage nes:cpu {op:0x4C} run function nes:cpu/ops/jmp
execute if data storage nes:cpu {op:0x6C} run function nes:cpu/ops/jmp
# JSR
execute if data storage nes:cpu {op:0x20} run function nes:cpu/ops/jsr
# RTS
execute if data storage nes:cpu {op:0x60} run function nes:cpu/ops/rts
# BRK
execute if data storage nes:cpu {op:0x00} run function nes:cpu/ops/brk
# RTI
execute if data storage nes:cpu {op:0x40} run function nes:cpu/ops/rti

# PHA
execute if data storage nes:cpu {op:0x48} run function nes:cpu/ops/pha
# PLA
execute if data storage nes:cpu {op:0x68} run function nes:cpu/ops/pla
# PHP
execute if data storage nes:cpu {op:0x08} run function nes:cpu/ops/php
# PLP
execute if data storage nes:cpu {op:0x28} run function nes:cpu/ops/plp
# TXS
execute if data storage nes:cpu {op:0x9A} run function nes:cpu/ops/txs
# TSX
execute if data storage nes:cpu {op:0xBA} run function nes:cpu/ops/tsx

# CLC
execute if data storage nes:cpu {op:0x18} run function nes:cpu/ops/clc
# SEC
execute if data storage nes:cpu {op:0x38} run function nes:cpu/ops/sec
# CLI
execute if data storage nes:cpu {op:0x58} run function nes:cpu/ops/cli
# SEI
execute if data storage nes:cpu {op:0x78} run function nes:cpu/ops/sei
# CLD
execute if data storage nes:cpu {op:0xD8} run function nes:cpu/ops/cld
# SED
execute if data storage nes:cpu {op:0xF8} run function nes:cpu/ops/sed
# CLV
execute if data storage nes:cpu {op:0xB8} run function nes:cpu/ops/clv

# NOP
execute if data storage nes:cpu {op:0xEA} run function nes:cpu/ops/nop