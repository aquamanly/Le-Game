# Massive Age 2 — Godot 4 RPG

Mass Effect 2 meets Dragon Age 2 style third-person action-RPG built in Godot 4 with GDScript.

## Project Status

✅ **Core Setup Complete:**
- Project configuration (input map, collision layers, display settings)
- Third-person character controller (WASD movement, mouse camera, jump, aim, run)
- Autoload singletons (EventBus, QuestFlags)
- Test level with ground and lighting
- Player scene with camera rig and spring arm

## Quick Start

1. Open `project.godot` in Godot 4 Editor
2. Press **F5** to run the main scene (`res://scenes/levels/test_level.tscn`)
3. **Controls:**
   - WASD / Left stick — Move
   - Mouse / Right stick — Look around
   - Right click / LT — Aim (slows movement)
   - Left click / RT — Fire (placeholder)
   - Shift / Click left stick — Run
   - Space / A — Jump
   - Q/R/F/C / LB/RB/DPad — Abilities (not yet implemented)
   - E / Y — Interact (not yet implemented)
   - Esc — Release mouse capture

## Project Structure

```
res://
├── scenes/
│   ├── levels/
│   │   └── test_level.tscn      ← Main scene, player spawn point
│   ├── player/
│   │   └── player.tscn          ← Player character (linked to scripts/player.gd)
│   ├── enemies/                 ← Enemy scenes (WIP)
│   ├── companions/              ← Party member scenes (WIP)
│   └── ui/                       ← HUD, menus (WIP)
├── scripts/
│   ├── player.gd               ← Third-person controller logic
│   ├── autoloads/
│   │   ├── event_bus.gd        ← Global event signals
│   │   └── quest_flags.gd      ← Global state/flags
│   ├── components/             ← Reusable component nodes (WIP)
│   └── data/                   ← Resource class definitions (WIP)
├── assets/                      ← Models, textures, audio (empty — add your files here)
├── data/                        ← Game data (abilities, items, dialogue) (empty)
└── project.godot               ← Project configuration
```

## Next Steps

1. **Add a character model** — import a .glb or create a mesh in Blender
2. **Implement combat** — hitboxes, damage, enemy AI
3. **Add abilities** — build the ability system from references/06-rpg-systems.md
4. **Dialogue system** — integrating branching dialogue like DA2
5. **UI** — health bars, ability wheel, dialogue UI

## Skill References

This project uses the Godot 3D RPG GDScript skill. See:
- `references/03-physics-and-collision.md` — Cover detection, raycasting
- `references/04-third-person-controller.md` — Camera and movement (already implemented)
- `references/05-input-and-controls.md` — Input map and gamepad support
- `references/06-rpg-systems.md` — Abilities, inventory, dialogue, save/load
- `references/07-cover-shooter.md` — Cover mechanics (ME2 style)
- `references/09-best-practices.md` — Performance and architecture

## Notes

- **Collision layers** are named and configured (World, Player, Enemies, Companions, Projectiles, Interactables, PlayerHitbox, EnemyHitbox)
- **Input map** is fully configured for keyboard, mouse, and gamepad
- **Autoloads** (EventBus, QuestFlags) are available globally — no imports needed
- **Camera** uses SpringArm3D to prevent clipping through walls (like ME2)
- **Model pivot** separate from physics body so character rotates to face movement direction naturally

## File Locations (for Claude Code)

When editing in Claude Code:
- Scripts: `scripts/` (edit directly)
- Scenes: `scenes/` (`.tscn` files are text — edit with care or use editor)
- Assets: `assets/` (import models/audio/textures here)
- Data: `data/` (`.tres` resource files)
