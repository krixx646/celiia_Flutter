"""SOMA (Kimodo) → VRM humanoid idle bake for Celia.

Reads Kimodo `local_rotations_xyzw.f32` (30 SOMA joints × frames) and writes:
  1. Idle animation into Celia_filament.glb (Filament / SceneKit playback)
  2. A VRM Animation `.vrma` (glTF + VRMC_vrm_animation) for tooling / reuse

SOMA joint order matches kimodo.cpp `soma30_names` (skeleton.hpp).

Usage:
  python tool/soma_to_vrm_idle.py
  python tool/soma_to_vrm_idle.py --motion path/to/out/celia_female_idle
"""

from __future__ import annotations

import argparse
import json
import math
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_MOTION = Path(r"C:\Users\ADMIN\Desktop\kimodo.cpp\out\celia_female_idle")
DEFAULT_TARGET = (
    ROOT / "android" / "app" / "src" / "main" / "assets" / "avatars" / "Celia_filament.glb"
)
DEFAULT_VRM = ROOT / "assets" / "avatars" / "Celia.vrm"
DEFAULT_VRMA = ROOT / "assets" / "avatars" / "celia_idle.vrma"
FPS = 30.0

# Kimodo SOMA-30 names (kimodo.cpp src/skeleton.hpp).
SOMA30 = [
    "Hips",
    "Spine1",
    "Spine2",
    "Chest",
    "Neck1",
    "Neck2",
    "Head",
    "Jaw",
    "LeftEye",
    "RightEye",
    "LeftShoulder",
    "LeftArm",
    "LeftForeArm",
    "LeftHand",
    "LeftHandThumbEnd",
    "LeftHandMiddleEnd",
    "RightShoulder",
    "RightArm",
    "RightForeArm",
    "RightHand",
    "RightHandThumbEnd",
    "RightHandMiddleEnd",
    "LeftLeg",
    "LeftShin",
    "LeftFoot",
    "LeftToeBase",
    "RightLeg",
    "RightShin",
    "RightFoot",
    "RightToeBase",
]

# SOMA → VRM 1.0 humanoid bone names used by Celia.vrm.
SOMA_TO_VRM = {
    "Hips": "hips",
    "Spine1": "spine",
    "Spine2": "chest",  # VRoid has no mid-spine; Chest also drives upperChest
    "Chest": "upperChest",
    "Neck1": "neck",
    "Head": "head",
    "LeftShoulder": "leftShoulder",
    "LeftArm": "leftUpperArm",
    "LeftForeArm": "leftLowerArm",
    "LeftHand": "leftHand",
    "RightShoulder": "rightShoulder",
    "RightArm": "rightUpperArm",
    "RightForeArm": "rightLowerArm",
    "RightHand": "rightHand",
    "LeftLeg": "leftUpperLeg",
    "LeftShin": "leftLowerLeg",
    "LeftFoot": "leftFoot",
    "LeftToeBase": "leftToes",
    "RightLeg": "rightUpperLeg",
    "RightShin": "rightLowerLeg",
    "RightFoot": "rightFoot",
    "RightToeBase": "rightToes",
}


def qmul(a, b):
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (
        aw * bx + ax * bw + ay * bz - az * by,
        aw * by - ax * bz + ay * bw + az * bx,
        aw * bz + ax * by - ay * bx + az * bw,
        aw * bw - ax * bx - ay * by - az * bz,
    )


def qinv(q):
    x, y, z, w = q
    n = x * x + y * y + z * z + w * w
    if n <= 0:
        return (0.0, 0.0, 0.0, 1.0)
    return (-x / n, -y / n, -z / n, w / n)


def qnorm(q):
    x, y, z, w = q
    n = math.sqrt(x * x + y * y + z * z + w * w) or 1.0
    return (x / n, y / n, z / n, w / n)


