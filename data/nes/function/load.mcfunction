gamerule doMobSpawning false
gamerule mobGriefing false
gamerule doFireTick false
gamerule doImmediateRespawn true
gamerule locatorBar false
gamerule keepInventory true
gamerule maxCommandChainLength 268435456
gamerule maxCommandForkCount 268435456

# global math objective, practically the only thing used
scoreboard objectives add math dummy
scoreboard players set !0 math 0
scoreboard players set !1 math 1
scoreboard players set !2 math 2
scoreboard players set !3 math 3
scoreboard players set !4 math 4
scoreboard players set !8 math 8
scoreboard players set !16 math 16
scoreboard players set !17 math 17
scoreboard players set !32 math 32
scoreboard players set !64 math 64
scoreboard players set !128 math 128
scoreboard players set !256 math 256
scoreboard players set !341 math 341
scoreboard players set !512 math 512
scoreboard players set !960 math 960
scoreboard players set !1024 math 1024
scoreboard players set !2048 math 2048
scoreboard players set !4096 math 4096
scoreboard players set !8192 math 8192
scoreboard players set !16128 math 16128
scoreboard players set !16384 math 16384
scoreboard players set !32768 math 32768
scoreboard players set !65536 math 65536

# some conversion tables
function nes:util/hexmatchtables
function nes:util/opmatchtables

# debug mode (logging)
data modify storage nes:global debug set value 0
data modify storage nes:cpu debug set value 0
data modify storage nes:ppu debug set value 1

# no more self-written tests (NESTest does a good enough job)

# get raw rom
function nes:cartridge/roms/accuracy_coin
# run rom
function nes:init
# nes-test auto mode (force pc to 0xC000)
# data modify storage nes:cpu pc set value 0xC000

tellraw @a { "color": "#FF88FF", "text": "The LegitiNES is Load"}