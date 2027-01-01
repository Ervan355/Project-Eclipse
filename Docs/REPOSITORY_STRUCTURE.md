# Repository Structure

```
Assets/
  ProjectEclipse/
    Art/
    Prefabs/
    Scenes/
    Scripts/
      Player/
      UI/
Docs/
Packages/
ProjectSettings/
```

Gameplay code lives under `Assets/ProjectEclipse/Scripts` and compiles into the `ProjectEclipse.Runtime` assembly. New systems should use the `ProjectEclipse` namespace and keep input, presentation, and gameplay rules separated.

Unity owns generated asset metadata. Add assets through the Editor where possible, then commit both the asset and its matching `.meta` file.
