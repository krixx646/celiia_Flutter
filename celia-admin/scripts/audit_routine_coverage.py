"""Report which routine steps the app can actually show a filmed demo for.

Mirrors ExerciseClipLibrary.resolveForStep: exercise_slug first, then the
slugified step title, each tried against the clip slugs, the alias table and a
singular/plural retry. A step that resolves to nothing renders as a black
screen in the guided player now that the stock GIF fallback is off.

Prints the unresolved step titles grouped by how often they appear, so the
aliases worth adding are obvious.

Read-only.
"""

from __future__ import annotations

import json
import re
import urllib.request
from collections import Counter

# Kept in sync with _aliases in lib/services/exercise_clip_library.dart.
ALIASES = {
    "air-squat": "bodyweight-squat",
    "air-squats": "bodyweight-squat",
    "bodyweight-squats": "bodyweight-squat",
    "squat": "bodyweight-squat",
    "squats": "bodyweight-squat",
    "chair-squat": "squat-to-chair",
    "chair-squats": "squat-to-chair",
    "wall-sits": "wall-sit",
    "lunge": "forward-lunge",
    "lunges": "forward-lunge",
    "forward-lunges": "forward-lunge",
    "reverse-lunges": "reverse-lunge",
    "lateral-lunge": "lateral-lunge-short-range",
    "side-lunge": "lateral-lunge-short-range",
    "step-ups": "step-up",
    "glute-bridges": "glute-bridge",
    "hip-thrusts": "hip-thrust",
    "romanian-deadlift": "romanian-deadlift-db",
    "rdl": "romanian-deadlift-db",
    "deadlift": "romanian-deadlift-db",
    "single-leg-deadlift": "single-leg-rdl-supported",
    "push-up": "floor-push-up",
    "push-ups": "floor-push-up",
    "pushup": "floor-push-up",
    "pushups": "floor-push-up",
    "press-up": "floor-push-up",
    "press-ups": "floor-push-up",
    "knee-push-up": "kneeling-push-up",
    "knee-push-ups": "kneeling-push-up",
    "wall-push-ups": "wall-push-up",
    "incline-push-ups": "incline-push-up",
    "overhead-press": "db-overhead-press",
    "shoulder-press": "seated-db-shoulder-press",
    "chest-press": "chest-press-with-band",
    "floor-press": "db-floor-press",
    "row": "bent-over-db-row",
    "rows": "bent-over-db-row",
    "bent-over-row": "bent-over-db-row",
    "dumbbell-row": "bent-over-db-row",
    "single-arm-row": "supported-single-arm-row",
    "lat-pulldown": "band-pulldown",
    "pulldown": "band-pulldown",
    "face-pull": "face-pull-style-row",
    "reverse-flyes": "reverse-fly",
    "farmer-carry": "farmer-carry-db",
    "farmers-walk": "farmer-carry-db",
    "suitcase-carry": "suitcase-carry-one-side",
    "march": "march-with-dumbbells",
    "plank": "plank-variations",
    "plank-hold": "plank-variations",
    "forearm-plank": "plank-variations",
    "side-planks": "side-plank",
    "mountain-climber": "mountain-climber-slow",
    "mountain-climbers": "mountain-climber-slow",
    "russian-twists": "russian-twist",
    "dead-bugs": "dead-bug",
    "bird-dogs": "bird-dog",
    "heel-tap": "heel-taps",
    "hollow-body-hold": "hollow-hold",
    "cat-cow-stretch": "cat-cow",
    "childs-pose-stretch": "childs-pose",
    "breathing": "simple-breathing-drills",
    "deep-breathing": "diaphragmatic-breathing",
    "hamstring-stretch-standing": "hamstring-stretch",
    "hip-flexor-stretch": "kneeling-hip-flexor-stretch",
    "pigeon-stretch": "pigeon-pose",
    "glute-stretch": "figure-4-glute-stretch",
    "spinal-twist-stretch": "spinal-twist",
    "chest-stretch": "wall-pec-stretch",
    "jumping-jack": "jumping-jacks",
    "crunches": "crunch",
    "sit-ups": "sit-up",
    "situps": "sit-up",
    "reverse-crunches": "reverse-crunch",
    "leg-raise": "lying-leg-raise",
    "leg-raises": "lying-leg-raise",
    "scissor-kick": "scissor-kicks",
    "scissors": "scissor-kicks",
    "v-up": "v-up-with-ball",
    "v-ups": "v-up-with-ball",
    "jackknife": "v-up-with-ball",
    "donkey-kicks": "donkey-kick",
    "fire-hydrant": "fire-hydrant-forearm",
    "fire-hydrants": "fire-hydrant-forearm",
    "superman": "prone-superman",
    "supermans": "prone-superman",
    "pigeon": "pigeon-pose",
    "forward-fold": "standing-forward-fold",
    "toe-touch": "standing-toe-touch",
    "toe-touches": "standing-toe-touch",
}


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
    return json.loads(urllib.request.urlopen(req, timeout=60).read().decode())


