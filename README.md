# PROJECT ECLIPSE

A single-player, round-based FPS Zombies game for Android, built with Unity 6 and URP.

## Vision
Classic round-based Zombies gameplay combined with modern FPS movement, weapon handling, and mobile-first controls. Development is incremental and every system is versioned in this repository.

## Current status
- Repository foundation: being initialized
- Current milestone: v0.1 - FPS Movement & Omnimovement
- Engine target: Unity 6
- Render pipeline: URP
- Platform: Android
- Language: C#

This repository is not yet a complete Unity project or playable APK. Project settings, package manifest, scenes, prefabs, and production assets will be added in later milestones.

## Gameplay pillars
- Single-player, round-based zombie survival
- Points, barricades, doors, power switch, Mystery Box, and Wall Buys
- Perks, armor, Field Upgrades, power-ups, and Wonder Weapons
- Three-tier Pack-a-Punch and Ammo Mods
- Match progression and permanent player/weapon progression
- Android performance and touch controls

## Movement target
Walk, sprint, tactical sprint, omnidirectional movement, slide, slide cancel, directional dives, crouch, prone, jump, mantling, dynamic FOV, and weapon locomotion feedback. Features will be implemented and validated in stages.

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
| v0.1 | FPS Movement & Omnimovement |
| v0.2 | FPS Weapon Handling |
| v0.3 | Shooting, Recoil, ADS & Reload |
| v0.4 | Zombie AI |
| v0.5 | Round System |
| v0.6 | Points & Economy |
| v0.7 | Perk System |
| v0.8 | Mystery Box & Wall Buy |
| v0.9 | Pack-a-Punch & Ammo Mods |
| v1.0 | Armor & Field Upgrade |
| v1.1 | Power-Ups & Voice Announcements |
| v1.2 | Project Eclipse Map |
| v1.3 | Permanent Progression |
| v1.4 | Android Optimization |

## Planned layout
```
Assets/ProjectEclipse/Scripts/{Player,Weapons,Zombies,RoundSystem,Perks,PowerUps,FieldUpgrades,Armor,Progression}
Assets/ProjectEclipse/{Prefabs,Animations,Materials,Audio,Models,UI,Scenes}
Docs/
Packages/
ProjectSettings/
```

## Development principles
- Modular, independently testable gameplay systems.
- Data-driven configuration where practical.
- Separate input handling from movement logic.
- Support mobile touch controls and editor testing.
- Avoid unnecessary per-frame allocations and expensive mobile effects.
- Document setup steps and known limitations.

## Licensing
Third-party assets and inspirations must be reviewed for licensing before distribution. Project ownership and distribution license are to be decided by the project owner.
