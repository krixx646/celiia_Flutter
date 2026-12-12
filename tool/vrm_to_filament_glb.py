"""Convert Celia.vrm → Celia_filament.glb (+ spring sidecar).

Strips VRMC_* extensions while preserving meshes, skins, morphs, unlit
materials, and textures. Emits spring bone metadata for the native viewers.

Usage:
  python tool/vrm_to_filament_glb.py
  python tool/vrm_to_filament_glb.py path/to/Celia.vrm
  python tool/vrm_to_filament_glb.py --no-sync   # write only, skip sync/validate
"""

from __future__ import annotations

import argparse
import json
import math
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_VRM = ROOT / "assets" / "avatars" / "Celia.vrm"
OUT_GLB = ROOT / "android" / "app" / "src" / "main" / "assets" / "avatars" / "Celia_filament.glb"
OUT_SPRING_ANDROID = (
    ROOT / "android" / "app" / "src" / "main" / "assets" / "avatars" / "celia_spring_bones.json"
)
OUT_SPRING_IOS = ROOT / "ios" / "Runner" / "celia_spring_bones.json"

VRM_EXTENSIONS = {"VRMC_vrm", "VRMC_springBone", "VRMC_materials_mtoon"}


def read_glb(path: Path) -> tuple[dict, bytes]:
    data = path.read_bytes()
    if len(data) < 12:
        raise ValueError(f"{path}: too short")
    magic, version, length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError(f"{path}: not a GLB")
    if version != 2:
        raise ValueError(f"{path}: unsupported glTF version {version}")

    offset = 12
    gltf: dict | None = None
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
        raise ValueError(f"{path}: missing JSON chunk")
    return gltf, bin_chunk


def write_glb(path: Path, gltf: dict, bin_chunk: bytes) -> None:
    json_bytes = json.dumps(gltf, separators=(",", ":"), ensure_ascii=False).encode("utf-8")
    # JSON chunk length must be 4-byte aligned (pad with spaces).
    json_pad = (4 - (len(json_bytes) % 4)) % 4
    json_bytes += b" " * json_pad

    bin_pad = (4 - (len(bin_chunk) % 4)) % 4
    bin_bytes = bin_chunk + (b"\x00" * bin_pad)

    total = 12 + 8 + len(json_bytes) + 8 + len(bin_bytes)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("wb") as out:
        out.write(struct.pack("<4sII", b"glTF", 2, total))
        out.write(struct.pack("<I4s", len(json_bytes), b"JSON"))
        out.write(json_bytes)
        out.write(struct.pack("<I4s", len(bin_bytes), b"BIN\x00"))
        out.write(bin_bytes)


def strip_vrm_extensions(gltf: dict) -> dict:
    """Remove VRMC_* from top-level and per-material extensions."""
    used = [e for e in (gltf.get("extensionsUsed") or []) if e not in VRM_EXTENSIONS]
    required = [e for e in (gltf.get("extensionsRequired") or []) if e not in VRM_EXTENSIONS]
    if used:
        gltf["extensionsUsed"] = used
    else:
        gltf.pop("extensionsUsed", None)
    if required:
        gltf["extensionsRequired"] = required
    else:
        gltf.pop("extensionsRequired", None)

    extensions = dict(gltf.get("extensions") or {})
    for key in list(extensions):
        if key in VRM_EXTENSIONS or key.startswith("VRMC_"):
            extensions.pop(key, None)
    if extensions:
        gltf["extensions"] = extensions
    else:
        gltf.pop("extensions", None)

    for mat in gltf.get("materials") or []:
        mat_ext = dict(mat.get("extensions") or {})
        for key in list(mat_ext):
            if key in VRM_EXTENSIONS or key.startswith("VRMC_"):
                mat_ext.pop(key, None)
        # Keep KHR_materials_unlit — VRoid albedo is authored for unlit. Stripping
        # it made body/cloth go black under Filament without a full IBL setup.
        if mat_ext:
            mat["extensions"] = mat_ext
        else:
            mat.pop("extensions", None)
    return gltf


def _vec3(value, default=(0.0, 0.0, 0.0)) -> list[float]:
    if not isinstance(value, (list, tuple)) or len(value) < 3:
        return [float(default[0]), float(default[1]), float(default[2])]
    return [float(value[0]), float(value[1]), float(value[2])]


