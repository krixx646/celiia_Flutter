"""Fix premium clips that were tagged dumbbell but are bodyweight push-ups etc."""

from __future__ import annotations

import json
import os
import sys
import time
import urllib.error
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
ENV = os.path.join(ROOT, ".env.local")


def load_env() -> dict[str, str]:
    env: dict[str, str] = {}
    with open(ENV, encoding="utf-8") as handle:
        for raw in handle:
            line = raw.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            key, value = line.split("=", 1)
            env[key.strip()] = value.strip().strip('"').strip("'")
    return env


def request(url: str, key: str, path: str, method: str = "GET", body=None):
    headers = {
        "apikey": key,
        "Authorization": f"Bearer {key}",
        "Content-Type": "application/json",
    }
    if method != "GET":
        headers["Prefer"] = "return=minimal"
    data = None if body is None else json.dumps(body).encode()
    last = None
    for attempt in range(12):
        req = urllib.request.Request(url + path, data=data, headers=headers, method=method)
        try:
            with urllib.request.urlopen(req, timeout=60) as resp:
                return resp.status, resp.read().decode()
        except urllib.error.HTTPError as exc:
            return exc.code, exc.read().decode()
        except Exception as exc:  # noqa: BLE001 — retry transport noise
            last = exc
            print(f"retry {attempt + 1}: {exc}", flush=True)
            time.sleep(1.2)
    return 0, str(last)


def main() -> int:
    env = load_env()
    url = env["NEXT_PUBLIC_SUPABASE_URL"]
    key = env["SUPABASE_SERVICE_ROLE_KEY"]

    status, body = request(
        url,
        key,
        "/rest/v1/exercise_clips?source=eq.premium_equipment_v1&select=slug,equipment",
        method="GET",
    )
    if status not in (200, 206):
        print("list failed", status, body[:200])
        return 1

    rows = json.loads(body)
    fixed = 0
    for row in rows:
        slug = row["slug"]
        eq = row.get("equipment") or []
        lower = slug.lower()
        bodyweightish = any(
            token in lower
            for token in (
                "push_up",
                "push-up",
                "pushup",
                "pull_up",
                "chin_up",
                "burpee",
                "plank",
                "jumping_jack",
            )
        )
        # seated crunch on a bench is equipment=bench, not dumbbell
        if slug == "bench_seated_crunch":
            status, _ = request(
                url,
                key,
                f"/rest/v1/exercise_clips?slug=eq.{slug}",
                method="PATCH",
                body={"equipment": ["bench"]},
            )
            print(slug, "-> [bench]", status)
            fixed += 1
            continue

        prefixed = any(
            lower.startswith(prefix)
            for prefix in (
                "barbell",
                "dumbbell",
                "kettlebell",
                "cable",
                "smith",
                "machine",
                "band",
            )
        )
        if bodyweightish and not prefixed and eq == ["dumbbell"]:
            status, _ = request(
                url,
                key,
                f"/rest/v1/exercise_clips?slug=eq.{slug}",
                method="PATCH",
                body={"equipment": []},
            )
            print(slug, "-> []", status)
            fixed += 1

    print(f"fixed {fixed} of {len(rows)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
