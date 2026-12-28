# Compact Machines for Marrow

An unofficial, work-in-progress Blood port of [Compact Machines](https://github.com/CompactMods/CompactMachines/tree/27dcf388c2212d3a750e42c8ab0db11a9ca096d3) for Minecraft 26.4.1. It is independent of Compact Mods and MarrowMC.

**Development source only.** The entry and return loop has passed simulator checks only. Do not use this build in a valued world.

## What works in the build

- Registered the machine casing, two walls, the void block, two atom modules and the personal shrinking device.
- Included original textures, English names, models, four base recipes, eight room-core recipes and mining tags.
- Implemented the room layout calculations for the eight built-in templates, the region spiral, inner floor, shell and spawn point.
- Added the compact dimension, flat generator and biome data. Room reservations, staged shell generation and recovery work in simulator tests. Server hooks handle insertion, reservation, generation, entry, personal spawns, return and core removal.

## First in-world check

Use a disposable world. Obtain a casing with `/give @s compactmachines:machine` and a `compactmachines:personal_shrinking_device`. For Tiny, craft three walls on top and bottom, with an enlarging module, copper ingot and shrinking module across the middle. The output is paper carrying template data.

1. Place the casing and use the crafted paper on it. Check that exactly one is consumed.
2. Use the device on the casing and remain nearby holding it until generation finishes.
3. Inside, Shift-use the device in air to set a personal spawn. Use it normally in air to return. Re-enter and check the spawn.
4. Outside, Shift-use an empty main hand on the casing. Move the returned paper into a second casing and verify that the same room opens.

## Recovery and operator commands

- Use `/compactmachines eject` without a device to return to your personal respawn block, or world spawn when no personal respawn exists. A successful eject clears nested return history and preserves custom room spawns. Missing device-return history also triggers this path.
- Operators with permission level 2 or higher can use `/compactmachines eject <player>` for a player in the compact dimension, or `/compactmachines tp [player] <room-code>` to enter a completed room.
- Before live testing, keep an operator available with vanilla teleport access. Ejection requires clear air at the stored position. A bed, anchor or other obstruction may prevent recovery.
- The compact void allows creative players by default. Survival, adventure and spectator players are ejected by default. The four boolean rules in the compactmachines namespace are `allow_creative_oob`, `allow_survival_oob`, `allow_spectator_oob` and `damage_oob`. Damage is off by default.

See [the implementation audit](PARITY.md) for verification and remaining work.

## Build on Windows

Use Marrow 0.3.22 and Blood 0.0.25 on PATH. Set MARROW_SDK to the unpacked SDK directory and run `./Build.ps1` in PowerShell. The script runs tests, checks hook wiring and assets, compiles for Minecraft 26.4.1 and inspects `build/compact-machines.clot`.

## License

MIT. Copyright (c) 2024 Compact Mods. See [LICENSE](LICENSE). This port adapts upstream mechanics and generated resources. The four block textures and three item textures are unmodified upstream files.
