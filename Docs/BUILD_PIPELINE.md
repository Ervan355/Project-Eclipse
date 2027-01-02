# Build Pipeline

## Current state
The repository is not yet validated in Unity Editor and does not currently contain a verified playable scene or Android APK. The package manifest and editor version are pinned, but package resolution and compilation still need to be tested.

## Recommended build sequence
1. Clone the repository.
2. Open the repository root in Unity Hub using Unity 6 (6000.0 series).
3. Install Android Build Support, Android SDK & NDK Tools, and OpenJDK through Unity Hub.
4. Allow Package Manager to resolve all packages.
5. Resolve all Console errors before creating a build.
6. Create/validate the URP pipeline asset, boot scene, player prefab, mobile HUD and test arena.
7. Add the boot scene to Build Settings / Build Profiles.
8. Set Android as the active platform and configure package identifier, orientation, minimum API level and scripting backend.
9. Build and test on a physical Android device.

## GitHub Actions
A manual workflow is provided at .github/workflows/unity-android-build.yml. It uses GameCI's Unity Builder action and requires Unity licensing credentials to be configured as repository Actions secrets.

Required secrets:
- UNITY_LICENSE: the Unity license file contents in the format accepted by GameCI.
- UNITY_EMAIL: Unity account email, if required by the chosen activation method.
- UNITY_PASSWORD: Unity account password, if required by the chosen activation method.

Do not commit license files, credentials, keystores, passwords, or signing keys to this repository.

The workflow may require updates to match the exact Unity license type and GameCI activation method. A successful workflow is not guaranteed until the secrets and Unity project are correctly configured.

## Build artifacts
The workflow uploads the generated Android output as a GitHub Actions artifact. It does not publish to Google Play. Release signing and store deployment must be configured separately.

## Local alternative
If Unity installation remains blocked, Claude or another coding assistant can still inspect and edit source code in the repository. However, actual Unity compilation requires a Unity Editor installation or a licensed remote build environment. A generic C# compiler cannot validate all Unity APIs, assets, scenes or Android player settings.
