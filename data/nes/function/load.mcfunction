# cool stuff
time set midnight
weather thunder

# set gamerules (has to be seperate because of overrided in diff versions)
function nes:util/gamerules

# set math presets for organization
function nes:util/presets

# some conversion tables
function nes:util/hexmatchtables
function nes:util/opmatchtables

# debug mode (logging)
data modify storage nes:global debug set value 0
data modify storage nes:ppu debug set value 1

# no more self-written tests (NESTest does a good enough job)

# get raw rom
function nes:cartridge/roms/accuracy_coin
# run rom
function nes:init
# nes-test auto mode (force pc to 0xC000)
# data modify storage nes:cpu pc set value 0xC000

tellraw @a {"color": "#FF88FF", "text": "The LegitiNES is Load"}