def build_spring_sidecar(source_gltf: dict) -> dict:
    """Extract spring bone + humanoid names from the unstripped VRM JSON."""
    nodes = source_gltf.get("nodes") or []
    extensions = source_gltf.get("extensions") or {}
    spring_ext = extensions.get("VRMC_springBone") or {}
    vrm_ext = extensions.get("VRMC_vrm") or {}

    def node_name(index: int | None) -> str | None:
        if index is None or not isinstance(index, int):
            return None
        if not (0 <= index < len(nodes)):
            return None
        return nodes[index].get("name")

    colliders_out = []
    for col in spring_ext.get("colliders") or []:
        node = col.get("node")
        shape = (col.get("shape") or {}).get("sphere") or {}
        colliders_out.append(
            {
                "node": node,
                "name": node_name(node),
                "offset": _vec3(shape.get("offset")),
                "radius": float(shape.get("radius") or 0.05),
            }
        )

    groups_out = []
    for group in spring_ext.get("colliderGroups") or []:
        groups_out.append(
            {
                "name": group.get("name"),
                "colliders": list(group.get("colliders") or []),
            }
        )

    springs_out = []
    for spring in spring_ext.get("springs") or []:
        joints_out = []
        for joint in spring.get("joints") or []:
            node = joint.get("node")
            entry = {
                "node": node,
                "name": node_name(node),
            }
            if "hitRadius" in joint:
                entry["hitRadius"] = float(joint["hitRadius"])
            if "stiffness" in joint:
                entry["stiffness"] = float(joint["stiffness"])
            if "gravityPower" in joint:
                entry["gravityPower"] = float(joint["gravityPower"])
            if "gravityDir" in joint:
                entry["gravityDir"] = _vec3(joint["gravityDir"], (0, -1, 0))
            if "dragForce" in joint:
                entry["dragForce"] = float(joint["dragForce"])
            joints_out.append(entry)
        springs_out.append(
            {
                "name": spring.get("name") or "spring",
                "center": spring.get("center"),
                "centerName": node_name(spring.get("center")),
                "colliderGroups": list(spring.get("colliderGroups") or []),
                "joints": joints_out,
            }
        )

    human_bones = (vrm_ext.get("humanoid") or {}).get("humanBones") or {}
    humanoid = {}
    for key, value in human_bones.items():
        if isinstance(value, dict) and "node" in value:
            humanoid[key] = {
                "node": value["node"],
                "name": node_name(value["node"]),
            }

    return {
        "version": 1,
        "specVersion": spring_ext.get("specVersion") or "1.0",
        "humanoid": humanoid,
        "colliders": colliders_out,
        "colliderGroups": groups_out,
        "springs": springs_out,
    }


def _qmul(a: tuple[float, float, float, float], b: tuple[float, float, float, float]):
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (
        aw * bx + ax * bw + ay * bz - az * by,
        aw * by - ax * bz + ay * bw + az * bx,
        aw * bz + ax * by - ay * bx + az * bw,
        aw * bw - ax * bx - ay * by - az * bz,
    )


def _qnorm(q: tuple[float, float, float, float]):
    x, y, z, w = q
    n = math.sqrt(x * x + y * y + z * z + w * w) or 1.0
    return (x / n, y / n, z / n, w / n)


def _euler_xyz_to_quat(x: float, y: float, z: float):
    """Intrinsic XYZ → quaternion (x,y,z,w)."""
    hx, hy, hz = x * 0.5, y * 0.5, z * 0.5
    cx, sx = math.cos(hx), math.sin(hx)
    cy, sy = math.cos(hy), math.sin(hy)
    cz, sz = math.cos(hz), math.sin(hz)
    # q = qx * qy * qz
    return _qnorm(
        (
            sx * cy * cz + cx * sy * sz,
            cx * sy * cz - sx * cy * sz,
            cx * cy * sz + sx * sy * cz,
            cx * cy * cz - sx * sy * sz,
        )
    )


def _node_rotation(node: dict) -> tuple[float, float, float, float]:
    r = node.get("rotation")
    if isinstance(r, (list, tuple)) and len(r) >= 4:
        return (float(r[0]), float(r[1]), float(r[2]), float(r[3]))
    return (0.0, 0.0, 0.0, 1.0)


