# Compact Machines for Marrow

An unofficial, work-in-progress Blood port of [Compact Machines](https://github.com/CompactMods/CompactMachines/tree/27dcf388c2212d3a750e42c8ab0db11a9ca096d3) for Minecraft 26.4.1. It is independent of Compact Mods and MarrowMC.

**Development source only.** Entering a machine is not functional yet. Do not use this build in a valued world.

## What works in the build

- Registered the machine casing, two walls, the void block, two atom modules and the personal shrinking device. The device has no travel action yet.
- Included original textures, English names, models, four shaped recipes and mining tags.
- Implemented the room layout calculations for the eight built-in templates, the region spiral, inner floor, shell and spawn point.
- Added the compact dimension, flat generator and biome data. Room reservations, staged shell generation and recovery work in simulator tests. The gameplay hooks that initiate room creation and travel are still pending.

See [the implementation audit](PARITY.md) for verification and remaining work.

## Build on Windows

Use Marrow 0.3.20 and Blood 0.0.25 on PATH. Set MARROW_SDK to the unpacked SDK directory and run `./Build.ps1` in PowerShell. The script runs tests, checks hook wiring and assets, compiles for Minecraft 26.4.1 and inspects `build/compact-machines.clot`.

## License

MIT. Copyright (c) 2024 Compact Mods. See [LICENSE](LICENSE). This port adapts upstream mechanics and generated resources. The four block textures and three item textures are unmodified upstream files.
