"""Verify 20261221_user_memory.sql landed on the app Supabase project."""

from __future__ import annotations

import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from verify_user_profiles_migration import load_env, request  # noqa: E402


def main() -> int:
    env = load_env()
    url = env.get("NEXT_PUBLIC_SUPABASE_URL") or env.get("SUPABASE_URL") or ""
    key = env.get("SUPABASE_SERVICE_ROLE_KEY") or env.get("SUPABASE_SERVICE_KEY") or ""

    print(f"project: {url}")
    if "zgwxdpxhddcswdmectsm" not in url:
        print("FAIL: refusing to check a project other than zgwxdpxhddcswdmectsm")
        return 1
    if not key:
        print("FAIL: missing service role key")
        return 1

    ok = True
    for table, columns in (
        (
            "user_memory_facts",
            "id,user_id,category,fact,normalized_key,updated_at",
        ),
        (
            "user_memory_episodes",
            "id,user_id,conversation_id,mode,summary,open_loops,message_count",
        ),
    ):
        status, body = request(url, key, f"/rest/v1/{table}?select={columns}&limit=1")
        passed = status in (200, 206)
        print(f"[{'OK' if passed else 'FAIL'}] {table} selectable: {status} {body[:200]}")
        ok = ok and passed

    if not ok:
        print()
        print("Run supabase/migrations/20261221_user_memory.sql in the SQL editor,")
        print("then re-run this script.")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