def read_glb(path: Path) -> tuple[dict, bytes]:
    data = path.read_bytes()
    magic, version, length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF" or version != 2:
        raise ValueError(f"{path}: not a glTF2 GLB")
    offset = 12
    gltf = None
    bin_chunk = b""
    while offset + 8 <= min(length, len(data)):
        chunk_len, chunk_type = struct.unpack_from("<I4s", data, offset)
        offset += 8
        chunk = data[offset : offset + chunk_len]
        offset += chunk_len
        if chunk_type == b"JSON":
            gltf = json.loads(chunk.decode("utf-8"))
        elif chunk_type == b"BIN\x00":
            bin_chunk = chunk
    if gltf is None:
        raise ValueError(f"{path}: missing JSON")
    return gltf, bin_chunk


def write_glb(path: Path, gltf: dict, bin_chunk: bytes) -> None:
    json_bytes = json.dumps(gltf, separators=(",", ":"), ensure_ascii=False).encode("utf-8")
    json_bytes += b" " * ((4 - (len(json_bytes) % 4)) % 4)
    bin_bytes = bin_chunk + (b"\x00" * ((4 - (len(bin_chunk) % 4)) % 4))
    total = 12 + 8 + len(json_bytes) + 8 + len(bin_bytes)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("wb") as out:
        out.write(struct.pack("<4sII", b"glTF", 2, total))
        out.write(struct.pack("<I4s", len(json_bytes), b"JSON"))
        out.write(json_bytes)
        out.write(struct.pack("<I4s", len(bin_bytes), b"BIN\x00"))
        out.write(bin_bytes)


def node_rotation(node: dict):
    r = node.get("rotation")
    if isinstance(r, (list, tuple)) and len(r) >= 4:
        return (float(r[0]), float(r[1]), float(r[2]), float(r[3]))
    return (0.0, 0.0, 0.0, 1.0)


def humanoid_from_vrm(vrm_path: Path) -> dict[str, dict]:
    gltf, _ = read_glb(vrm_path)
    nodes = gltf["nodes"]
    bones = gltf["extensions"]["VRMC_vrm"]["humanoid"]["humanBones"]
    out = {}
    for key, value in bones.items():
        idx = value["node"]
        out[key] = {"node": idx, "name": nodes[idx].get("name")}
    return out


def load_soma_motion(motion_dir: Path) -> tuple[int, list[list[tuple[float, float, float, float]]]]:
    """Returns (frame_count, frames[joint][frame] as xyzw quat)."""
    path = motion_dir / "local_rotations_xyzw.f32"
    raw = path.read_bytes()
    n_floats = len(raw) // 4
    if n_floats % (30 * 4) != 0:
        raise ValueError(f"{path}: expected multiple of 30*4 floats, got {n_floats}")
    frames = n_floats // (30 * 4)
    vals = struct.unpack("<" + "f" * n_floats, raw)
    # Layout: frame-major, each frame 30 quats xyzw.
    per_joint: list[list[tuple[float, float, float, float]]] = [[] for _ in range(30)]
    for f in range(frames):
        base = f * 30 * 4
        for j in range(30):
            o = base + j * 4
            q = qnorm((vals[o], vals[o + 1], vals[o + 2], vals[o + 3]))
            per_joint[j].append(q)
    return frames, per_joint


def retarget_tracks(
    per_joint: list[list[tuple[float, float, float, float]]],
    humanoid: dict,
    tgt_nodes: list[dict],
) -> list[tuple[int, str, list[tuple[float, float, float, float]]]]:
    """
    SOMA locals are absolute parent-local rotations (rest ≈ identity).
    Map onto Celia with: target = celia_bind * soma_local
    so identity SOMA keeps Celia's bind (T-pose), and standing SOMA poses
    offset from that bind.
    """
    tracks: list[tuple[int, str, list[tuple[float, float, float, float]]]] = []
    # Chest also nudges VRM `chest` when only Spine2 mapped — already in map.
    for soma_i, soma_name in enumerate(SOMA30):
        vrm_key = SOMA_TO_VRM.get(soma_name)
        if not vrm_key or vrm_key not in humanoid:
            continue
        node_index = humanoid[vrm_key]["node"]
        bind = node_rotation(tgt_nodes[node_index])
        out_quats = []
        for soma_q in per_joint[soma_i]:
            out_quats.append(qnorm(qmul(bind, soma_q)))
        # Loop: last key == first for clean cycle.
        if out_quats:
            out_quats[-1] = out_quats[0]
        tracks.append((node_index, vrm_key, out_quats))

    # Duplicate Chest SOMA onto VRM chest if Spine2 already took chest and
    # upperChest used Chest — Spine2→chest, Chest→upperChest covers both.
    return tracks


