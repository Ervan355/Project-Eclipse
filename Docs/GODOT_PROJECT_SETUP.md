# Godot Project Setup

## Engine baseline
- Godot 4.x, stable release
- GDScript
- Primary target: Android
- Renderer: Compatibility (OpenGL) for broad mobile compatibility during early development
- Project file: project.godot
- Main scene: Scenes/Boot.tscn

## Open on desktop
1. Install a stable Godot 4 release.
2. Clone this repository.
3. Import the repository root containing project.godot.
4. Open Scenes/Boot.tscn and run the project.
5. Check the debugger for script or scene errors.

## Open on Android
1. Install the official Godot Editor Android application from a trusted official distribution source.
2. Download or clone the repository into a folder accessible to the editor.
3. Import the folder containing project.godot.
4. Open the project and run the boot scene.
5. For source control, use a Git client or GitHub workflow that supports your Android device.

The Android editor has workflow and device limitations compared with desktop. Large 3D scenes, asset imports, debugging and export configuration may be more comfortable on a PC.

## Android export
Android export requires the matching Godot export templates and Android build toolchain. Install/configure the Android SDK, Java SDK and export templates according to the documentation for the exact Godot version in use. Configure a unique package name and signing credentials for release builds. Never commit signing keys or passwords.

## Current prototype
The first Godot conversion includes a simple boot scene, a CharacterBody3D player controller, keyboard movement, basic slide/dive prototype and mobile-control relay methods. It is not yet a complete Omnimovement implementation and has not yet been validated in the Godot editor or on an Android device.

## Next validation steps
- Import project and check parser errors.
- Run the boot scene and verify floor collision, camera and movement.
- Add touch joystick and look region UI.
- Fix input mappings and tune mobile sensitivity.
- Add slide cancel, prone, mantle, stamina, animation state machine and weapon pose integration.
