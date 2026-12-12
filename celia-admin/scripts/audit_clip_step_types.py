"""Audit every exercise_clips row for step_type that disagrees with its name.

Two failure modes matter to the player:
  - a clip named as a hold ("Plank", "Wall Sit", "... Hold") stored as reps,
    so Celia counts reps over a static position
  - a clip named as a movement ("Crunch", "Press", "Kick") stored as a hold,
    so the demo runs a countdown over something that should be counted

Read-only. Prints a verdict per clip so the whole library can be eyeballed.
"""

from __future__ import annotations

import json
import re
import urllib.request

# Words that mean "stay still" regardless of pattern.
HOLD_WORDS = [
    "hold",
    "plank",
    "wall sit",
    "pose",
    "stretch",
    "twist",  # supine spinal twist; dynamic twists are caught by MOVE_WORDS
    "fold",
    "breathing",
    "carry",
    "march",
    "hollow",
    "sphinx",
    "pigeon",
    "dead hang",
    "isometric",
]

# Words that mean the body is repeating a movement.
MOVE_WORDS = [
    "squat",
    "lunge",
    "press",
    "push",
    "pull",
    "row",
    "curl",
    "raise",
    "kick",
    "crunch",
    "sit-up",
    "situp",
    "bridge",
    "thrust",
    "deadlift",
    "rdl",
    "swing",
    "jack",
    "climber",
    "step-up",
    "v-up",
    "jackknife",
    "scissor",
    "pass",
    "abduction",
    "extension",
    "fly",
    "pulldown",
    "good morning",
    "pull-through",
    "twist",  # russian twist, standing band rotation
    "rotation",
    "cat-cow",
    "bird dog",
    "dead bug",
    "thread the needle",
    "toe touch",
    "superman",
    "hydrant",
    "clamshell",
    "pike",
    "curl",
    "tap",
]

# Exercises that are genuinely ambiguous and were decided deliberately.
# slug -> (expected step_type, why)
DELIBERATE = {
    "cat-cow": ("reps", "dynamic spinal flow, should keep moving"),
    "thread-the-needle": ("reps", "dynamic reach, one per side"),
    "worlds-greatest-stretch": ("reps", "dynamic multi-position stretch"),
    "sphinx-press": ("hold", "static prone chest opener"),
    "standing-toe-touch": ("hold", "static forward fold in practice"),
    "standing-forward-fold": ("hold", "static"),
    "pigeon-pose": ("hold", "static"),
    "spinal-twist": ("hold", "supine, static"),
    "prone-t-hold": ("hold", "named a hold"),
    "side-plank-arm-raise": ("hold", "side plank position held, arm up"),
    "farmer-carry-db": ("hold", "loaded carry runs on a clock"),
    "front-rack-carry-light-db": ("hold", "loaded carry runs on a clock"),
    "overhead-carry": ("hold", "loaded carry runs on a clock"),
    "suitcase-carry-one-side": ("hold", "loaded carry runs on a clock"),
    "waiter-carry": ("hold", "loaded carry runs on a clock"),
    "march-with-dumbbells": ("hold", "loaded march runs on a clock"),
    "swiss-ball-plank": ("hold", "plank"),
    "swiss-ball-forearm-plank": ("hold", "plank"),
    "plank-variations": ("hold", "plank"),
    "bear-plank": ("hold", "plank"),
    "side-plank": ("hold", "plank"),
    "hollow-hold": ("hold", "named a hold"),
    "wall-sit": ("hold", "isometric"),
    "mountain-climber-slow": ("reps", "counted movement"),
    "side-plank-leg-raise": ("reps", "plank position but the leg reps"),
    "side-plank-reach-under": ("reps", "plank position but the reach reps"),
    "forearm-plank-leg-abduction": ("reps", "plank position but the leg reps"),
    "russian-twist": ("reps", "counted rotation"),
    "standing-band-rotation": ("reps", "counted rotation"),
    "pallof-press-band": ("reps", "counted press"),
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


def guess(name: str, slug: str) -> str | None:
    haystack = f"{name.lower()} {slug.lower().replace('-', ' ')}"

    # An explicit "hold" in the name is decisive.
    if re.search(r"\bhold\b", haystack):
        return "hold"

    move = any(word in haystack for word in MOVE_WORDS)
    still = any(word in haystack for word in HOLD_WORDS)

    if move and not still:
        return "reps"
    if still and not move:
        return "hold"
    return None


def main() -> int:
    url, key = load_env()
    req = urllib.request.Request(
        url
        + "/rest/v1/exercise_clips?select=slug,name_en,step_type,pattern,"
        + "reps_per_loop,clip_seconds,default_reps,default_hold_seconds,source"
        + "&order=source,pattern,slug",
        headers={"apikey": key, "Authorization": f"Bearer {key}"},
    )
    rows = json.loads(urllib.request.urlopen(req, timeout=30).read().decode())

    conflicts: list[str] = []
    unreviewed: list[str] = []
    print(f"{len(rows)} clips\n")

    for row in rows:
        slug = row["slug"]
        name = row["name_en"] or ""
        actual = row["step_type"]

        expected, why = DELIBERATE.get(slug, (None, ""))
        if expected is None:
            expected = guess(name, slug)
            why = "inferred from name"

        if expected and expected != actual:
            conflicts.append(
                f"  {slug:38} is '{actual}' but should be '{expected}' ({why})"
                f"  [{row['source']}]"
            )
        elif expected is None:
            unreviewed.append(f"  {slug:38} '{actual}'  {name}  [{row['source']}]")

    # Structural problems the player cannot render sensibly.
    broken: list[str] = []
    for row in rows:
        if row["step_type"] == "reps":
            if not row["reps_per_loop"]:
                broken.append(f"  {row['slug']}: reps clip with no reps_per_loop")
            if not row["default_reps"]:
                broken.append(f"  {row['slug']}: reps clip with no default_reps")
        else:
            if not row["default_hold_seconds"]:
                broken.append(f"  {row['slug']}: hold clip with no default_hold_seconds")

    print("=== step_type conflicts ===")
    print("\n".join(conflicts) if conflicts else "  none")
    print("\n=== structurally broken ===")
    print("\n".join(broken) if broken else "  none")
    print("\n=== ambiguous, needs a human call ===")
    print("\n".join(unreviewed) if unreviewed else "  none")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
