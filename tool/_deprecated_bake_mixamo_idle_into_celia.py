"""Retarget a Mixamo/VRoid idle GLB onto Celia's humanoid skeleton.

Replaces the procedural Idle clip with a real Mixamo-authored standing idle
(default: Hinata hanabi-idle.glb), using bind-space delta retargeting:

  target_rot(t) = target_bind * inverse(source_bind) * source_rot(t)

Usage:
  python tool/bake_mixamo_idle_into_celia.py
  python tool/bake_mixamo_idle_into_celia.py --source path/to/idle.glb
"""

from __future__ import annotations

import argparse
import json
import math
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

DEFAULT_SOURCE = Path(r"D:\AI WAIFU\frontend\public\moves\hanabi-idle.glb")
DEFAULT_TARGET = (
    ROOT / "android" / "app" / "src" / "main" / "assets" / "avatars" / "Celia_filament.glb"
)
DEFAULT_VRM = ROOT / "assets" / "avatars" / "Celia.vrm"

# Source Mixamo/UniVRM-style names → VRM humanoid keys on Celia.
NAME_MAP = {
    "Hips": "hips",
    "Spine": "spine",
    "Chest": "chest",
    "UpperChest": "upperChest",
    "Neck": "neck",
    "Head": "head",
    "Left shoulder": "leftShoulder",
    "Left arm": "leftUpperArm",
    "Left elbow": "leftLowerArm",
    "Left wrist": "leftHand",
    "Right shoulder": "rightShoulder",
    "Right arm": "rightUpperArm",
    "Right elbow": "rightLowerArm",
    "Right wrist": "rightHand",
    "Left leg": "leftUpperLeg",
    "Left knee": "leftLowerLeg",
    "Left ankle": "leftFoot",
    "Left toe": "leftToes",
    "Right leg": "rightUpperLeg",
    "Right knee": "rightLowerLeg",
    "Right ankle": "rightFoot",
    "Right toe": "rightToes",
    # Fingers (optional — improves hand naturalness).
    "IndexFinger1_L": "leftIndexProximal",
    "IndexFinger2_L": "leftIndexIntermediate",
    "IndexFinger3_L": "leftIndexDistal",
    "MiddleFinger1_L": "leftMiddleProximal",
    "MiddleFinger2_L": "leftMiddleIntermediate",
    "MiddleFinger3_L": "leftMiddleDistal",
    "RingFinger1_L": "leftRingProximal",
    "RingFinger2_L": "leftRingIntermediate",
    "RingFinger3_L": "leftRingDistal",
    "LittleFinger1_L": "leftLittleProximal",
    "LittleFinger2_L": "leftLittleIntermediate",
    "LittleFinger3_L": "leftLittleDistal",
    "Thumb1_L": "leftThumbMetacarpal",
    "Thumb2_L": "leftThumbProximal",
    "IndexFinger1_R": "rightIndexProximal",
    "IndexFinger2_R": "rightIndexIntermediate",
    "IndexFinger3_R": "rightIndexDistal",
    "MiddleFinger1_R": "rightMiddleProximal",
    "MiddleFinger2_R": "rightMiddleIntermediate",
    "MiddleFinger3_R": "rightMiddleDistal",
    "RingFinger1_R": "rightRingProximal",
    "RingFinger2_R": "rightRingIntermediate",
    "RingFinger3_R": "rightRingDistal",
    "LittleFinger1_R": "rightLittleProximal",
    "LittleFinger2_R": "rightLittleIntermediate",
    "LittleFinger3_R": "rightLittleDistal",
    "Thumb1_R": "rightThumbMetacarpal",
    "Thumb2_R": "rightThumbProximal",
}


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


def node_rotation(node: dict):
    r = node.get("rotation")
    if isinstance(r, (list, tuple)) and len(r) >= 4:
        return (float(r[0]), float(r[1]), float(r[2]), float(r[3]))
    return (0.0, 0.0, 0.0, 1.0)


def accessor_floats(gltf: dict, bin_chunk: bytes, accessor_index: int) -> list[float]:
    accessors = gltf["accessors"]
    views = gltf["bufferViews"]
    acc = accessors[accessor_index]
    view = views[acc["bufferView"]]
    offset = (view.get("byteOffset") or 0) + (acc.get("byteOffset") or 0)
    count = acc["count"]
    typ = acc["type"]
    comps = {"SCALAR": 1, "VEC3": 3, "VEC4": 4}[typ]
    total = count * comps
    # Assume tightly packed float32.
    out = list(struct.unpack_from("<" + "f" * total, bin_chunk, offset))
    return out


def humanoid_from_vrm(vrm_path: Path) -> dict[str, dict]:
    gltf, _ = read_glb(vrm_path)
    nodes = gltf["nodes"]
    bones = gltf["extensions"]["VRMC_vrm"]["humanoid"]["humanBones"]
    out = {}
    for key, value in bones.items():
        idx = value["node"]
        out[key] = {"node": idx, "name": nodes[idx].get("name")}
    return out


