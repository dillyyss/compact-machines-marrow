# Implementation audit

The reference is [26.x/port at 27dcf388](https://github.com/CompactMods/CompactMachines/tree/27dcf388c2212d3a750e42c8ab0db11a9ca096d3), targeting 26.2 upstream. This port targets 26.4.1. Upstream development code is subject to change.

| Source | Marrow status |
| --- | --- |
| RoomDimensions, RoomTemplatesGenerator | Scalar 3–45 and object 3–255 bounds, six classic sizes, Soaryn and Farming geometry. Template registry, color and arbitrary structures pending. |
| MathUtil, ServerNewRoomBuilder, RoomBoundaries | Integer spiral, region spacing, bottom alignment and spawn implemented for built-in templates. |
| Rooms, ProtectedWallBlock | Blocks, drop flag, tool tags, resistance, light and creative sneak check. Verify real break callbacks, push behavior and tooltips. |
| Shrinking, RecipeGenerator | Items, stack sizes and four base recipes. Recipe book unlock criteria and device configuration pending. |
| CompactDimension, DimensionTypeBuilder | 48-block descriptor at Y=0 with skylight and fixed time 18000. Need live biome, void generator and out-of-bounds protection. |
| Machines, BasicRoomTemplateRecipeGenerator | The selected branch returns a paper template with custom components. Verify the item lifecycle against the supported release before exposing crafting or placement. |
| ServerRoomGenerator, RoomRegistry | Allocation, durable identity, ownership, recovery and live generation pending. |
| CompactDimensionTransitions, player history | Entry, safe return, nesting, disconnect and death handling pending. |
| Tunnels and upgrades | Transfer, chunk management, side configuration, redstone and upgrades pending. |
| Client and supporting features | Machine rendering, previews, menus, sounds, translations, commands, game rules, villagers and networking pending. |

## Verification

The initial five Blood checks cover dimension decoding, spiral order, Tiny geometry, Farming and Soaryn bounds, and the creative sneak requirement. Strict wiring, asset references, release compilation and content inspection passed. No in-world testing has been performed.
