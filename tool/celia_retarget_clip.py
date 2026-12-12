"""Retarget a real humanoid animation clip onto Celia (VRM skeleton).

Source: Quaternius Universal Animation Library clips (CC0), downloaded with
`npx drawcall market install <asset>` into tool/_anim_src/. Their bones are
already named with VRM humanoid names.

Retarget method (no hand-posed bones, no per-bone guessing):
  * Torso chain (hips, spine, chest, upperChest, neck, head): the source's
    world-space rotation change relative to its own bind pose is applied on
    top of Celia's bind pose.
  * Limbs (shoulders, arms, hands, legs, feet): each bone is aimed along the
    world direction the source bone points at that frame, measured from the
    source skeleton. This is independent of the two rigs' rest poses.
  * The source is yaw-aligned to Celia's facing direction.

Output: an "Idle" animation in Celia_filament.glb (+ celia_idle.vrma).

Usage:
    python tool/celia_retarget_clip.py [--clip tool/_anim_src/X.glb]
"""

from __future__ import annotations

import argparse
import math
import struct
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from celia_calm_idle import (  # noqa: E402
    Skeleton,
    axis_angle,
    mat_to_quat,
    quat_to_mat,
    rot_between,
)
from soma_to_vrm_idle import (  # noqa: E402
    DEFAULT_TARGET,
    DEFAULT_VRM,
    DEFAULT_VRMA,
    append_animation_to_glb,
    humanoid_from_vrm,
    node_rotation,
    qinv,
    qmul,
    qnorm,
    read_glb,
    write_glb,
    write_vrma,
)

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CLIP = ROOT / "tool" / "_anim_src" / "quaternius-ual1-idle-loop.glb"

TORSO = ["spine", "chest", "upperChest", "neck", "head"]
# The Quaternius idles all use a wide, one-foot-back combat stance. Hips and
# legs are therefore left on Celia's own rest pose (straight, feet together);
# only the upper body is driven by the clip.
LOWER_BODY = {
    "hips", "leftUpperLeg", "rightUpperLeg", "leftLowerLeg", "rightLowerLeg",
    "leftFoot", "rightFoot", "leftToes", "rightToes",
}
# bone -> child whose direction it points at
AIM = {
    "leftShoulder": "leftUpperArm",
    "rightShoulder": "rightUpperArm",
    "leftUpperArm": "leftLowerArm",
    "rightUpperArm": "rightLowerArm",
    "leftLowerArm": "leftHand",
    "rightLowerArm": "rightHand",
    "leftHand": "leftMiddleProximal",
    "rightHand": "rightMiddleProximal",
}

for _side in ("left", "right"):
    for _f in ("Index", "Middle", "Ring", "Little"):
        AIM[f"{_side}{_f}Proximal"] = f"{_side}{_f}Intermediate"
        AIM[f"{_side}{_f}Intermediate"] = f"{_side}{_f}Distal"
    AIM[f"{_side}ThumbMetacarpal"] = f"{_side}ThumbProximal"
    AIM[f"{_side}ThumbProximal"] = f"{_side}ThumbDistal"


def read_accessor(gltf: dict, bin_chunk: bytes, index: int) -> np.ndarray:
    acc = gltf["accessors"][index]
    view = gltf["bufferViews"][acc["bufferView"]]
    comps = {"SCALAR": 1, "VEC3": 3, "VEC4": 4}[acc["type"]]
    if acc["componentType"] != 5126:
        raise ValueError("only float accessors supported")
    off = view.get("byteOffset", 0) + acc.get("byteOffset", 0)
    n = acc["count"] * comps
    data = np.frombuffer(bin_chunk, dtype="<f4", count=n, offset=off)
    return data.reshape(acc["count"], comps).astype(float)