def bake(source_path: Path, target_path: Path, vrm_path: Path) -> None:
    src, src_bin = read_glb(source_path)
    tgt, tgt_bin = read_glb(target_path)
    humanoid = humanoid_from_vrm(vrm_path)
    src_nodes = src["nodes"]
    tgt_nodes = tgt["nodes"]

    src_name_to_index = {
        (n.get("name") or ""): i for i, n in enumerate(src_nodes) if n.get("name")
    }

    anims = src.get("animations") or []
    if not anims:
        raise SystemExit(f"{source_path}: no animations")
    anim = anims[0]
    samplers = anim["samplers"]
    channels = anim["channels"]

    # Collect retargeted rotation tracks.
    tracks: list[tuple[int, list[float], list[tuple[float, float, float, float]]]] = []
    for ch in channels:
        target = ch.get("target") or {}
        if target.get("path") != "rotation":
            continue
        src_node = target.get("node")
        if not isinstance(src_node, int):
            continue
        src_name = src_nodes[src_node].get("name") or ""
        human_key = NAME_MAP.get(src_name)
        if not human_key or human_key not in humanoid:
            continue
        tgt_node = humanoid[human_key]["node"]
        sampler = samplers[ch["sampler"]]
        times = accessor_floats(src, src_bin, sampler["input"])
        # Downsample very long clips to ~3s @ ~20fps max 60 keys.
        quats_flat = accessor_floats(src, src_bin, sampler["output"])
        quats = [
            (quats_flat[i], quats_flat[i + 1], quats_flat[i + 2], quats_flat[i + 3])
            for i in range(0, len(quats_flat), 4)
        ]
        if len(times) != len(quats):
            continue

        src_bind = node_rotation(src_nodes[src_node])
        tgt_bind = node_rotation(tgt_nodes[tgt_node])
        inv_src_bind = qinv(src_bind)

        # Resample onto a compact loop (take first 3 seconds or whole clip).
        duration = times[-1] if times else 0.0
        use_duration = min(duration, 3.0) if duration > 0 else 0.0
        sample_count = 48 if use_duration > 0 else 2
        sample_times = [
            0.0
            if sample_count == 1
            else use_duration * (i / (sample_count - 1))
            for i in range(sample_count)
        ]
        # Ensure loop: last == first pose intent (Mixamo idle usually loops).
        out_quats = []
        for t in sample_times:
            # Find surrounding keys.
            if t <= times[0]:
                sq = quats[0]
            elif t >= times[-1]:
                sq = quats[-1]
            else:
                j = 0
                while j + 1 < len(times) and times[j + 1] < t:
                    j += 1
                t0, t1 = times[j], times[j + 1]
                u = 0.0 if t1 <= t0 else (t - t0) / (t1 - t0)
                a, b = quats[j], quats[j + 1]
                if a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3] < 0:
                    b = (-b[0], -b[1], -b[2], -b[3])
                # nlerp
                sq = qnorm(
                    (
                        a[0] + (b[0] - a[0]) * u,
                        a[1] + (b[1] - a[1]) * u,
                        a[2] + (b[2] - a[2]) * u,
                        a[3] + (b[3] - a[3]) * u,
                    )
                )
            delta = qmul(inv_src_bind, sq)
            tq = qnorm(qmul(tgt_bind, delta))
            out_quats.append(tq)

        # Force loop continuity on last key.
        if out_quats:
            out_quats[-1] = out_quats[0]
        tracks.append((tgt_node, sample_times, out_quats))

    if not tracks:
        raise SystemExit("No bones could be retargeted — check NAME_MAP")

    # Rebuild target animation block, appending to BIN.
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

    # Shared time accessor from first track (all same times).
    shared_times = tracks[0][1]
    t_off, t_len = append_floats(shared_times)
    t_view = len(views)
    views.append({"buffer": 0, "byteOffset": t_off, "byteLength": t_len})
    t_acc = len(accessors)
    accessors.append(
        {
            "bufferView": t_view,
            "componentType": 5126,
            "count": len(shared_times),
            "type": "SCALAR",
            "max": [shared_times[-1]],
            "min": [0.0],
        }
    )

    out_samplers = []
    out_channels = []
    for node_index, _times, quats in tracks:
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
        s_i = len(out_samplers)
        out_samplers.append({"input": t_acc, "interpolation": "LINEAR", "output": q_acc})
        out_channels.append(
            {"sampler": s_i, "target": {"node": node_index, "path": "rotation"}}
        )

    new_bin = tgt_bin + bytes(extra)
    buffers = list(tgt.get("buffers") or [{"byteLength": len(tgt_bin)}])
    buffers[0] = dict(buffers[0])
    buffers[0]["byteLength"] = len(new_bin)

    tgt["accessors"] = accessors
    tgt["bufferViews"] = views
    tgt["buffers"] = buffers
    tgt["animations"] = [
        {"name": "Idle", "samplers": out_samplers, "channels": out_channels}
    ]

    write_glb(target_path, tgt, new_bin)
    print(
        f"Baked Mixamo idle → {target_path} "
        f"({len(out_channels)} bones, {len(shared_times)} keys, "
        f"{shared_times[-1]:.2f}s)"
    )


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", default=str(DEFAULT_SOURCE))
    parser.add_argument("--target", default=str(DEFAULT_TARGET))
    parser.add_argument("--vrm", default=str(DEFAULT_VRM))
    args = parser.parse_args(argv[1:])
    source = Path(args.source)
    target = Path(args.target)
    vrm = Path(args.vrm)
    if not source.is_file():
        print(f"Missing source idle GLB: {source}", file=sys.stderr)
        return 1
    if not target.is_file():
        print(f"Missing target Celia GLB: {target}", file=sys.stderr)
        return 1
    if not vrm.is_file():
        print(f"Missing Celia.vrm: {vrm}", file=sys.stderr)
        return 1
    bake(source, target, vrm)
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
