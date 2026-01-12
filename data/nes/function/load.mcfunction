gamerule doMobSpawning false
gamerule mobGriefing false
gamerule doFireTick false
gamerule doImmediateRespawn true
gamerule locatorBar false
gamerule keepInventory true
gamerule maxCommandChainLength 8388608
gamerule maxCommandForkCount 8388608

# global math objective, practically the only thing used
scoreboard objectives add math dummy
scoreboard players set !minusone math -1
scoreboard players set !zero math 0
scoreboard players set !one math 1
scoreboard players set !two math 2
scoreboard players set !four math 4
scoreboard players set !eight math 8
scoreboard players set !sixteen math 16
scoreboard players set !thirtytwo math 32
scoreboard players set !sixtyfour math 64
scoreboard players set !onetwentyeight math 128
scoreboard players set !twofiftysix math 256
scoreboard players set !fivetwelve math 512
scoreboard players set !16k math 16384
scoreboard players set !32k math 32768

# some conversion tables
function nes:util/hexmatchtables
function nes:util/opmatchtables

# debug mode (logging)
data modify storage nes:cpu debug set value 0

# run nes logic
function nes:cpu/run_tests

# get raw rom
function nes:cartridge/roms/nestest
# run rom
function nes:cpu/init

tellraw @a { "color": "#FF88FF", "text": "The LegitiNES is Load"}