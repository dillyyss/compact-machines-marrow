# Implementation audit

The reference is [26.x/port at 27dcf388](https://github.com/CompactMods/CompactMachines/tree/27dcf388c2212d3a750e42c8ab0db11a9ca096d3), targeting 26.2 upstream. This port targets 26.4.1. Upstream development code is subject to change.

| Source | Marrow status |
| --- | --- |
| RoomDimensions, RoomTemplatesGenerator | Scalar 3â€“45 and object 3â€“255 bounds, six classic sizes, Soaryn and Farming geometry. Template registry, color and arbitrary structures pending. |
| MathUtil, ServerNewRoomBuilder, RoomBoundaries | Integer spiral, region spacing, bottom alignment and spawn implemented for built-in templates. |
| Rooms, ProtectedWallBlock | Blocks, drop flag, tool tags, resistance, light and creative sneak check. Shift tooltip and push behavior implemented. Verify real break callbacks and tooltips. |
| Shrinking, RecipeGenerator | Items, stack sizes and four base recipes. Recipe book unlock criteria and device configuration pending. |
| CompactDimension, DimensionTypeBuilder | 48-block descriptor at Y=0 with skylight and fixed time 18000. Includes flat generator, void state and biome JSON. Check live registry loading, time and out-of-bounds protection. |
| Machines, BasicRoomTemplateRecipeGenerator | Machine block, white unbound item tint and 18-element casing model registered. The selected branch returns a paper template with custom components. Binding, recipe outputs, dynamic tint and right-click interactions are pending. |
| ServerRoomGenerator, RoomRegistry | Server routines reserve room codes, persist owner and index, scan before writing, generate in bounded slices and verify before marking ready. Pending jobs can be reconstructed from a known code. Scheduling, machine linkage, chunk tickets and live validation pending. |
| CompactDimensionTransitions, player history | Entry, safe return, nesting, disconnect and death handling pending. |
| Tunnels and upgrades | Transfer, chunk management, side configuration, redstone and upgrades pending. |
| Client and supporting features | Room previews, menus, sounds, translations, commands, game rules, villagers and networking pending. |

## Verification

Ten Blood checks passed. They cover dimension decoding, spiral order, Tiny geometry, Farming and Soaryn bounds, protected wall permissions, unloaded chunks, conflicting blocks, void clearing, identifier formatting, owner checks, damaged records and resuming an interrupted generation job. The resume test reconstructs the job against simulated save data. It does not exercise an OS crash or real disk reload.

Strict wiring, asset references, release compilation and content inspection passed. Seven PNGs match the reference checkout byte for byte. No in-world testing has been performed.

## Fidelity notes

- The upstream model generator references a missing block/machine/tiny particle sprite. The casing uses its actual frame texture for particles pending confirmation of the intended asset. The English name for the otherwise unnamed internal void state is local.
- The room label uses the original alphabet and grouping. The random sequence differs from Java NanoID. The saved index and code lookup are separate records. An interrupted allocation can leave a gap. A code alone is never an access grant.
- The generator only operates in a dimension resolved by name. It scans before writing and validates again per layer. Run each step on a separate server tick after reserving the location. Do not expose entry before world state and the originating machine are both verified.
- The SDK air-like block flag has different engine semantics from a custom Java AirBlock. Verify placement, entity collisions and void recovery before enabling transport.
