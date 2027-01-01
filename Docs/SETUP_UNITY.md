# Unity Setup - Movement Prototype

This guide describes how to integrate the current source scripts into a Unity 6 URP project. The repository currently contains source components and documentation, not a fully generated Unity project.

## 1. Create the Unity project
1. Install a Unity 6 editor with Android Build Support, Android SDK & NDK Tools, and OpenJDK.
2. Create a 3D URP project.
3. Copy the repository's `Assets/ProjectEclipse` folder into the project's `Assets` directory.
4. Keep the repository's `Docs` folder available for reference.

## 2. Create a basic player
1. Create a Capsule named `Player`.
2. Add a `CharacterController` component.
3. Add `PlayerMovement` to the same GameObject.
4. Create a child GameObject named `CameraPivot` around the player's eye height.
5. Add a Camera as a child of `CameraPivot`.
6. Assign `CameraPivot` to the PlayerMovement camera pivot field.
7. Tune the CharacterController height, radius, center, and step offset to match the capsule.

## 3. Add look control
1. Add `PlayerLookMobileBridge` to the Player or a dedicated input object.
2. Assign the Player transform to Player Body.
3. Assign CameraPivot to Camera Pivot.
4. Connect a UI drag/pointer handler to `AddLookDelta(Vector2)`.
5. Adjust sensitivity and invert-Y to taste.

## 4. Connect movement UI
Add `MobileControlRelay` to a UI object and assign the PlayerMovement reference.

Connect a virtual joystick's Vector2 output to `SetMoveVector(Vector2)`. Ensure the joystick sends Vector2.zero when released.

For press/hold buttons, connect pointer-down and pointer-up events:
- Sprint: `SprintDown()` / `SprintUp()`
- Tactical sprint: `TacticalSprintDown()` / `TacticalSprintUp()`
- Crouch: `CrouchDown()` / `CrouchUp()`

For tap buttons:
- Jump: `Jump()`
- Slide: `Slide()`
- Dive: `Dive()`

## 5. Current prototype limitations
- Slide and dive are timed movement states with capsule height changes, not final animation-driven implementations.
- Slide cancel is not yet implemented as a dedicated mechanic.
- Prone, mantle detection, stamina, weapon pose/animation integration, and production camera effects are not implemented.
- The current CharacterController prototype needs collision testing, camera clearance checks, and device tuning.
- Keyboard fallback depends on Unity's legacy input handling being enabled. Mobile controls use the public bridge methods.
- No Unity Editor compile or Android device test has been run from this repository integration.

## Validation checklist
- [ ] Project opens in Unity 6 URP without compile errors.
- [ ] Player capsule remains grounded and does not sink into slopes.
- [ ] Look input clamps vertical pitch and rotates the body horizontally.
- [ ] Joystick sends zero on release.
- [ ] Sprint/tactical sprint/crouch release events work correctly.
- [ ] Slide and dive restore controller height after completion.
- [ ] Test on at least one target Android device before tuning final values.
