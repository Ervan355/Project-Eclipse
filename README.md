# PROJECT ECLIPSE

A single-player, round-based FPS Zombies game for Android, built with **Godot 4 and GDScript**.

## Current status
- Engine migration: Unity 6 to Godot 4
- Current milestone: Godot foundation and FPS movement prototype
- Primary target: Android
- Renderer baseline: Compatibility renderer for broad mobile support
- Main scene: `Scenes/Boot.tscn`

The repository now contains an initial Godot project scaffold and converted movement prototypes. It has not yet been opened, parsed, or tested in the Godot Editor, and it is not a playable finished game or APK.

## Game vision
Classic round-based Zombies gameplay combined with modern FPS movement, weapon handling and mobile-first controls. Development is incremental and every system is versioned in this repository.

## Gameplay pillars
- Single-player, round-based zombie survival
- Points, barricades, doors, power switch, Mystery Box and Wall Buys
- Perks, armor, Field Upgrades, power-ups and Wonder Weapons
- Three-tier Pack-a-Punch and Ammo Mods
- Match progression and permanent player/weapon progression
- Realistic visual direction with Android performance constraints

## Movement target
Walk, sprint, tactical sprint, omnidirectional movement, slide, slide cancel, directional dives, crouch, prone, jump, mantling, dynamic FOV and weapon locomotion feedback. The current GDScript controller is only an early prototype; the complete feature set remains on the roadmap.

## Map 01: Project Eclipse
An abandoned military research facility in a remote mountain region:
1. Starting Yard
2. Military Barracks
3. Generator Room
4. Medical Laboratory
5. Weapons Storage
6. Underground Facility
7. Containment Chamber

## Roadmap
| Version | Milestone |
| --- | --- |
| v0.1 | Godot foundation, FPS movement and Omnimovement |
| v0.2 | FPS weapon handling |
| v0.3 | Shooting, recoil, ADS and reload |
| v0.4 | Zombie AI |
| v0.5 | Round system |
| v0.6 | Points and economy |
| v0.7 | Perk system |
| v0.8 | Mystery Box and Wall Buy |
| v0.9 | Pack-a-Punch and Ammo Mods |
| v1.0 | Armor and Field Upgrades |
| v1.1 | Power-ups and voice announcements |
| v1.2 | Project Eclipse map |
| v1.3 | Permanent progression |
| v1.4 | Android optimization and release pipeline |

## Repository layout
```
project.godot
Scenes/
Scripts/
  Player/
  Weapons/
  Zombies/
  RoundSystem/
  Perks/
  PowerUps/
  FieldUpgrades/
  Armor/
  Progression/
Docs/
```

## Development principles
- Modular, independently testable gameplay systems.
- Data-driven configuration with Godot Resources where practical.
- Separate input handling from movement logic.
- Mobile touch controls as a first-class input method.
- Avoid unnecessary per-frame allocations and expensive mobile effects.
- Test in the Godot Editor and on Android before marking features complete.
- Use original assets and respect third-party licenses.
