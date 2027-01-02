# Claude Instructions for Project Eclipse

## Project identity
Project Eclipse is a single-player, round-based FPS Zombies game for Android.
- Engine: Unity 6 (6000.0 series)
- Render pipeline: URP
- Language: C#
- Input: Unity Input System, with mobile touch controls as a first-class target
- Main branch: main

## Working rules
1. Read README.md, Docs/GAME_DESIGN_BASELINE.md, Docs/ROADMAP.md and the relevant scripts before changing code.
2. Preserve the established game design. Do not silently remove or simplify requested features.
3. Implement systems as small, modular milestones. Do not dump unrelated systems into one giant manager.
4. Keep runtime code under Assets/ProjectEclipse/Scripts and editor-only code under Assets/ProjectEclipse/Editor.
5. Use namespaces rooted at ProjectEclipse.
6. Prefer serialized configuration and ScriptableObjects for tunable content.
7. Mobile performance matters: avoid per-frame allocations, excessive physics queries, and unnecessary Update loops.
8. Use the new Input System for production input. Any legacy keyboard fallback must be isolated and documented.
9. Do not add copyrighted Call of Duty assets, extracted sounds, models, textures, maps, or proprietary code. Use original placeholder assets and original implementations inspired by broad gameplay concepts.
10. Do not mark a feature complete unless it has been compiled and tested in Unity. If Unity is unavailable, state that validation is pending.
11. Do not commit generated Library, Temp, Obj, Logs, UserSettings, Build, or other local cache folders.
12. Preserve existing user changes. Never force-push or rewrite history unless explicitly requested.

## Core gameplay requirements
- Classic round-based zombie survival with escalating waves and pacing.
- First-person movement targeting modern Omnimovement: walk, sprint, tactical sprint, directional movement, slide, slide cancel, dive, crouch, prone, jump, mantle, responsive camera and weapon feedback.
- Firearms, weapon switching, ADS, recoil, reload, ammo, hit detection and damage.
- Multiple zombie archetypes, navigation, target selection, attacks, damage, death and round spawning.
- Points/economy, doors, barricades, power switch, Mystery Box and Wall Buys.
- Perks: implement a broad catalogue covering the perk concepts listed in Docs/GAME_DESIGN_BASELINE.md, using original names/art/audio where needed to avoid trademark confusion.
- Pack-a-Punch with three tiers and modular Ammo Mods.
- Armor with three tiers and armor plates.
- Field Upgrades: Aether Shroud, Ring of Fire, Healing Aura, Frenzied Guard, Toxic Growth, Energy Mine and Tesla Storm as design inspirations; create original game implementations and names if needed.
- Power-ups including Max Ammo, Insta-Kill, Nuke, Carpenter, Double Points, Fire Sale, Death Machine, Bonus Points, Full Power and Max Armor.
- Original voice announcements with audio priority.
- Map 01: abandoned mountain military research facility, with the seven zones documented in the game design baseline.
- Match reset plus persistent XP, weapon progression, unlocks, challenges and statistics.

## Build and validation
- First validate package resolution and compile in Unity 6.
- Then create/validate a boot scene, player prefab, mobile HUD, test weapon, zombie prefab and round test arena.
- Add automated EditMode/PlayMode tests for pure logic where practical.
- Android builds must be produced through a licensed Unity Editor or an appropriately configured Unity build runner.
- Never claim an APK exists unless a build artifact was actually generated and verified.

## Current repository caveat
The current repository is a scaffold with early movement prototypes. It is not yet a playable Unity game. Existing scripts need review and validation before being treated as production-ready.
