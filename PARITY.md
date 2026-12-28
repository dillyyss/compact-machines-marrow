# Implementation audit

The reference is [26.x/port at 27dcf388](https://github.com/CompactMods/CompactMachines/tree/27dcf388c2212d3a750e42c8ab0db11a9ca096d3), targeting 26.2 upstream. This port targets 26.4.1. Upstream development code is subject to change.

| Source | Marrow status |
| --- | --- |
| RoomDimensions, RoomTemplatesGenerator | Scalar 3ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“45 and object 3ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Å“255 bounds, six classic sizes, Soaryn and Farming geometry. Template registry, color and arbitrary structures pending. |
| MathUtil, ServerNewRoomBuilder, RoomBoundaries | Integer spiral, region spacing, bottom alignment and spawn implemented for built-in templates. |
| Rooms, ProtectedWallBlock | Blocks, drop flag, tool tags, resistance, light and creative sneak check. Shift tooltip and push behavior implemented. Verify real break callbacks and tooltips. |
| Shrinking, RecipeGenerator | Items, stack sizes and four base recipes. Recipe book unlock criteria and device configuration pending. |
| CompactDimension, DimensionTypeBuilder | 48-block descriptor at Y=0 with skylight and fixed time 18000. Includes flat generator, void state and biome JSON. Check live registry loading, time and out-of-bounds protection. |
| Machines, BasicRoomTemplateRecipeGenerator | Machine block, white unbound item tint and 18-element casing model registered. The selected branch returns a paper template with custom components. Eight patterned recipes, insertion, binding and empty-hand sneak extraction implemented. Dynamic tint and menus pending. |
| ServerRoomGenerator, RoomRegistry | Server routines reserve room codes, persist owner and index, scan before writing, generate in bounded slices and verify before marking ready. Pending jobs can be reconstructed from a known code. Server tick scheduling, casing linkage and bounded chunk tickets implemented. Live validation pending. |
| CompactDimensionTransitions, player history | Entry, per-room return pose, spawn override and obstruction checks implemented. Nested travel, reconnect and death recovery need further work. |
| Tunnels and upgrades | Transfer, chunk management, side configuration, redstone and upgrades pending. |
| Client and supporting features | Room previews, menus, sounds, translations, remaining commands and game rules, villagers and networking pending. |

## Verification

Twenty Blood checks passed on Marrow 0.3.22 and Blood 0.0.25. Additional coverage includes all eight core identities, casing persistence, dimension remapping, 81 spiral positions, obstructed travel and a simulated Tiny round trip with bound core relocation. They cover dimension decoding, spiral order, Tiny geometry, Farming and Soaryn bounds, protected wall permissions, unloaded chunks, conflicting blocks, void clearing, identifier formatting, owner checks, damaged records and resuming an interrupted generation job. The resume test reconstructs the job against simulated save data. It does not exercise an OS crash or real disk reload.

Strict wiring, asset references, release compilation and content inspection passed. Seven PNGs match the reference checkout byte for byte. No in-world testing has been performed.

## Fidelity notes

- The upstream model generator references a missing block/machine/tiny particle sprite. The casing uses its actual frame texture for particles pending confirmation of the intended asset. The English name for the otherwise unnamed internal void state is local.
- The room label uses the original alphabet and grouping. The random sequence differs from Java NanoID. The saved index and code lookup are separate records. An interrupted allocation can leave a gap. A code alone is never an access grant.
- The generator only operates in a dimension resolved by name. It scans before writing and validates again per layer. Run each step on a separate server tick after reserving the location. Do not expose entry before world state and the originating machine are both verified.
- The SDK air-like block flag has different engine semantics from a custom Java AirBlock. Verify placement, entity collisions and void recovery before enabling transport.

## Travel checkpoint limitations

- Paper uses minecraft:custom_data for the original component values. Confirm actual crafting, host metadata interning, in-air use dispatch and cross-dimension teleport in Minecraft. SimHost injects stacks and events directly.
- Access to bound rooms and core removal is currently owner-only. Normal mining of occupied casings is blocked pending portable drops. Explosion handling, stale position cleanup, copied cores and atomic inventory/save recovery remain open.
- Up to eight pending trips run concurrently. A trip expires after 220 ticks. Changing the held device, losing access or leaving reach interrupts generation. Use the device again to resume.
- Return checks require loaded air across the standing player volume. They do not evaluate floor support, hazards or emergency spawn fallback. The spawn confirmation uses the profile name without team formatting.

## Recovery and command checkpoint

- CMEjectSubcommand and ShrinkingHelper support self recovery without a device and permission level 2 targeted recovery. Target checks use the compact dimension in place of the upstream current-room attachment. UUID and origin dimension are rechecked before moving. A successful teleport invalidates prior return keys by generation. Save and teleport are separate host operations.
- CMTeleportSubcommand uses the host player selector, requires permission level 2 and accepts completed rooms only. UsedTeleportCommand returns to the previous coordinates with zero rotation. Suggestions, exact error behavior and live Brigadier dispatch remain unverified or pending.
- VoidAirBlock uses server tick checks for player bounding boxes overlapping loaded compact void cells. The four registered player rules mirror the upstream defaults. Verify the host preserves the custom air state and test optional damage and status effects in a disposable world. Tick sampling may miss transient contact.
- SimHost covers no-device ejection, unloaded destination handling, obstructed respawn, selector permission checks, nested history invalidation, retained personal spawns, spectator recovery, boundary contact and operator room travel. A simulated ticket counts as loaded immediately. Live ticket latency, command routing, bed and anchor respawn behavior, velocity reset, and disconnect races still require in-world checks.
- The SDK exposes the stored respawn block rather than a resolved stand-up position. Travel refuses obstructed blocks including occupied bed and anchor positions. Keep vanilla operator recovery available.
