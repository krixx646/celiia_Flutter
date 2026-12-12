"""Calm female standing idle for Celia, authored as a real glTF animation.

Why this exists: the Kimodo SOMA clip cannot be retargeted onto the VRoid
skeleton by a plain `bind * soma_local` multiply (different rest frames), and
Kimodo's text-to-motion is too dynamic for a quiet idle. This script instead
solves the pose in WORLD space using Celia's own bind geometry, so no axis or
sign has to be guessed:

  * arms hang down, slightly out and forward, with a soft elbow bend
    (bones are aimed along world directions measured from the bind skeleton)
  * slow breathing on spine / chest / upper chest
  * very small weight shift (spine roll + yaw) and head drift
  * 8 s seamless loop sampled at 15 fps, written as LINEAR rotation channels

The result is appended as an "Idle" animation to Celia_filament.glb and also
written as `assets/avatars/celia_idle.vrma`.

Usage:
    python tool/celia_calm_idle.py [--target GLB] [--vrm VRM] [--vrma OUT]
"""

from __future__ import annotations

import argparse
import math
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from soma_to_vrm_idle import (  # noqa: E402
    DEFAULT_TARGET,
    DEFAULT_VRM,
    DEFAULT_VRMA,
    append_animation_to_glb,
    humanoid_from_vrm,
    read_glb,
    write_glb,
    write_vrma,
)

DURATION = 8.0
KEYS = 121  # 15 fps, last key == first
BREATH_PERIOD = 4.0
SWAY_PERIOD = 8.0


# ---------- small linear-algebra helpers ----------

def quat_to_mat(q) -> np.ndarray:
    x, y, z, w = q
    return np.array(
        [
            [1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)],
            [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
            [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)],
        ]
    )


def mat_to_quat(m: np.ndarray):
    t = m[0, 0] + m[1, 1] + m[2, 2]
    if t > 0:
        s = math.sqrt(t + 1.0) * 2
        q = ((m[2, 1] - m[1, 2]) / s, (m[0, 2] - m[2, 0]) / s, (m[1, 0] - m[0, 1]) / s, 0.25 * s)
    elif m[0, 0] > m[1, 1] and m[0, 0] > m[2, 2]:
        s = math.sqrt(1.0 + m[0, 0] - m[1, 1] - m[2, 2]) * 2
        q = (0.25 * s, (m[0, 1] + m[1, 0]) / s, (m[0, 2] + m[2, 0]) / s, (m[2, 1] - m[1, 2]) / s)
    elif m[1, 1] > m[2, 2]:
        s = math.sqrt(1.0 + m[1, 1] - m[0, 0] - m[2, 2]) * 2
        q = ((m[0, 1] + m[1, 0]) / s, 0.25 * s, (m[1, 2] + m[2, 1]) / s, (m[0, 2] - m[2, 0]) / s)
    else:
        s = math.sqrt(1.0 + m[2, 2] - m[0, 0] - m[1, 1]) * 2
        q = ((m[0, 2] + m[2, 0]) / s, (m[1, 2] + m[2, 1]) / s, 0.25 * s, (m[1, 0] - m[0, 1]) / s)
    n = math.sqrt(sum(c * c for c in q)) or 1.0
    return tuple(c / n for c in q)


def axis_angle(axis: np.ndarray, angle: float) -> np.ndarray:
    a = axis / (np.linalg.norm(axis) or 1.0)
    k = np.array([[0, -a[2], a[1]], [a[2], 0, -a[0]], [-a[1], a[0], 0]])
    return np.eye(3) + math.sin(angle) * k + (1 - math.cos(angle)) * (k @ k)