# Standing idle deltas relative to VRoid T-pose bind (radians, local XYZ).
# Upper-arm bones point along ±X; −Z (left) / +Z (right) drops the arms.
_IDLE_BASE_EULER = {
    "hips": (0.02, 0.0, 0.0),
    "spine": (0.05, 0.0, 0.0),
    "chest": (-0.03, 0.0, 0.0),
    "upperChest": (-0.02, 0.0, 0.0),
    "neck": (0.04, 0.0, 0.0),
    "head": (-0.02, 0.0, 0.0),
    "leftShoulder": (0.0, 0.05, -0.10),
    "rightShoulder": (0.0, -0.05, 0.10),
    "leftUpperArm": (0.12, 0.06, -1.35),
    "rightUpperArm": (0.12, -0.06, 1.35),
    "leftLowerArm": (0.10, 0.40, 0.0),
    "rightLowerArm": (0.10, -0.40, 0.0),
    "leftHand": (-0.10, 0.0, 0.0),
    "rightHand": (-0.10, 0.0, 0.0),
}


def embed_idle_animation(gltf: dict, bin_chunk: bytes, humanoid: dict) -> bytes:
    """Append a looping 'Idle' glTF animation (standing pose + breathe)."""
    nodes = gltf.get("nodes") or []
    times = [0.0, 0.75, 1.5, 2.25, 3.0]
    duration = times[-1]

    channels: list[dict] = []
    samplers: list[dict] = []
    extra_bin = bytearray()

    accessors = list(gltf.get("accessors") or [])
    buffer_views = list(gltf.get("bufferViews") or [])
    buffer0 = (gltf.get("buffers") or [{"byteLength": len(bin_chunk)}])[0]
    base_offset = len(bin_chunk)

    def append_floats(values: list[float]) -> tuple[int, int]:
        nonlocal extra_bin
        # Align to 4 bytes.
        while (base_offset + len(extra_bin)) % 4:
            extra_bin.append(0)
        offset = base_offset + len(extra_bin)
        payload = b"".join(struct.pack("<f", float(v)) for v in values)
        extra_bin.extend(payload)
        return offset, len(payload)

    # Shared time accessor.
    t_off, t_len = append_floats(times)
    t_view = len(buffer_views)
    buffer_views.append({"buffer": 0, "byteOffset": t_off, "byteLength": t_len})
    t_acc = len(accessors)
    accessors.append(
        {
            "bufferView": t_view,
            "componentType": 5126,
            "count": len(times),
            "type": "SCALAR",
            "max": [duration],
            "min": [0.0],
        }
    )

    for bone_key, euler0 in _IDLE_BASE_EULER.items():
        info = humanoid.get(bone_key) or {}
        node_index = info.get("node")
        if not isinstance(node_index, int) or not (0 <= node_index < len(nodes)):
            continue
        bind = _node_rotation(nodes[node_index])
        base_delta = _euler_xyz_to_quat(*euler0)
        base_idle = _qnorm(_qmul(bind, base_delta))

        quats: list[float] = []
        for t in times:
            # Soft breathe / sway layered on the standing pose.
            wave = math.sin((t / duration) * math.pi * 2.0)
            wave2 = math.sin((t / duration) * math.pi * 2.0 + 0.8)
            dx, dy, dz = euler0
            if bone_key in ("spine", "chest", "upperChest"):
                dx = dx + wave * 0.025
                dy = dy + wave2 * 0.012
            elif bone_key in ("neck", "head"):
                dx = dx + wave * 0.015
                dy = dy + wave2 * 0.01
            elif bone_key == "hips":
                dy = dy + wave2 * 0.008
            elif bone_key.endswith("UpperArm"):
                dz = dz + wave * (0.02 if "left" in bone_key else -0.02)
            elif bone_key.endswith("LowerArm"):
                dy = dy + wave * (0.025 if "left" in bone_key else -0.025)
            delta = _euler_xyz_to_quat(dx, dy, dz)
            q = _qnorm(_qmul(bind, delta))
            # Keep hemisphere continuous vs base_idle.
            if (
                q[0] * base_idle[0]
                + q[1] * base_idle[1]
                + q[2] * base_idle[2]
                + q[3] * base_idle[3]
            ) < 0:
                q = (-q[0], -q[1], -q[2], -q[3])
            quats.extend(q)

        q_off, q_len = append_floats(quats)
        q_view = len(buffer_views)
        buffer_views.append({"buffer": 0, "byteOffset": q_off, "byteLength": q_len})
        q_acc = len(accessors)
        accessors.append(
            {
                "bufferView": q_view,
                "componentType": 5126,
                "count": len(times),
                "type": "VEC4",
            }
        )
        sampler_index = len(samplers)
        samplers.append(
            {"input": t_acc, "interpolation": "LINEAR", "output": q_acc}
        )
        channels.append(
            {
                "sampler": sampler_index,
                "target": {"node": node_index, "path": "rotation"},
            }
        )

    if not channels:
        return bin_chunk

    gltf["accessors"] = accessors
    gltf["bufferViews"] = buffer_views
    new_bin = bin_chunk + bytes(extra_bin)
    buffer0 = dict(buffer0)
    buffer0["byteLength"] = len(new_bin)
    gltf["buffers"] = [buffer0]
    gltf["animations"] = [
        {
            "name": "Idle",
            "samplers": samplers,
            "channels": channels,
        }
    ]
    return new_bin