def facing(sk: Skeleton, name_to_node: dict[str, int]) -> np.ndarray:
    fwd = np.zeros(3)
    for side in ("left", "right"):
        t, f = name_to_node.get(f"{side}Toes"), name_to_node.get(f"{side}Foot")
        if t is not None and f is not None:
            fwd += sk.world_pos[t] - sk.world_pos[f]
    fwd[1] = 0.0
    return fwd / (np.linalg.norm(fwd) or 1.0)


def slerp_sample(times: np.ndarray, quats: np.ndarray, t: float) -> np.ndarray:
    if t <= times[0]:
        return quats[0]
    if t >= times[-1]:
        return quats[-1]
    i = int(np.searchsorted(times, t) - 1)
    a, b = quats[i], quats[i + 1]
    u = (t - times[i]) / (times[i + 1] - times[i])
    if np.dot(a, b) < 0:
        b = -b
    q = a * (1 - u) + b * u
    return q / np.linalg.norm(q)


# VRoid Project "Model pose" (VRMA_06). Commercial use is allowed with the
# credit "Animation credits to pixiv Inc.'s VRoid Project". The raw file stays
# in tool/_anim_src and is not shipped; only the retargeted pose is baked.
DEFAULT_SOURCE_VRMA = ROOT / "tool" / "_anim_src" / "vroid" / "VRMA_06.vrma"
# The model pose itself, before she drops back to a neutral stand.
# One frame, held still, so there is no loop pop.
VRMA_WINDOW = (0.4, 0.4)


# Parent bone is aimed along the direction this child takes in the source pose.
VRMA_AIM = {
    "hips": "spine",
    "spine": "chest",
    "chest": "upperChest",
    "upperChest": "neck",
    "neck": "head",
    "leftShoulder": "leftUpperArm",
    "rightShoulder": "rightUpperArm",
    "leftUpperArm": "leftLowerArm",
    "rightUpperArm": "rightLowerArm",
    "leftLowerArm": "leftHand",
    "rightLowerArm": "rightHand",
    "leftHand": "leftMiddleProximal",
    "rightHand": "rightMiddleProximal",
    "leftUpperLeg": "leftLowerLeg",
    "rightUpperLeg": "rightLowerLeg",
    "leftLowerLeg": "leftFoot",
    "rightLowerLeg": "rightFoot",
    "leftFoot": "leftToes",
    "rightFoot": "rightToes",
}
for _side in ("left", "right"):
    for _finger in ("Index", "Middle", "Ring", "Little"):
        VRMA_AIM[f"{_side}{_finger}Proximal"] = f"{_side}{_finger}Intermediate"
        VRMA_AIM[f"{_side}{_finger}Intermediate"] = f"{_side}{_finger}Distal"
        VRMA_AIM[f"{_side}{_finger}Distal"] = f"{_side}{_finger}End"
    VRMA_AIM[f"{_side}ThumbMetacarpal"] = f"{_side}ThumbProximal"
    VRMA_AIM[f"{_side}ThumbProximal"] = f"{_side}ThumbDistal"
    VRMA_AIM[f"{_side}ThumbDistal"] = f"{_side}ThumbEnd"


