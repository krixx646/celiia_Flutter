"""Validate Celia's shipped Filament/SceneKit GLB against the lip-sync contract.

Checks both platform copies:
  android/app/src/main/assets/avatars/Celia_filament.glb
  ios/Runner/Celia_filament.glb

Exit 0 on success. Exit 1 with a clear message on failure.

Usage:
  python tool/validate_celia_glb.py
  python tool/validate_celia_glb.py path/to/Celia_filament.glb
"""

from __future__ import annotations

import hashlib
import json
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

DEFAULT_PATHS = [
    ROOT / "android" / "app" / "src" / "main" / "assets" / "avatars" / "Celia_filament.glb",
    ROOT / "ios" / "Runner" / "Celia_filament.glb",
]

# Must stay in sync with:
#   android/.../CeliaAvatarPlatformView.kt  CELIA_FACE_MORPHS
#   ios/Runner/CeliaAvatarPlatformView.swift faceMorphs
EXPECTED_FACE_MORPHS = [
    "Fcl_ALL_Neutral",
    "Fcl_ALL_Angry",
    "Fcl_ALL_Fun",
    "Fcl_ALL_Joy",
    "Fcl_ALL_Sorrow",
    "Fcl_ALL_Surprised",
    "Fcl_BRW_Angry",
    "Fcl_BRW_Fun",
    "Fcl_BRW_Joy",
    "Fcl_BRW_Sorrow",
    "Fcl_BRW_Surprised",
    "Fcl_EYE_Natural",
    "Fcl_EYE_Angry",
    "Fcl_EYE_Close",
    "Fcl_EYE_Close_R",
    "Fcl_EYE_Close_L",
    "Fcl_EYE_Fun",
    "Fcl_EYE_Joy",
    "Fcl_EYE_Joy_R",
    "Fcl_EYE_Joy_L",
    "Fcl_EYE_Sorrow",
    "Fcl_EYE_Surprised",
    "Fcl_EYE_Spread",
    "Fcl_EYE_Iris_Hide",
    "Fcl_EYE_Highlight_Hide",
    "Fcl_MTH_Close",
    "Fcl_MTH_Up",
    "Fcl_MTH_Down",
    "Fcl_MTH_Angry",
    "Fcl_MTH_Small",
    "Fcl_MTH_Large",
    "Fcl_MTH_Neutral",
    "Fcl_MTH_Fun",
    "Fcl_MTH_Joy",
    "Fcl_MTH_Sorrow",
    "Fcl_MTH_Surprised",
    "Fcl_MTH_SkinFung",
    "Fcl_MTH_SkinFung_R",
    "Fcl_MTH_SkinFung_L",
    "Fcl_MTH_A",
    "Fcl_MTH_I",
    "Fcl_MTH_U",
    "Fcl_MTH_E",
    "Fcl_MTH_O",
    "Fcl_HA_Hide",
    "Fcl_HA_Fung1",
    "Fcl_HA_Fung1_Low",
    "Fcl_HA_Fung1_Up",
    "Fcl_HA_Fung2",
    "Fcl_HA_Fung2_Low",
    "Fcl_HA_Fung2_Up",
    "Fcl_HA_Fung3",
    "Fcl_HA_Fung3_Up",
    "Fcl_HA_Fung3_Low",
    "Fcl_HA_Short",
    "Fcl_HA_Short_Up",
    "Fcl_HA_Short_Low",
]

REQUIRED_MOUTH = ["Fcl_MTH_A", "Fcl_MTH_I", "Fcl_MTH_U", "Fcl_MTH_E", "Fcl_MTH_O", "Fcl_MTH_Close"]
REQUIRED_EYE = ["Fcl_EYE_Close"]
FORBIDDEN_EXTENSIONS = {"VRMC_vrm", "VRMC_springBone", "VRMC_materials_mtoon"}


def load_gltf_json(path: Path) -> dict:
    data = path.read_bytes()
    if len(data) < 12:
        raise ValueError(f"{path}: file too small to be a GLB")
    magic, version, length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError(f"{path}: not a GLB (bad magic {magic!r})")
    if version != 2:
        raise ValueError(f"{path}: unsupported glTF version {version}")
    if length > len(data):
        raise ValueError(f"{path}: truncated GLB (header length {length}, file {len(data)})")

    offset = 12
    while offset + 8 <= length:
        chunk_len, chunk_type = struct.unpack_from("<I4s", data, offset)
        offset += 8
        chunk = data[offset : offset + chunk_len]
        offset += chunk_len
        if chunk_type == b"JSON":
            return json.loads(chunk.decode("utf-8"))
    raise ValueError(f"{path}: no JSON chunk")


