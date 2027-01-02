# Engine Migration: Unity to Godot

Project Eclipse is moving from Unity 6 to Godot 4. The game design remains unchanged; only the engine, project structure, runtime APIs and implementation language are changing.

## Migration mapping
| Unity | Godot |
| --- | --- |
| GameObject / Transform | Node / Node3D |
| CharacterController | CharacterBody3D |
| Camera | Camera3D |
| NavMeshAgent | NavigationAgent3D |
| MonoBehaviour | Node-derived GDScript |
| ScriptableObject | Resource |
| Unity UI | Control nodes |
| Animator | AnimationPlayer / AnimationTree |
| Physics.Raycast | PhysicsDirectSpaceState3D |
| PlayerPrefs | ConfigFile or save system |

## Migration rules
- Rebuild gameplay behavior in Godot; do not mechanically translate Unity APIs.
- Preserve the existing game design baseline and feature roadmap.
- Use GDScript for the initial runtime implementation.
- Prefer Resources for tunable weapons, perks, zombie types, power-ups and upgrades.
- Keep mobile controls independent from movement implementation.
- Use the Compatibility renderer as the initial Android baseline. Re-evaluate Mobile or Forward+ only after device profiling and renderer support checks.
- Add original assets only, with licenses recorded.

## First converted systems
- Godot project configuration
- Boot test scene
- CharacterBody3D movement prototype
- First-person look controller
- Mobile control relay API

These systems are initial scaffolding, not yet editor-validated.
