"""Flip stretch clips that should be holds, and report remaining edge cases."""

from __future__ import annotations

import json
import urllib.error
import urllib.request

# Static / held stretches that were seeded as counted reps. Dynamic mobility
# (cat-cow, thread-the-needle, world's greatest stretch) stays as reps.
TO_HOLD = {
    "sphinx-press": 30,
    "standing-toe-touch": 30,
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


def patch(url: str, key: str, slug: str, hold_seconds: int) -> None:
    body = {
        "step_type": "hold",
        "reps_per_loop": None,
        "default_reps": None,
        "default_hold_seconds": hold_seconds,
    }
    req = urllib.request.Request(
        f"{url}/rest/v1/exercise_clips?slug=eq.{slug}",
        data=json.dumps(body).encode(),
        headers={
            "apikey": key,
            "Authorization": f"Bearer {key}",
            "Content-Type": "application/json",
            "Prefer": "return=representation",
        },
        method="PATCH",
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            rows = json.loads(resp.read().decode())
    except urllib.error.HTTPError as exc:
        raise SystemExit(f"{slug}: {exc.code} {exc.read().decode()[:300]}") from exc

    if not rows:
        raise SystemExit(f"{slug}: no row updated")
    row = rows[0]
    print(
        f"updated {slug}: step_type={row['step_type']} "
        f"hold={row['default_hold_seconds']} reps={row['default_reps']}"
    )


def main() -> int:
    url, key = load_env()
    for slug, hold in TO_HOLD.items():
        patch(url, key, slug, hold)

    # Also try the mode migration via a no-op check first
    req = urllib.request.Request(
        f"{url}/rest/v1/chat_conversations?select=id&limit=1",
        headers={"apikey": key, "Authorization": f"Bearer {key}"},
    )
    with urllib.request.urlopen(req, timeout=30) as resp:
        print("chat_conversations reachable:", resp.status)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
