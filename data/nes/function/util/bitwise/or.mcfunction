execute store result score !bitwise0 math run data get storage nes:global arg1
execute store result score !bitwise1 math run data get storage nes:global arg2
scoreboard players set !bitwise2 math 0

scoreboard players set !bitwise3 math 2
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 4
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 8
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 16
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 32
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 64
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 128
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 256
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 512
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 1024
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 2048
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 4096
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 8192
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 16384
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 32768
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

scoreboard players set !bitwise3 math 65536
scoreboard players operation !bitwise4 math = !bitwise0 math
scoreboard players operation !bitwise5 math = !bitwise1 math
scoreboard players operation !bitwise4 math %= !bitwise3 math
scoreboard players operation !bitwise5 math %= !bitwise3 math
scoreboard players operation !bitwise6 math = !bitwise3 math
scoreboard players operation !bitwise6 math /= !two math
execute if score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute if score !bitwise4 math = !bitwise6 math unless score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
execute unless score !bitwise4 math = !bitwise6 math if score !bitwise5 math = !bitwise6 math run scoreboard players operation !bitwise2 math += !bitwise6 math
scoreboard players operation !bitwise0 math -= !bitwise4 math
scoreboard players operation !bitwise1 math -= !bitwise5 math

return run scoreboard players get !bitwise2 math