# Claude Instructions for Project Eclipse

## Project identity
Project Eclipse is a single-player, round-based FPS Zombies game for Android.
- Engine: Godot 4 (stable release)
- Language: GDScript
- Renderer baseline: Compatibility for broad mobile support
- Main scene: res://Scenes/Boot.tscn
- Main branch: main

## Working rules
1. Read README.md, Docs/GAME_DESIGN_BASELINE.md, Docs/ROADMAP.md, Docs/ENGINE_MIGRATION.md and relevant scripts before changing code.
2. Preserve the established game design. Do not silently remove or simplify requested features.
3. Implement systems as small, modular milestones. Avoid giant all-in-one managers.
4. Keep gameplay code under Scripts and scenes under Scenes.
5. Use class names rooted at Eclipse/Project Eclipse conventions and keep naming consistent.
6. Prefer Resources for tunable weapons, perks, zombie types, power-ups and upgrades.
7. Mobile performance matters: avoid per-frame allocations, excessive physics queries and unnecessary process loops.
8. Mobile touch input is a first-class requirement. Keep touch UI separate from gameplay logic.
9. Do not add copyrighted Call of Duty assets, extracted sounds, models, textures, maps or proprietary code. Use original assets and original implementations inspired by broad gameplay concepts.
10. Do not mark a feature complete unless it has been parsed and tested in Godot. If the editor is unavailable, state that validation is pending.
11. Do not commit .godot, build caches, APKs or private signing credentials.
12. Preserve existing user changes. Never force-push or rewrite history unless explicitly requested.

## Core gameplay requirements
- Classic round-based zombie survival with escalating waves and pacing.
- Modern Omnimovement target: walk, sprint, tactical sprint, directional movement, slide, slide cancel, dive, crouch, prone, jump, mantle, responsive camera and weapon feedback.
- Firearms, weapon switching, ADS, recoil, reload, ammo, hit detection and damage.
- Multiple zombie archetypes, navigation, target selection, attacks, damage, death and round spawning.
- Points/economy, doors, barricades, power switch, Mystery Box and Wall Buys.
- Broad perk catalogue covering the concepts in Docs/GAME_DESIGN_BASELINE.md.
- Pack-a-Punch with three tiers and modular Ammo Mods.
- Three-tier armor and armor plates.
- Field Upgrade concepts: Aether Shroud, Ring of Fire, Healing Aura, Frenzied Guard, Toxic Growth, Energy Mine and Tesla Storm.
- Power-ups including Max Ammo, Insta-Kill, Nuke, Carpenter, Double Points, Fire Sale, Death Machine, Bonus Points, Full Power and Max Armor.
- Original voice announcements with audio priority.
- Map 01: abandoned mountain military research facility with seven zones in the game design baseline.
- Match reset plus persistent XP, weapon progression, unlocks, challenges and statistics.

## Validation and builds
- Import project.godot in Godot 4 and resolve parser/resource errors first.
- Validate Scenes/Boot.tscn, player collision, camera and movement.
- Add automated tests for pure logic where practical.
- Android export requires compatible Godot export templates and Android SDK/JDK setup.
- Never claim an APK exists unless a build artifact was actually generated and verified.

## Migration status
The repository was originally scaffolded for Unity. Godot is now the active engine. Old Unity scaffolding is being retired as the Godot implementation is established. The current Godot controller and scene are early prototypes, not a complete game.
