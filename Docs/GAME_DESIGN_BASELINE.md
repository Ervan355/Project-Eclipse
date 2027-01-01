# Project Eclipse - Game Design Baseline

## High concept
A single-player Android FPS Zombies experience. The match loop follows classic round-based survival: defeat increasingly difficult waves, earn points, open routes, activate power, acquire equipment, and survive as long as possible.

## Pillars
1. Readable, responsive first-person combat.
2. Increasing pressure through round progression.
3. Meaningful point spending and route decisions.
4. Build variety through perks, armor, Field Upgrades, Ammo Mods, and weapons.
5. Mobile performance without abandoning the intended visual quality.

## Platform and technology
- Engine: Unity 6
- Render pipeline: Universal Render Pipeline
- Primary target: Android
- Language: C#
- Initial input: touch controls, with editor/keyboard support for development.

## Map 01: Project Eclipse
Setting: abandoned military research facility in a remote mountain region.

Planned areas:
- Starting Yard
- Military Barracks
- Generator Room
- Medical Laboratory
- Weapons Storage
- Underground Facility
- Containment Chamber

The map will be assembled as connected playable zones. Doors, power dependencies, and progression gates will be data-driven where practical.

## Player movement target
Modern Omnimovement-inspired feature target:
- Walk, sprint, tactical sprint.
- Omnidirectional sprint and air control tuning.
- Slide and slide cancel.
- Directional dive.
- Crouch and prone.
- Jump and mantling.
- Dynamic FOV and camera feedback.
- Weapon pose/locomotion animation integration.

The first implementation is a controller prototype. It does not yet include production animation, networking, mantle detection, prone capsule transitions, or final movement tuning.

## Combat and equipment target
- Firearm categories with individual handling characteristics.
- ADS, recoil, reload, weapon switching, and hit feedback.
- Mystery Box and Wall Buy.
- Wonder Weapon archetypes.
- Pack-a-Punch with three upgrade tiers.
- Ammo Mods: Napalm Burst, Cryofreeze, Dead Wire, Brain Rot, and Shatter Blast.
- Elemental Pop can trigger a random owned Ammo Mod effect.

## Perk target
The perk catalogue is intended to cover perks across Call of Duty Zombies eras, including classic and newer variants. Candidate families include Jugger-Nog, Quick Revive, Speed Cola, Double Tap, Stamin-Up, Deadshot Daiquiri, PhD Flopper, Mule Kick, Electric Cherry, Widow's Wine, Vulture Aid, Tombstone, Death Perception, Elemental Pop, Dying Wish, Victorious Tortoise, Bandolier Bandit, Timeslip, Blood Wolf Bite, and Ethereal Razor.

Names and mechanics will be reviewed and implemented as original, balanced gameplay data. The project must not include copied proprietary game assets.

## Armor and Field Upgrades
Armor target is a three-tier system inspired by modern Zombies: health and armor are separate values, armor plates restore armor, and equipment/vest upgrades can affect survivability.

One selected Field Upgrade is active at a time. Planned abilities:
- Aether Shroud
- Ring of Fire
- Healing Aura
- Frenzied Guard
- Toxic Growth
- Energy Mine
- Tesla Storm

Field Upgrade charge is earned through combat. Full Power instantly refills the charge meter.

## Power-ups
Planned drops include Max Ammo, Insta-Kill, Nuke, Carpenter, Double Points, Fire Sale, Death Machine, Bonus Points, Full Power, and Max Armor. Voice announcements will use priority/queue rules to avoid unintelligible overlap.

## Progression
Match progression resets at the end of a match and includes points, weapons, perks, armor, upgrades, and map access.

Permanent progression may include player XP/level, weapon XP/levels, weapon unlocks, attachments, challenges, achievements, statistics, and a persistent upgrade currency. Exact economy and balancing remain to be designed.

## Design and implementation constraints
- Single-player only.
- Mobile-first controls and readable HUD.
- Modular systems with explicit ownership and lifecycle.
- Avoid expensive per-frame allocations.
- Prefer ScriptableObjects/data assets for large catalogues.
- Do not bundle third-party assets without checking their licenses.