def bake_from_vrma(
    vrma_path: Path,
    target: Path,
    vrm_path: Path,
    out_vrma: Path,
    start: float,
    end: float,
    fps: float,
    anim_name: str = "Idle",
    append: bool = False,
) -> None:
    """Copy a .vrma pose onto Celia by bone direction.

    Each Celia bone is aimed along the world direction that same bone points
    in the VRMA at that frame. Bone axes never have to match, and no angle is
    typed in by hand.
    """
    src, src_bin = read_glb(vrma_path)
    ssk = Skeleton(src)
    bones = src["extensions"]["VRMC_vrm_animation"]["humanoid"]["humanBones"]
    s_name = {key: spec["node"] for key, spec in bones.items()}
    by_node_name = {n.get("name"): i for i, n in enumerate(src["nodes"])}
    # fbx2vrma maps the body only. Mixamo still has the finger chain.
    for side, mix_side in (("left", "Left"), ("right", "Right")):
        chains = {
            "Thumb": ("Metacarpal", "Proximal", "Distal", "End"),
            "Index": ("Proximal", "Intermediate", "Distal", "End"),
            "Middle": ("Proximal", "Intermediate", "Distal", "End"),
            "Ring": ("Proximal", "Intermediate", "Distal", "End"),
            "Little": ("Proximal", "Intermediate", "Distal", "End"),
        }
        mix_finger = {"Little": "Pinky"}
        for finger, parts in chains.items():
            mix_name = mix_finger.get(finger, finger)
            for n, part in enumerate(parts, start=1):
                node_name = f"mixamorig:{mix_side}Hand{mix_name}{n}"
                if node_name in by_node_name:
                    s_name[f"{side}{finger}{part}"] = by_node_name[node_name]
    anim = src["animations"][0]
    rot_tracks: dict[int, tuple[np.ndarray, np.ndarray]] = {}
    for ch in anim["channels"]:
        if ch["target"]["path"] != "rotation":
            continue
        smp = anim["samplers"][ch["sampler"]]
        rot_tracks[ch["target"]["node"]] = (
            read_accessor(src, src_bin, smp["input"])[:, 0],
            read_accessor(src, src_bin, smp["output"]),
        )

    humanoid = humanoid_from_vrm(vrm_path)
    tgt, tgt_bin = read_glb(target)
    if not append:
        tgt.pop("animations", None)
    tsk = Skeleton(tgt)
    t_node = {k: v["node"] for k, v in humanoid.items()}
    node_to_key = {v: k for k, v in t_node.items()}

    sf, tf = facing(ssk, s_name), facing(tsk, t_node)
    yaw = math.atan2(sf[0] * tf[2] - sf[2] * tf[0], float(np.dot(sf, tf)))
    r_align = axis_angle(np.array([0.0, 1.0, 0.0]), yaw)

    hold = abs(end - start) < 1e-4
    duration = 2.0 if hold else end - start
    n_keys = 2 if hold else max(2, int(round(duration * fps)) + 1)
    times = [duration * i / (n_keys - 1) for i in range(n_keys)]
    per_node: dict[int, list] = {}

    for k, local_t in enumerate(times):
        t_src = start if hold or k == n_keys - 1 else start + local_t
        sw: dict[int, np.ndarray] = {}
        for i in ssk.order:
            p = ssk.parent[i]
            if i in rot_tracks:
                local = quat_to_mat(slerp_sample(*rot_tracks[i], t_src))
            else:
                local = ssk.local_rot[i]
            sw[i] = (sw[p] if p >= 0 else np.eye(3)) @ local

        def src_dir(bone: str, child: str):
            b, c = s_name.get(bone), s_name.get(child)
            if b is None or c is None:
                return None
            off = np.array(src["nodes"][c].get("translation", [0, 0, 0]), dtype=float)
            if np.linalg.norm(off) < 1e-9:
                return None
            return r_align @ (sw[b] @ (off / np.linalg.norm(off)))

        new_world: dict[int, np.ndarray] = {}
        for i in tsk.order:
            p = tsk.parent[i]
            parent_world = new_world[p] if p >= 0 else np.eye(3)
            inherited = parent_world @ tsk.local_rot[i]
            world = inherited
            key = node_to_key.get(i)
            animated = False
            if key in VRMA_AIM and key in t_node:
                target_dir = src_dir(key, VRMA_AIM[key])
                child_node = t_node.get(VRMA_AIM[key])
                if target_dir is not None and child_node is not None:
                    d_local = tsk.world_rot[i].T @ (
                        tsk.world_pos[child_node] - tsk.world_pos[i]
                    )
                    d_local /= np.linalg.norm(d_local)
                elif target_dir is not None and tsk.parent[i] >= 0:
                    # Fingertips have no child node. Continue along the same
                    # axis that places this bone on its parent. Left fingers
                    # run along local +X; the right hand is mirrored, so those
                    # run along local -X. A fixed +X flips every right tip.
                    parent_i = tsk.parent[i]
                    along = tsk.world_pos[i] - tsk.world_pos[parent_i]
                    span = float(np.linalg.norm(along))
                    if span > 1e-8:
                        d_local = tsk.world_rot[i].T @ (along / span)
                    else:
                        d_local = None
                else:
                    d_local = None
                if d_local is not None:
                    world = rot_between(inherited @ d_local, target_dir) @ inherited
                    animated = True
            new_world[i] = world
            if animated:
                q = mat_to_quat(parent_world.T @ world)
                seq = per_node.setdefault(i, [])
                if seq and sum(a * b for a, b in zip(seq[-1], q)) < 0:
                    q = tuple(-c for c in q)
                seq.append(q)

    tracks = [(n, node_to_key[n], qs) for n, qs in sorted(per_node.items())]
    new_bin = append_animation_to_glb(
        tgt, tgt_bin, tracks, times, name=anim_name, replace=not append
    )
    write_glb(target, tgt, new_bin)
    write_vrma(out_vrma, tracks, times, humanoid)
    print(
        f"Retargeted {vrma_path.name} [{start:.2f}-{end:.2f}s] -> {target.name} "
        f"as {anim_name}: {len(tracks)} bones, {n_keys} keys, {duration:.2f}s"
    )


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--clip", default=str(DEFAULT_CLIP))
    ap.add_argument("--source-vrma", default="")
    ap.add_argument("--window-start", type=float, default=VRMA_WINDOW[0])
    ap.add_argument("--window-end", type=float, default=VRMA_WINDOW[1])
    ap.add_argument("--target", default=str(DEFAULT_TARGET))
    ap.add_argument("--vrm", default=str(DEFAULT_VRM))
    ap.add_argument("--vrma", default=str(DEFAULT_VRMA))
    ap.add_argument("--fps", type=float, default=30.0)
    ap.add_argument("--name", default="Idle")
    ap.add_argument("--append", action="store_true")
    args = ap.parse_args(argv[1:])

    if args.source_vrma:
        vrma_src = Path(args.source_vrma)
        if not vrma_src.is_file():
            print(f"Missing VRMA: {vrma_src}", file=sys.stderr)
            return 1
        bake_from_vrma(
            vrma_src,
            Path(args.target),
            Path(args.vrm),
            Path(args.vrma),
            args.window_start,
            args.window_end,
            args.fps,
            anim_name=args.name,
            append=args.append,
        )
        return 0

    clip_path = Path(args.clip)
    if not clip_path.is_file():
        print(f"Missing clip: {clip_path}", file=sys.stderr)
        return 1

    # ---- source ----
    src, src_bin = read_glb(clip_path)
    ssk = Skeleton(src)
    s_name = {n.get("name"): i for i, n in enumerate(src["nodes"])}
    anim = src["animations"][0]
    rot_tracks: dict[int, tuple[np.ndarray, np.ndarray]] = {}
    for ch in anim["channels"]:
        if ch["target"]["path"] != "rotation":
            continue
        smp = anim["samplers"][ch["sampler"]]
        rot_tracks[ch["target"]["node"]] = (
            read_accessor(src, src_bin, smp["input"])[:, 0],
            read_accessor(src, src_bin, smp["output"]),
        )
    duration = max(float(t[0][-1]) for t in rot_tracks.values())

    # ---- target ----
    humanoid = humanoid_from_vrm(Path(args.vrm))
    tgt_path = Path(args.target)
    tgt, tgt_bin = read_glb(tgt_path)
    tgt.pop("animations", None)
    tsk = Skeleton(tgt)
    t_node = {k: v["node"] for k, v in humanoid.items()}
    node_to_key = {v: k for k, v in t_node.items()}

    # Yaw that maps the source facing onto Celia's facing.
    sf, tf = facing(ssk, s_name), facing(tsk, t_node)
    yaw = math.atan2(sf[0] * tf[2] - sf[2] * tf[0], float(np.dot(sf, tf)))
    r_align = axis_angle(np.array([0.0, 1.0, 0.0]), yaw)

    n_keys = max(2, int(round(duration * args.fps)) + 1)
    times = [duration * i / (n_keys - 1) for i in range(n_keys)]
    per_node: dict[int, list] = {}

    frames_sw: list[dict[int, np.ndarray]] = []
    for k, t in enumerate(times):
        t_eval = 0.0 if k == n_keys - 1 else t  # seamless loop
        # source FK (rotations only; directions come from child offsets)
        sw_k: dict[int, np.ndarray] = {}
        for i in ssk.order:
            p = ssk.parent[i]
            if i in rot_tracks:
                tm, qs = rot_tracks[i]
                local = quat_to_mat(slerp_sample(tm, qs, t_eval))
            else:
                local = ssk.local_rot[i]
            sw_k[i] = (sw_k[p] if p >= 0 else np.eye(3)) @ local
        frames_sw.append(sw_k)

    # The clip's torso carries the character's stance lean. Remove each torso
    # bone's mean orientation so she stands upright and only the motion remains.
    mean_delta: dict[str, np.ndarray] = {}
    for key in TORSO:
        if key not in s_name:
            continue
        si = s_name[key]
        acc = sum(
            r_align @ f[si] @ ssk.world_rot[si].T @ r_align.T for f in frames_sw
        )
        u, _, vt = np.linalg.svd(acc)
        m = u @ vt
        if np.linalg.det(m) < 0:
            u[:, -1] *= -1
            m = u @ vt
        mean_delta[key] = m

    for k, t in enumerate(times):
        sw = frames_sw[k]

        def src_dir(bone: str, child: str):
            b, c = s_name.get(bone), s_name.get(child)
            if b is None or c is None:
                return None
            off = np.array(src["nodes"][c].get("translation", [0, 0, 0]), dtype=float)
            if np.linalg.norm(off) < 1e-9:
                return None
            return r_align @ (sw[b] @ (off / np.linalg.norm(off)))

        new_world: dict[int, np.ndarray] = {}
        for i in tsk.order:
            p = tsk.parent[i]
            parent_world = new_world[p] if p >= 0 else np.eye(3)
            inherited = parent_world @ tsk.local_rot[i]
            world = inherited
            key = node_to_key.get(i)
            animated = False
            if key in LOWER_BODY:
                new_world[i] = inherited
                continue
            if key in TORSO and key in s_name:
                s = s_name[key]
                delta = r_align @ sw[s] @ ssk.world_rot[s].T @ r_align.T
                delta = mean_delta[key].T @ delta
                world = delta @ tsk.world_rot[i]
                animated = True
            elif key in AIM:
                target = src_dir(key, AIM[key])
                child_node = t_node.get(AIM[key])
                if target is not None and child_node is not None:
                    d_local = tsk.world_rot[i].T @ (tsk.world_pos[child_node] - tsk.world_pos[i])
                    d_local /= np.linalg.norm(d_local)
                    world = rot_between(inherited @ d_local, target) @ inherited
                    animated = True
            new_world[i] = world
            if animated:
                q = mat_to_quat(parent_world.T @ world)
                seq = per_node.setdefault(i, [])
                if seq and sum(a * b for a, b in zip(seq[-1], q)) < 0:
                    q = tuple(-c for c in q)
                seq.append(q)

    tracks = [(n, node_to_key[n], qs) for n, qs in sorted(per_node.items())]
    new_bin = append_animation_to_glb(tgt, tgt_bin, tracks, times)
    write_glb(tgt_path, tgt, new_bin)
    write_vrma(Path(args.vrma), tracks, times, humanoid)
    print(
        f"Retargeted {clip_path.name} -> {tgt_path.name}: {len(tracks)} bones, "
        f"{n_keys} keys, {duration:.2f}s, yaw align {math.degrees(yaw):.0f} deg"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