def append_animation_to_glb(
    tgt: dict,
    tgt_bin: bytes,
    tracks: list[tuple[int, str, list[tuple[float, float, float, float]]]],
    times: list[float],
    name: str = "Idle",
    replace: bool = True,
) -> bytes:
    accessors = list(tgt.get("accessors") or [])
    views = list(tgt.get("bufferViews") or [])
    extra = bytearray()
    base = len(tgt_bin)

    def append_floats(vals: list[float]) -> tuple[int, int]:
        while (base + len(extra)) % 4:
            extra.append(0)
        off = base + len(extra)
        payload = b"".join(struct.pack("<f", float(v)) for v in vals)
        extra.extend(payload)
        return off, len(payload)

    t_off, t_len = append_floats(times)
    t_view = len(views)
    views.append({"buffer": 0, "byteOffset": t_off, "byteLength": t_len})
    t_acc = len(accessors)
    accessors.append(
        {
            "bufferView": t_view,
            "componentType": 5126,
            "count": len(times),
            "type": "SCALAR",
            "max": [times[-1]],
            "min": [0.0],
        }
    )

    samplers = []
    channels = []
    for node_index, _key, quats in tracks:
        flat: list[float] = []
        for q in quats:
            flat.extend(q)
        q_off, q_len = append_floats(flat)
        q_view = len(views)
        views.append({"buffer": 0, "byteOffset": q_off, "byteLength": q_len})
        q_acc = len(accessors)
        accessors.append(
            {
                "bufferView": q_view,
                "componentType": 5126,
                "count": len(quats),
                "type": "VEC4",
            }
        )
        s_i = len(samplers)
        samplers.append({"input": t_acc, "interpolation": "LINEAR", "output": q_acc})
        channels.append(
            {"sampler": s_i, "target": {"node": node_index, "path": "rotation"}}
        )

    new_bin = tgt_bin + bytes(extra)
    buffers = list(tgt.get("buffers") or [{"byteLength": len(tgt_bin)}])
    buffers[0] = dict(buffers[0])
    buffers[0]["byteLength"] = len(new_bin)
    tgt["accessors"] = accessors
    tgt["bufferViews"] = views
    tgt["buffers"] = buffers
    anims = [] if replace else list(tgt.get("animations") or [])
    anims.append({"name": name, "samplers": samplers, "channels": channels})
    tgt["animations"] = anims
    return new_bin


