"""Remap seeded Strength Builder + Morning Energizer onto filmed clips."""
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


def rest(url: str, key: str, path: str, method: str = "GET", body=None):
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


STRENGTH_BUILDER = [
    {
        "id": "step1",
        "title": "Warm-up Jog in Place",
        "description": "Keep moving the whole time — filmed as jumping jacks until a jog clip exists",
        "order_index": 0,
        "exercise_slug": "jumping-jacks",
        "duration_seconds": 60,
        "sets": 1,
        "rest_seconds": 20,
    },
    {
        "id": "step2",
        "title": "Push-ups",
        "description": "Classic upper body builder - modify on knees if needed",
        "order_index": 1,
        "exercise_slug": "floor-push-up",
        "reps": 10,
        "sets": 3,
        "rest_seconds": 20,
        "duration_seconds": 0,
    },
    {
        "id": "step3",
        "title": "Lunges",
        "description": "Alternate legs, keep your core tight",
        "order_index": 2,
        "exercise_slug": "forward-lunge",
        "reps": 12,
        "sets": 3,
        "rest_seconds": 40,
        "duration_seconds": 0,
    },
    {
        "id": "step4",
        "title": "Plank Hold",
        "description": "Core stability - hold with a strong line from head to heels",
        "order_index": 3,
        "exercise_slug": "plank-variations",
        "duration_seconds": 45,
        "sets": 2,
        "rest_seconds": 20,
    },
    {
        "id": "step5",
        "title": "Incline Push-Ups",
        "description": "Hands elevated — closest filmed substitute while chair dips are not in the library",
        "order_index": 4,
        "exercise_slug": "incline-push-up",
        "reps": 10,
        "sets": 3,
        "rest_seconds": 20,
        "duration_seconds": 0,
    },
    {
        "id": "step6",
        "title": "Glute Bridges",
        "description": "Squeeze at the top for maximum activation",
        "order_index": 5,
        "exercise_slug": "glute-bridge",
        "reps": 12,
        "sets": 3,
        "rest_seconds": 40,
        "duration_seconds": 0,
    },
    {
        "id": "step7",
        "title": "Mountain Climbers",
        "description": "Full-body cardio — closest filmed substitute while burpees are not in the library",
        "order_index": 6,
        "exercise_slug": "mountain-climber-slow",
        "reps": 20,
        "sets": 3,
        "rest_seconds": 20,
        "duration_seconds": 0,
    },
    {
        "id": "step8",
        "title": "Cool Down Stretch",
        "description": "Settle into the stretch and hold — breathe steadily",
        "order_index": 7,
        "exercise_slug": "childs-pose",
        "duration_seconds": 60,
        "sets": 1,
        "rest_seconds": 0,
    },
]

MORNING_ENERGIZER = [
    {
        "id": "step1",
        "title": "Jumping Jacks",
        "order_index": 0,
        "exercise_slug": "jumping-jacks",
        "reps": 20,
        "sets": 2,
        "rest_seconds": 20,
        "duration_seconds": 0,
        "description": "Light cardio to wake up",
    },
    {
        "id": "step2",
        "title": "Bodyweight Squats",
        "order_index": 1,
        "exercise_slug": "bodyweight-squat",
        "reps": 12,
        "sets": 2,
        "rest_seconds": 20,
        "duration_seconds": 0,
        "description": "Sit the hips back, chest tall",
    },
    {
        "id": "step3",
        "title": "Mountain Climbers",
        "order_index": 2,
        "exercise_slug": "mountain-climber-slow",
        "reps": 16,
        "sets": 2,
        "rest_seconds": 20,
        "duration_seconds": 0,
        "description": "Drive the knees under with control",
    },
    {
        "id": "step4",
        "title": "Cool Down Stretch",
        "order_index": 3,
        "exercise_slug": "childs-pose",
        "duration_seconds": 60,
        "sets": 1,
        "rest_seconds": 0,
        "description": "Settle the breath in child's pose",
    },
]


def patch_routine(url: str, key: str, routine_id: str, steps: list) -> None:
    updated = rest(
        url,
        key,
        f"routines?id=eq.{routine_id}",
        method="PATCH",
        body={"steps": steps},
    )
    print(routine_id, "->", (updated or [{}])[0].get("title"), "steps", len(steps))


def main() -> None:
    env = load_env()
    url = env["NEXT_PUBLIC_SUPABASE_URL"]
    key = env["SUPABASE_SERVICE_ROLE_KEY"]

    for title, steps in (
        ("Strength Builder", STRENGTH_BUILDER),
        ("Morning Energizer", MORNING_ENERGIZER),
    ):
        found = rest(
            url,
            key,
            f"routines?select=id,title&title=eq.{urllib.request.quote(title)}",
        )
        if not found:
            print("MISSING", title)
            continue
        patch_routine(url, key, found[0]["id"], steps)

    # Verify Strength Builder
    check = rest(
        url,
        key,
        "routines?select=title,steps&title=eq.Strength%20Builder",
    )
    print(json.dumps(check, indent=2)[:2500])


if __name__ == "__main__":
    main()