def rot_between(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    a = a / np.linalg.norm(a)
    b = b / np.linalg.norm(b)
    c = float(np.dot(a, b))
    if c > 0.999999:
        return np.eye(3)
    axis = np.cross(a, b)
    n = np.linalg.norm(axis)
    if n < 1e-8:
        perp = np.cross(a, [1.0, 0.0, 0.0])
        if np.linalg.norm(perp) < 1e-6:
            perp = np.cross(a, [0.0, 1.0, 0.0])
        return axis_angle(perp, math.pi)
    return axis_angle(axis, math.atan2(n, c))


def normalize_rot(m: np.ndarray) -> np.ndarray:
    u, _, vt = np.linalg.svd(m)
    r = u @ vt
    if np.linalg.det(r) < 0:
        u[:, -1] *= -1
        r = u @ vt
    return r


# ---------- skeleton ----------

class Skeleton:
    def __init__(self, gltf: dict):
        self.nodes = gltf["nodes"]
        n = len(self.nodes)
        self.parent = [-1] * n
        for i, node in enumerate(self.nodes):
            for c in node.get("children", []):
                self.parent[c] = i
        self.local_rot = [quat_to_mat(self._rot(nd)) for nd in self.nodes]
        self.order = self._topo()
        self.world_pos = [np.zeros(3) for _ in range(n)]
        self.world_rot = [np.eye(3) for _ in range(n)]
        self._bind_world()

    @staticmethod
    def _rot(node):
        r = node.get("rotation")
        return tuple(r) if r else (0.0, 0.0, 0.0, 1.0)

    def _topo(self):
        out, seen = [], set()

        def visit(i):
            if i in seen:
                return
            p = self.parent[i]
            if p >= 0:
                visit(p)
            seen.add(i)
            out.append(i)

        for i in range(len(self.nodes)):
            visit(i)
        return out

    def _bind_world(self):
        mats = {}
        for i in self.order:
            nd = self.nodes[i]
            t = np.array(nd.get("translation", [0, 0, 0]), dtype=float)
            s = np.array(nd.get("scale", [1, 1, 1]), dtype=float)
            m = np.eye(4)
            m[:3, :3] = quat_to_mat(self._rot(nd)) @ np.diag(s)
            m[:3, 3] = t
            p = self.parent[i]
            mats[i] = mats[p] @ m if p >= 0 else m
            self.world_pos[i] = mats[i][:3, 3].copy()
            cols = mats[i][:3, :3]
            self.world_rot[i] = normalize_rot(cols / (np.linalg.norm(cols, axis=0) + 1e-12))


def build_frame(
    sk: Skeleton,
    humanoid: dict,
    t: float,
) -> dict[int, np.ndarray]:
    """Return new LOCAL rotation matrices for every animated node at time t."""
    h = lambda key: humanoid[key]["node"]  # noqa: E731

    # Basis measured from the bind pose (works for any export orientation).
    up = np.array([0.0, 1.0, 0.0])
    toes = [h(k) for k in ("leftToes", "rightToes") if k in humanoid]
    feet = [h(k) for k in ("leftFoot", "rightFoot") if k in humanoid]
    fwd = np.zeros(3)
    for ti, fi in zip(toes, feet):
        fwd += sk.world_pos[ti] - sk.world_pos[fi]
    fwd[1] = 0.0
    fwd /= np.linalg.norm(fwd) or 1.0
    left_out = sk.world_pos[h("leftUpperArm")] - sk.world_pos[h("rightUpperArm")]
    left_out[1] = 0.0
    left_out /= np.linalg.norm(left_out)
    lateral = left_out  # pitch axis (left-right)

    bph = 2 * math.pi * t / BREATH_PERIOD
    sph = 2 * math.pi * t / SWAY_PERIOD
    breath = math.sin(bph)

    # Which way does +angle about `fwd` lift the character's left side?
    s = float(np.dot(np.cross(fwd, left_out), up))
    sway = math.sin(sph)

    # World-axis deltas applied on top of the inherited rotation.
    # Weight on her right leg: left hip drops, shoulders counter-tilt,
    # head tips gently - the classic relaxed feminine contrapposto.
    deltas: dict[str, np.ndarray] = {
        "hips": axis_angle(fwd, -s * (0.075 + 0.006 * sway))
        @ axis_angle(up, -0.10),
        "spine": axis_angle(lateral, 0.010 * breath)
        @ axis_angle(fwd, s * (0.10 + 0.008 * sway))
        @ axis_angle(up, 0.06 + 0.012 * math.sin(sph + 0.6)),
        "chest": axis_angle(lateral, 0.016 * breath),
        "upperChest": axis_angle(lateral, 0.012 * breath),
        "neck": axis_angle(up, 0.03 * math.sin(sph + 1.2))
        @ axis_angle(lateral, 0.008 * math.sin(bph + 0.4)),
        "head": axis_angle(fwd, s * (0.09 + 0.01 * sway))
        @ axis_angle(up, 0.10 + 0.04 * math.sin(sph + 1.2))
        @ axis_angle(lateral, 0.03 + 0.010 * math.sin(bph + 0.4)),
    }

    def n(v):
        v = np.asarray(v, dtype=float)
        return v / np.linalg.norm(v)

    ro = -left_out  # character's right, outward
    aims = {
        # Right hand rests on the hip, elbow out.
        "rightUpperArm": ("rightLowerArm", n(ro * 0.80 - up * 0.58 - fwd * 0.05)),
        "rightLowerArm": ("rightHand", n(-ro * 0.30 - up * 0.88 + fwd * 0.20)),
        # Left arm relaxed, soft bend, hand drifting forward.
        "leftUpperArm": ("leftLowerArm", n(left_out * 0.26 - up * 0.96 + fwd * 0.03)),
        "leftLowerArm": (
            "leftHand",
            n(left_out * 0.12 - up * 0.90 + fwd * (0.28 + 0.02 * breath)),
        ),
        # Right leg carries the weight (straight), left leg relaxed with
        # a forward knee and toe resting out to the side.
        "rightUpperLeg": ("rightLowerLeg", n(-up * 0.99 - ro * 0.04)),
        "rightLowerLeg": ("rightFoot", n(-up)),
        "leftUpperLeg": ("leftLowerLeg", n(-up * 0.96 + left_out * 0.13 + fwd * 0.22)),
        "leftLowerLeg": ("leftFoot", n(-up * 0.97 + left_out * 0.08 - fwd * 0.20)),
    }

    node_to_key = {h(k): k for k in humanoid}
    new_world: dict[int, np.ndarray] = {}
    out: dict[int, np.ndarray] = {}

    for i in sk.order:
        p = sk.parent[i]
        inherited = (new_world[p] if p >= 0 else np.eye(3)) @ sk.local_rot[i]
        key = node_to_key.get(i)
        world = inherited
        if key in aims:
            child_key, target = aims[key]
            c = h(child_key)
            d_local = sk.world_rot[i].T @ (sk.world_pos[c] - sk.world_pos[i])
            cur = inherited @ d_local
            world = rot_between(cur, target) @ inherited
        elif key in deltas:
            world = deltas[key] @ inherited
        new_world[i] = world
        if key in aims or key in deltas:
            parent_world = new_world[p] if p >= 0 else np.eye(3)
            out[i] = parent_world.T @ world
    return out


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", default=str(DEFAULT_TARGET))
    parser.add_argument("--vrm", default=str(DEFAULT_VRM))
    parser.add_argument("--vrma", default=str(DEFAULT_VRMA))
    args = parser.parse_args(argv[1:])

    target = Path(args.target)
    if not target.is_file():
        print(f"Missing Celia GLB: {target}", file=sys.stderr)
        return 1
    humanoid = humanoid_from_vrm(Path(args.vrm))
    gltf, bin_chunk = read_glb(target)
    gltf.pop("animations", None)
    sk = Skeleton(gltf)

    times = [DURATION * i / (KEYS - 1) for i in range(KEYS)]
    per_node: dict[int, list] = {}
    for k, t in enumerate(times):
        t_eval = 0.0 if k == KEYS - 1 else t  # seamless loop
        for node, mat in build_frame(sk, humanoid, t_eval).items():
            q = mat_to_quat(mat)
            seq = per_node.setdefault(node, [])
            if seq:
                prev = seq[-1]
                if sum(a * b for a, b in zip(prev, q)) < 0:
                    q = tuple(-c for c in q)
            seq.append(q)

    node_to_key = {v["node"]: k for k, v in humanoid.items()}
    tracks = [(n, node_to_key[n], qs) for n, qs in sorted(per_node.items())]
    new_bin = append_animation_to_glb(gltf, bin_chunk, tracks, times)
    write_glb(target, gltf, new_bin)
    write_vrma(Path(args.vrma), tracks, times, humanoid)
    print(f"Calm idle -> {target.name}: {len(tracks)} bones, {KEYS} keys, {DURATION:.1f}s")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