def write_vrma(
    path: Path,
    tracks: list[tuple[int, str, list[tuple[float, float, float, float]]]],
    times: list[float],
    humanoid: dict,
) -> None:
    """
    Minimal VRMC_vrm_animation 1.0 file: one node per humanoid bone used,
    Idle rotation channels, humanoid bone map in extensions.
    """
    nodes = []
    bone_map = {}
    node_for_vrm: dict[str, int] = {}
    for _src_node, vrm_key, _quats in tracks:
        if vrm_key in node_for_vrm:
            continue
        idx = len(nodes)
        name = (humanoid.get(vrm_key) or {}).get("name") or vrm_key
        nodes.append({"name": name, "rotation": [0, 0, 0, 1]})
        node_for_vrm[vrm_key] = idx
        bone_map[vrm_key] = {"node": idx}

    # Build animation BIN
    bin_data = bytearray()

    def add_f32(vals: list[float]) -> tuple[int, int]:
        while len(bin_data) % 4:
            bin_data.append(0)
        off = len(bin_data)
        bin_data.extend(b"".join(struct.pack("<f", float(v)) for v in vals))
        return off, len(vals) * 4

    accessors = []
    views = []
    t_off, t_len = add_f32(times)
    views.append({"buffer": 0, "byteOffset": t_off, "byteLength": t_len})
    t_acc = 0
    accessors.append(
        {
            "bufferView": 0,
            "componentType": 5126,
            "count": len(times),
            "type": "SCALAR",
            "max": [times[-1]],
            "min": [0.0],
        }
    )

    samplers = []
    channels = []
    for _src_node, vrm_key, quats in tracks:
        node_index = node_for_vrm[vrm_key]
        flat: list[float] = []
        for q in quats:
            flat.extend(q)
        q_off, q_len = add_f32(flat)
        q_view = len(views)
        views.append({"buffer": 0, "byteOffset": q_off, "byteLength": q_len})
        q_acc = len(accessors)
        accessors.append(
            {
                "bufferView": q_view,
                "componentType": 5126,
                "count": len(quats),
                "type": "VEC4",
            }
        )
        s_i = len(samplers)
        samplers.append({"input": t_acc, "interpolation": "LINEAR", "output": q_acc})
        channels.append(
            {"sampler": s_i, "target": {"node": node_index, "path": "rotation"}}
        )

    gltf = {
        "asset": {"version": "2.0", "generator": "celia soma_to_vrm_idle"},
        "extensionsUsed": ["VRMC_vrm_animation"],
        "extensions": {
            "VRMC_vrm_animation": {
                "specVersion": "1.0",
                "humanoid": {"humanBones": bone_map},
            }
        },
        "nodes": nodes,
        "scenes": [{"nodes": list(range(len(nodes)))}],
        "scene": 0,
        "buffers": [{"byteLength": len(bin_data)}],
        "bufferViews": views,
        "accessors": accessors,
        "animations": [{"name": "Idle", "samplers": samplers, "channels": channels}],
    }
    # Write as GLB for Filament-friendly tooling (also valid VRMA container).
    write_glb(path, gltf, bytes(bin_data))


def bake(motion_dir: Path, target_glb: Path, vrm_path: Path, vrma_path: Path) -> None:
    frames, per_joint = load_soma_motion(motion_dir)
    tgt, tgt_bin = read_glb(target_glb)
    humanoid = humanoid_from_vrm(vrm_path)
    tracks = retarget_tracks(per_joint, humanoid, tgt["nodes"])
    if not tracks:
        raise SystemExit("No SOMA→VRM bones mapped")

    # Subsample to ≤48 keys for a compact loop while keeping motion.
    if frames > 48:
        indices = [int(round(i * (frames - 1) / 47)) for i in range(48)]
        tracks = [
            (n, k, [quats[i] for i in indices])
            for (n, k, quats) in tracks
        ]
        # Re-close loop after subsample.
        tracks = [(n, k, qs[:-1] + [qs[0]]) for (n, k, qs) in tracks]
        key_count = 48
    else:
        key_count = frames

    duration = (key_count - 1) / FPS
    times = [duration * (i / (key_count - 1)) for i in range(key_count)]

    new_bin = append_animation_to_glb(tgt, tgt_bin, tracks, times)
    write_glb(target_glb, tgt, new_bin)
    write_vrma(vrma_path, tracks, times, humanoid)
    print(
        f"SOMA idle → {target_glb.name}: {len(tracks)} bones, "
        f"{key_count} keys, {duration:.2f}s"
    )
    print(f"VRMA → {vrma_path}")


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--motion", default=str(DEFAULT_MOTION))
    parser.add_argument("--target", default=str(DEFAULT_TARGET))
    parser.add_argument("--vrm", default=str(DEFAULT_VRM))
    parser.add_argument("--vrma", default=str(DEFAULT_VRMA))
    args = parser.parse_args(argv[1:])

    motion = Path(args.motion)
    target = Path(args.target)
    vrm = Path(args.vrm)
    vrma = Path(args.vrma)
    if not (motion / "local_rotations_xyzw.f32").is_file():
        print(f"Missing Kimodo motion: {motion / 'local_rotations_xyzw.f32'}", file=sys.stderr)
        print("Generate with kimodo.cpp generate-clip.ps1 / kmd-generate.exe first.", file=sys.stderr)
        return 1
    if not target.is_file():
        print(f"Missing Celia GLB: {target}", file=sys.stderr)
        return 1
    if not vrm.is_file():
        print(f"Missing Celia.vrm: {vrm}", file=sys.stderr)
        return 1

    bake(motion, target, vrm, vrma)
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