def slugify(value: str) -> str:
    """Mirrors lib/utils/slug.dart."""
    lowered = value.lower().strip()
    lowered = re.sub(r"[^a-z0-9]+", "-", lowered)
    return lowered.strip("-")


def lookup(clips: set[str], slug: str) -> str | None:
    if slug in clips:
        return slug
    aliased = ALIASES.get(slug)
    if aliased in clips:
        return aliased
    if slug.endswith("s"):
        singular = slug[:-1]
        if singular in clips:
            return singular
        aliased = ALIASES.get(singular)
        if aliased in clips:
            return aliased
    return None


def resolve(clips: set[str], step: dict) -> str | None:
    explicit = (step.get("exercise_slug") or "").strip()
    if explicit:
        match = lookup(clips, explicit)
        if match:
            return match
    title = step.get("title") or step.get("name") or ""
    return lookup(clips, slugify(title)) if title else None


def main() -> int:
    clips = {
        row["slug"]
        for row in get("exercise_clips?select=slug,video_url")
        if row.get("video_url")
    }
    routines = get("routines?select=*&order=created_at.asc")

    unresolved = Counter()
    fully_broken: list[str] = []
    partly_broken: list[str] = []
    playable: list[str] = []
    total_steps = 0
    total_blank = 0

    for routine in routines:
        steps = routine.get("steps") or []
        if not steps:
            fully_broken.append(f"  {routine['title'][:50]:52} no steps at all")
            continue

        missing = [step for step in steps if resolve(clips, step) is None]
        total_steps += len(steps)
        total_blank += len(missing)
        for step in missing:
            unresolved[step.get("title") or step.get("name") or "(untitled)"] += 1

        label = (
            f"  {routine['title'][:50]:52} {len(missing)}/{len(steps)} blank"
            f"  ({routine['created_at'][:10]})"
        )
        if not missing:
            playable.append(label)
        elif len(missing) == len(steps):
            fully_broken.append(label)
        else:
            partly_broken.append(label)

    print(
        f"{len(routines)} routines, {total_steps} steps, "
        f"{total_blank} of them blank, {len(clips)} playable clips\n"
    )
    print(f"=== fully unplayable ({len(fully_broken)}) ===")
    print("\n".join(fully_broken) if fully_broken else "  none")
    print(f"\n=== partly blank ({len(partly_broken)}) ===")
    print("\n".join(partly_broken) if partly_broken else "  none")
    print(f"\n=== fully playable ({len(playable)}) ===")
    print("\n".join(playable) if playable else "  none")

    print(f"\n=== unresolved step titles ({len(unresolved)} distinct) ===")
    for title, count in unresolved.most_common():
        print(f"  {count:3}x  {title}   -> {slugify(title)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
