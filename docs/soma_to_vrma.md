# SOMA → VRMA (Kimodo idle for Celia)

## Why Kimodo alone is not enough

Kimodo outputs **SOMA-30** local rotations (`local_rotations_xyzw.f32`), not
VRoid `J_Bip_*` bones. Celia’s Filament/SceneKit viewers play **glTF
animations on VRM humanoid nodes**. So we retarget:

```text
Kimodo prompt → SOMA f32 → tool/soma_to_vrm_idle.py → Celia_filament.glb Idle
                                              ↘ assets/avatars/celia_idle.vrma
```

Hinata / Mixamo idle is **not** used.

## Generate a standing female idle (Kimodo)

```powershell
cd C:\Users\ADMIN\Desktop\kimodo.cpp
$env:PATH = "$PWD\build-win\bin;$PWD\build-win;$env:PATH"
# Prompt: prompts\celia_female_idle.txt
.\build-win\kmd-generate.exe `
  .\models\kimodo-soma-rp-v1.1-f32.gguf `
  .\Llama-3-Kimodo-Q4_K_M.gguf `
  .\prompts\celia_female_idle.txt `
  96 80 7 `
  .\out\celia_female_idle
```

## Bake onto Celia

```powershell
cd C:\Users\ADMIN\Desktop\celia_IOS
python tool\soma_to_vrm_idle.py
# or full pipeline:
python tool\vrm_to_filament_glb.py
```

## Bone map (SOMA → VRM humanoid)

| SOMA | VRM |
|------|-----|
| Hips | hips |
| Spine1 | spine |
| Spine2 | chest |
| Chest | upperChest |
| Neck1 | neck |
| Head | head |
| Left/Right Shoulder, Arm, ForeArm, Hand | left/right Shoulder, UpperArm, LowerArm, Hand |
| Left/Right Leg, Shin, Foot, ToeBase | left/right UpperLeg, LowerLeg, Foot, Toes |

Jaw / eyes / finger stubs are skipped.

## Retarget math

SOMA locals are treated as rest≈identity parent-local rotations:

`celia_local(t) = celia_bind * soma_local(t)`

## Outputs

- `android/.../Celia_filament.glb` + iOS copy — `animations[0].name = "Idle"`
- `assets/avatars/celia_idle.vrma` — skeleton-only VRMC_vrm_animation clip
