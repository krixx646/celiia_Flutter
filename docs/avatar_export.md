# Celia avatar export (VRM → Filament/SceneKit GLB)

The live app does **not** load `Celia.vrm`. It loads a derived file:

| Platform | Path |
|----------|------|
| Android | `android/app/src/main/assets/avatars/Celia_filament.glb` |
| iOS | `ios/Runner/Celia_filament.glb` |

Spring metadata (hair / secondary bones):

| Platform | Path |
|----------|------|
| Android | `android/app/src/main/assets/avatars/celia_spring_bones.json` |
| iOS | `ios/Runner/celia_spring_bones.json` |

Source authoring file (gitignored): `assets/avatars/Celia.vrm`

## One-command export

After editing Celia in VRoid Studio and saving `assets/avatars/Celia.vrm`:

```powershell
python tool\vrm_to_filament_glb.py
```

This:

1. Strips `VRMC_*` extensions (keeps `KHR_materials_unlit` — required for VRoid albedo)
2. Writes `Celia_filament.glb` + `celia_spring_bones.json`
3. Syncs Android ↔ iOS GLB copies
4. Runs `tool/validate_celia_glb.py`

Manual sync only (if you already have a GLB):

```powershell
.\tool\sync_celia_glb.ps1 -Source path\to\Celia_filament.glb
python tool\validate_celia_glb.py
```

Both platform GLB copies must be **byte-identical**. The validator enforces that.

## Morph contract (do not reorder)

Native Android (`CELIA_FACE_MORPHS`) and iOS (`faceMorphs`) hard-code this
order because Filament 1.71 does not expose morph names. Lip-sync needs at
least: `Fcl_MTH_A`, `Fcl_MTH_I`, `Fcl_MTH_U`, `Fcl_MTH_E`, `Fcl_MTH_O`,
`Fcl_MTH_Close`, `Fcl_EYE_Close`.

If you change morph order or names in VRoid, update:

- `android/app/src/main/kotlin/eu/thefit/celia/avatar/CeliaAvatarPlatformView.kt`
- `ios/Runner/CeliaAvatarPlatformView.swift`
- `tool/validate_celia_glb.py` (`EXPECTED_FACE_MORPHS`)

## Runtime face cues (Dart)

`CeliaAvatarController` composes:

1. **Expression** from `CeliaAvatarMorphs.forState` (idle / listening / thinking / speaking)
2. **Speech** mouth weights from lip-sync (override on shared keys)
3. **Blink** temporarily sets `Fcl_EYE_Close` without wiping the rest

## Runtime motion (native)

| Feature | Implementation |
|---------|----------------|
| Idle | Kimodo SOMA female idle → VRM (`tool/soma_to_vrm_idle.py`); also writes `assets/avatars/celia_idle.vrma` |
| Hair bounce | Simplified spring from `celia_spring_bones.json` (`CeliaSpringBones`) |
| Root sway | Reduced secondary sway on the avatar root |
| Skinning (iOS) | `CeliaGLBAsset` builds `SCNSkinner` so bones deform the mesh |

Not a full MToon / VRMC_springBone port — quality-first approximations that read well on a phone.

## Phone debug checklist

Profile → **VRM Avatar** (debug builds):

1. Model loads, bust framing, no crash
2. Idle: soft breathe / sway; hair tips move slightly
3. `listening` / `thinking`: face cues + motion continue
4. `speak (real TTS)`: mouth visemes; hair can settle after speech starts/stops
5. Blink does not wipe mouth / expression
6. Standing idle (arms down), not T-pose; soft breathe visible

## Runtime entry points

- Dart: `lib/avatar/celia_avatar_view.dart` → MethodChannel `eu.thefit.celia/vrm_avatar`
- Android: Filament `ModelViewer`, asset `avatars/Celia_filament.glb`
- iOS: SceneKit + `CeliaGLBAsset.swift`, bundle `Celia_filament.glb`
- Feature flag: `--dart-define=ENABLE_VRM_AVATAR=false` to hide UI (default on)

## Out of scope (still)

- Full MToon (matcap, shade textures, outlines)
- Authored Blender idle clips
- Perfect VRM spring numerical match