def face_target_names(gltf: dict) -> list[str] | None:
    """Return extras.targetNames from the first Face morph primitive, if any."""
    meshes = gltf.get("meshes") or []
    for mesh in meshes:
        name = (mesh.get("name") or "").lower()
        for prim in mesh.get("primitives") or []:
            targets = prim.get("targets") or []
            if not targets:
                continue
            extras = prim.get("extras") or {}
            names = extras.get("targetNames")
            if isinstance(names, list) and names:
                if "face" in name or names[0].startswith("Fcl_"):
                    return [str(n) for n in names]
            # Mesh-level extras (some exporters)
            mesh_extras = mesh.get("extras") or {}
            mesh_names = mesh_extras.get("targetNames")
            if isinstance(mesh_names, list) and mesh_names:
                return [str(n) for n in mesh_names]
    return None


def morph_primitive_count(gltf: dict) -> int:
    count = 0
    for mesh in gltf.get("meshes") or []:
        for prim in mesh.get("primitives") or []:
            if prim.get("targets"):
                count += 1
    return count


def validate(path: Path) -> list[str]:
    errors: list[str] = []
    if not path.is_file():
        return [f"missing file: {path}"]

    try:
        gltf = load_gltf_json(path)
    except Exception as exc:  # noqa: BLE001
        return [f"{path}: {exc}"]

    used = set(gltf.get("extensionsUsed") or [])
    forbidden = used & FORBIDDEN_EXTENSIONS
    if forbidden:
        errors.append(
            f"{path.name}: still contains VRM extensions {sorted(forbidden)}; "
            "export must strip VRMC_* for Filament/SceneKit"
        )

    meshes = gltf.get("meshes") or []
    if len(meshes) < 1:
        errors.append(f"{path.name}: no meshes")

    animations = gltf.get("animations") or []
    # Informational only — current app is bind-pose + morphs. Not an error.

    names = face_target_names(gltf)
    if not names:
        errors.append(
            f"{path.name}: Face morph extras.targetNames missing — "
            "lip-sync cannot map Fcl_MTH_* / Fcl_EYE_*"
        )
    else:
        if len(names) < len(EXPECTED_FACE_MORPHS):
            errors.append(
                f"{path.name}: expected at least {len(EXPECTED_FACE_MORPHS)} face morphs, "
                f"got {len(names)}"
            )
        # Exact prefix order for the names we ship in native code.
        for i, expected in enumerate(EXPECTED_FACE_MORPHS):
            if i >= len(names):
                break
            if names[i] != expected:
                errors.append(
                    f"{path.name}: morph[{i}] is {names[i]!r}, expected {expected!r}"
                )
                break
        for required in REQUIRED_MOUTH + REQUIRED_EYE:
            if required not in names:
                errors.append(f"{path.name}: missing required morph {required!r}")

    prims = morph_primitive_count(gltf)
    if prims < 1:
        errors.append(f"{path.name}: no morph-target primitives")

    return errors


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def main(argv: list[str]) -> int:
    paths = [Path(p) for p in argv[1:]] if len(argv) > 1 else list(DEFAULT_PATHS)
    all_errors: list[str] = []
    digests: dict[str, str] = {}

    for path in paths:
        print(f"Checking {path.relative_to(ROOT) if path.is_absolute() and ROOT in path.parents else path}")
        errs = validate(path)
        if errs:
            all_errors.extend(errs)
            for e in errs:
                print(f"  FAIL: {e}")
        else:
            digest = sha256(path)
            digests[str(path)] = digest
            gltf = load_gltf_json(path)
            names = face_target_names(gltf) or []
            print(
                f"  OK: {path.stat().st_size} bytes, "
                f"{len(gltf.get('meshes') or [])} meshes, "
                f"{morph_primitive_count(gltf)} morph prims, "
                f"{len(names)} face morphs, "
                f"sha256={digest[:12]}…"
            )

    if len(digests) >= 2:
        unique = set(digests.values())
        if len(unique) != 1:
            all_errors.append(
                "Android and iOS Celia_filament.glb differ — run tool/sync_celia_glb.ps1"
            )
            print("  FAIL: platform GLB copies are not byte-identical")
        else:
            print("  OK: Android and iOS copies match")

    if all_errors:
        print(f"\n{len(all_errors)} error(s)")
        return 1
    print("\nAll Celia GLB checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
