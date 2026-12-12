"""Find routines with duration-only steps and no exercise_slug (blank demos)."""
from __future__ import annotations

import json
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


def rest(url: str, key: str, path: str):
    req = urllib.request.Request(
        f"{url}/rest/v1/{path}",
        headers={"apikey": key, "Authorization": f"Bearer {key}"},
    )
    with urllib.request.urlopen(req) as resp:
        return json.loads(resp.read().decode("utf-8"))


def main() -> None:
    env = load_env()
    url = env["NEXT_PUBLIC_SUPABASE_URL"]
    key = env["SUPABASE_SERVICE_ROLE_KEY"]
    routines = rest(url, key, "routines?select=id,title,steps&limit=500")
    clips = {
        c["slug"]
        for c in rest(url, key, "exercise_clips?select=slug")
    }
    print(f"routines={len(routines)} clips={len(clips)}")
    broken = 0
    for r in routines:
        steps = r.get("steps") or []
        if not isinstance(steps, list):
            continue
        bad = []
        for s in steps:
            if not isinstance(s, dict):
                continue
            slug = s.get("exercise_slug") or s.get("exerciseSlug")
            reps = s.get("reps")
            dur = s.get("duration_seconds") or s.get("durationSeconds") or 0
            title = s.get("title") or "?"
            has_clip = bool(slug and slug in clips)
            # blank risk: no slug match and duration-only (legacy seed style)
            if not has_clip and not slug:
                bad.append(f"  NO_SLUG {title!r} dur={dur} reps={reps}")
            elif slug and not has_clip:
                bad.append(f"  BAD_SLUG {title!r} slug={slug}")
        if bad:
            broken += 1
            print(f"\n{r['title']} ({r['id']})")
            for line in bad:
                print(line)
    print(f"\nbroken_routines={broken}")

    print("\nUPPER BODY / CARDIO candidates")
    for c in rest(
        url,
        key,
        "exercise_clips?select=slug,name_en,step_type,source&order=slug",
    ):
        slug = c["slug"]
        if any(
            x in slug
            for x in (
                "push",
                "press",
                "row",
                "jack",
                "climber",
                "crunch",
                "sit",
                "dip",
                "overhead",
            )
        ):
            print(f"  {c['step_type']:6} {slug:40} {c['name_en']}")


if __name__ == "__main__":
    main()
