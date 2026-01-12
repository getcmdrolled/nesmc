# how to use it
## playing a game
1. Load a cartridge
    - Get a rom (iNES 1.0 specifically)
    - Run `xxd -i rom.nes` to get C compatible code
    - Take the array from the C code and replicate cartridge/roms/nestest.mcfunction with the array
2. Run the cartridge
    - Just check line 37 on load.mcfunction, should be pretty self-explanatory

## debug mode
simply edit load.mcfunction to set debug to 1, mostly just does logging