# Unity 6 Project Scaffold

## Baseline
- Editor baseline: Unity 6 (6000.0)
- Render pipeline package: Universal Render Pipeline 17.0.3
- Input System package: 1.11.2
- UI package: Unity UI 2.0.0
- Target platform: Android

The package manifest pins package versions for repeatable dependency resolution. Unity may update `Packages/packages-lock.json` after the first successful project open. Commit that generated lock file after verifying the resolved packages.

## Open the project
1. Install Unity 6 (6000.0 series) through Unity Hub.
2. Include Android Build Support, Android SDK & NDK Tools, and OpenJDK.
3. Clone this repository or download it as a ZIP.
4. Open the repository root in Unity Hub. The root contains `Assets`, `Packages`, and `ProjectSettings`.
5. Allow Unity Package Manager to resolve the manifest.
6. If Unity reports a package resolution issue, do not delete the manifest. Check the Editor version and Package Manager error details first.

## URP setup
The URP package is included in the manifest, but a configured Universal Render Pipeline asset and renderer asset still need to be created in the Unity Editor and assigned under:
- Edit > Project Settings > Graphics
- Edit > Project Settings > Quality

This is intentional: the repository does not yet contain a validated URP renderer configuration or platform-specific quality profile.

## Input setup
The Input System package is installed as a dependency. The current movement prototype exposes public methods for touch UI integration. A formal Input Actions asset and action map will be added in a later input integration pass.

For initial Editor testing, enable the legacy Input Manager as well if using the prototype's optional keyboard fallback. In Player Settings, set Active Input Handling to Both if the project needs both input backends during transition.

## Android player settings checklist
After opening the project:
1. Switch Build Settings to Android.
2. Set a unique application identifier before creating distributable builds.
3. Choose portrait/landscape orientation deliberately; the FPS game is expected to use landscape.
4. Set minimum API level according to the target device range and current Play requirements.
5. Configure IL2CPP and ARM64 for release builds.
6. Test touch input, thermal behavior, memory use, and frame pacing on physical devices.

## Current limitations
- No playable scene, configured URP asset, renderer asset, player prefab, or Android APK has been committed yet.
- The first movement scripts are prototypes and need Editor compilation and device testing.
- Unity-generated `.meta` files and `packages-lock.json` should be committed after the first successful import.
