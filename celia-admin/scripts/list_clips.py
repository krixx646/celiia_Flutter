"""Print the whole filmed clip library: slug, step_type, pattern, source.

Read-only. The reference list for deciding what a routine step can map to.
"""

from __future__ import annotations

import json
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


def main() -> int:
    base, key = load_env()
    req = urllib.request.Request(
        base
        + "/rest/v1/exercise_clips?select=slug,name_en,step_type,pattern,source"
        + "&order=source,pattern,slug",
        headers={"apikey": key, "Authorization": f"Bearer {key}"},
    )
    rows = json.loads(urllib.request.urlopen(req, timeout=30).read().decode())
    for row in rows:
        print(
            f"{row['slug']:38} {row['step_type']:5} "
            f"{row['pattern'] or '-':16} {row['source']}"
        )
    print(f"\n{len(rows)} clips")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
