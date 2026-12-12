"""Remap the seeded Strength Builder routine onto real filmed clips."""
from __future__ import annotations

import json
import os
import urllib.request
from pathlib import Path


def load_env() -> dict[str, str]:
    keys: dict[str, str] = {}
    for cand in (Path(".env.local"), Path(".env")):
        if not cand.exists():
            continue
        for line in cand.read_text(encoding="utf-8").splitlines():
            if "=" in line and not line.strip().startswith("#"):
                k, v = line.split("=", 1)
                keys[k.strip()] = v.strip().strip('"').strip("'")
    return keys


def rest(url: str, key: str, path: str, method: str = "GET", body: dict | None = None):
    data = None if body is None else json.dumps(body).encode("utf-8")
    req = urllib.request.Request(
        f"{url}/rest/v1/{path}",
        data=data,
        method=method,
        headers={
            "apikey": key,
            "Authorization": f"Bearer {key}",
            "Content-Type": "application/json",
            "Prefer": "return=representation",
        },
    )
    with urllib.request.urlopen(req) as resp:
        raw = resp.read().decode("utf-8")
        return json.loads(raw) if raw else None


def main() -> None:
    env = load_env()
    url = env.get("NEXT_PUBLIC_SUPABASE_URL") or env.get("SUPABASE_URL")
    key = env.get("SUPABASE_SERVICE_ROLE_KEY") or env.get("SUPABASE_SERVICE_KEY")
    assert url and key, "missing supabase env"

    clips = rest(
        url,
        key,
        "exercise_clips?select=slug,name_en,step_type,source,poster_url&order=slug",
    )
    by_slug = {c["slug"]: c for c in clips}
    wanted = [
        "jumping-jacks",
        "floor-push-up",
        "forward-lunge",
        "plank-variations",
        "glute-bridge",
        "childs-pose",
        "standing-forward-fold",
        "mountain-climber-slow",
        "bodyweight-squat",
        "kneeling-push-up",
        "reverse-lunge",
        "burpee",
        "burpees",
        "tricep-dip",
        "triceps-dip",
        "bench-dip",
        "dip",
        "high-knees",
        "march-with-dumbbells",
    ]
    print("WANTED CLIP LOOKUP")
    for s in wanted:
        c = by_slug.get(s)
        print(f"  {s}: {c['step_type'] if c else 'MISSING'} | {c['name_en'] if c else ''}")

    # fuzzy
    print("\nFUZZY (dip/burpee/jog/jack/knee)")
    for c in clips:
        slug = c["slug"]
        if any(x in slug for x in ("dip", "burpee", "jog", "jack", "knee", "cool")):
            print(f"  {c['source']:22} {c['step_type']:6} {slug}")

    routines = rest(
        url,
        key,
        "routines?select=id,title,steps&title=eq.Strength%20Builder",
    )
    print("\nROUTINES", len(routines or []))
    for r in routines or []:
        print(r["id"], r["title"])
        print(json.dumps(r["steps"], indent=2)[:2000])


if __name__ == "__main__":
    main()
