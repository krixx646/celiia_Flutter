"""Show a routine's steps next to the clip each step actually resolves to.

A step whose exercise_slug is not in exercise_clips renders as a black screen
in the guided player, because the stock GIF fallback is switched off. This
prints exactly which steps are in that state.

Usage: python scripts/inspect_routine_steps.py "Strength Builder"
Read-only.
"""

from __future__ import annotations

import json
import sys
import urllib.parse
import urllib.request


def load_env() -> tuple[str, str]:
    env: dict[str, str] = {}
    with open(".env.local", encoding="utf-8") as handle:
        for line in handle:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                key, value = line.split("=", 1)
                env[key.strip()] = value.strip().strip('"').strip("'")
    return env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/"), env["SUPABASE_SERVICE_ROLE_KEY"]


BASE, KEY = load_env()


def get(path: str):
    req = urllib.request.Request(
        f"{BASE}/rest/v1/{path}",
        headers={"apikey": KEY, "Authorization": f"Bearer {KEY}"},
    )
    return json.loads(urllib.request.urlopen(req, timeout=30).read().decode())


def main() -> int:
    wanted = sys.argv[1] if len(sys.argv) > 1 else "Strength Builder"
    quoted = urllib.parse.quote(f"*{wanted}*")

    routines = get(
        f"routines?select=*&title=ilike.{quoted}&order=created_at.desc&limit=3"
    )
    if not routines:
        print(f"no routine matching {wanted!r}")
        return 1

    clips = {
        row["slug"]: row
        for row in get("exercise_clips?select=slug,name_en,step_type,video_url")
    }

    for routine in routines:
        print(f"\n=== {routine['title']}  ({routine['created_at']}) ===")
        steps = routine.get("steps") or routine.get("exercises") or []
        if not steps:
            print(f"  no steps; columns are {sorted(routine)}")
        for step in steps:
            slug = step.get("exercise_slug") or ""
            clip = clips.get(slug)
            state = "OK" if clip and clip.get("video_url") else "NO CLIP -> black screen"
            print(
                f"  {step.get('position')}. {step.get('name') or step.get('title') or '?'}"
                f"\n      slug={slug!r}  reps={step.get('reps')}"
                f"  hold={step.get('hold_seconds')}  sets={step.get('sets')}"
                f"\n      {state}"
                + (f"  clip step_type={clip['step_type']}" if clip else "")
            )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