def convert(vrm_path: Path, glb_path: Path, spring_paths: list[Path]) -> dict:
    source, bin_chunk = read_glb(vrm_path)
    spring = build_spring_sidecar(source)
    stripped = strip_vrm_extensions(json.loads(json.dumps(source)))  # deep copy
    # Idle comes from Kimodo SOMA → VRM bake (soma_to_vrm_idle.py), not Hinata.
    write_glb(glb_path, stripped, bin_chunk)
    spring_json = json.dumps(spring, indent=2, ensure_ascii=False) + "\n"
    for path in spring_paths:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(spring_json, encoding="utf-8")
    return spring


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "vrm",
        nargs="?",
        default=str(DEFAULT_VRM),
        help="Source VRM path (default: assets/avatars/Celia.vrm)",
    )
    parser.add_argument(
        "--no-sync",
        action="store_true",
        help="Write GLB + sidecar only; skip sync_celia_glb.ps1",
    )
    args = parser.parse_args(argv[1:])

    vrm_path = Path(args.vrm)
    if not vrm_path.is_file():
        print(f"Source VRM not found: {vrm_path}", file=sys.stderr)
        print("Export Celia from VRoid Studio to assets/avatars/Celia.vrm first.", file=sys.stderr)
        return 1

    print(f"Reading {vrm_path}")
    spring = convert(vrm_path, OUT_GLB, [OUT_SPRING_ANDROID, OUT_SPRING_IOS])
    print(f"Wrote {OUT_GLB}")
    print(f"Wrote {OUT_SPRING_ANDROID}")
    print(f"Wrote {OUT_SPRING_IOS}")
    print(
        f"Spring sidecar: {len(spring['springs'])} springs, "
        f"{len(spring['colliders'])} colliders, "
        f"{len(spring['humanoid'])} humanoid bones"
    )

    bake = ROOT / "tool" / "celia_retarget_clip.py"
    clips = [
        ("mixamo_idle1.glb", "16.625", "Idle", False),
        ("mixamo_talk.glb", "10.25", "TalkA", True),
        ("mixamo_talk1.glb", "5.166667", "TalkB", True),
    ]
    print("Retargeting Mixamo idle and talking clips onto Celia…")
    bake_rc = 0
    for filename, end, name, append in clips:
        source_vrma = ROOT / "tool" / "_anim_src" / filename
        if not source_vrma.is_file():
            print(f"Missing clip {source_vrma}", file=sys.stderr)
            bake_rc = 1
            break
        cmd = [
            sys.executable,
            str(bake),
            "--target",
            str(OUT_GLB),
            "--source-vrma",
            str(source_vrma),
            "--window-start",
            "0",
            "--window-end",
            end,
            "--fps",
            "24",
            "--name",
            name,
        ]
        if append:
            cmd.append("--append")
        bake_rc = subprocess.call(cmd, cwd=str(ROOT))
        if bake_rc != 0:
            break
    if bake_rc != 0:
        print(
            "SOMA idle bake failed — generate "
            "kimodo.cpp/out/celia_female_idle first. "
            "Falling back to procedural Idle embed.",
            file=sys.stderr,
        )
        stripped, bin_chunk = read_glb(OUT_GLB)
        new_bin = embed_idle_animation(stripped, bin_chunk, spring["humanoid"])
        write_glb(OUT_GLB, stripped, new_bin)

    if args.no_sync:
        # Still validate the Android copy we just wrote.
        rc = subprocess.call(
            [sys.executable, str(ROOT / "tool" / "validate_celia_glb.py"), str(OUT_GLB)],
            cwd=str(ROOT),
        )
        return rc

    sync = ROOT / "tool" / "sync_celia_glb.ps1"
    print("Syncing platform copies…")
    rc = subprocess.call(
        [
            "powershell",
            "-NoProfile",
            "-ExecutionPolicy",
            "Bypass",
            "-File",
            str(sync),
            "-Source",
            str(OUT_GLB),
        ],
        cwd=str(ROOT),
    )
    return rc


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
