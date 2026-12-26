"""Verify 20261224_low_severity_hardening.sql landed on the app Supabase project."""

from __future__ import annotations

import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from verify_user_profiles_migration import load_env, request  # noqa: E402

VERIFY_KEY = "__rate_limit_verify__"


def denied(status: int, body: str) -> bool:
    text = body.lower()
    return (
        status in (401, 403, 404)
        or "permission denied" in text
        or "not find the function" in text
        or "could not find the table" in text
    )


def main() -> int:
    env = load_env()
    url = env.get("NEXT_PUBLIC_SUPABASE_URL") or env.get("SUPABASE_URL") or ""
    anon = env.get("NEXT_PUBLIC_SUPABASE_ANON_KEY") or env.get("SUPABASE_ANON_KEY") or ""
    service = env.get("SUPABASE_SERVICE_ROLE_KEY") or env.get("SUPABASE_SERVICE_KEY") or ""

    print(f"project: {url}")
    if "zgwxdpxhddcswdmectsm" not in url:
        print("FAIL: refusing to check a project other than zgwxdpxhddcswdmectsm")
        return 1
    if not anon or not service:
        print("FAIL: missing anon or service role key")
        return 1

    ok = True
    payload = {"p_key": VERIFY_KEY, "p_limit": 2, "p_window_ms": 60_000}

    status, body = request(
        url, anon, "/rest/v1/rpc/consume_api_rate_limit", method="POST", body=payload
    )
    passed = denied(status, body)
    print(f"[{'OK' if passed else 'FAIL'}] anon cannot execute consume_api_rate_limit: {status} {body[:180]}")
    ok = ok and passed

    status, body = request(url, anon, "/rest/v1/api_rate_limits?select=bucket_key&limit=1")
    passed = denied(status, body)
    print(f"[{'OK' if passed else 'FAIL'}] anon cannot read api_rate_limits: {status} {body[:180]}")
    ok = ok and passed

    first_status, first_body = request(
        url, service, "/rest/v1/rpc/consume_api_rate_limit", method="POST", body=payload
    )
    first_ok = first_status == 200 and first_body.strip().lower() == "true"
    print(f"[{'OK' if first_ok else 'FAIL'}] service role first consume: {first_status} {first_body[:180]}")
    ok = ok and first_ok

    second_status, second_body = request(
        url, service, "/rest/v1/rpc/consume_api_rate_limit", method="POST", body=payload
    )
    second_ok = second_status == 200 and second_body.strip().lower() == "true"
    print(f"[{'OK' if second_ok else 'FAIL'}] service role second consume: {second_status} {second_body[:180]}")
    ok = ok and second_ok

    third_status, third_body = request(
        url, service, "/rest/v1/rpc/consume_api_rate_limit", method="POST", body=payload
    )
    third_ok = third_status == 200 and third_body.strip().lower() == "false"
    print(f"[{'OK' if third_ok else 'FAIL'}] service role third consume is limited: {third_status} {third_body[:180]}")
    ok = ok and third_ok

    cleanup_status, cleanup_body = request(
        url,
        service,
        f"/rest/v1/api_rate_limits?bucket_key=eq.{VERIFY_KEY}",
        method="DELETE",
        prefer="return=minimal",
    )
    cleaned = cleanup_status in (200, 204)
    print(f"[{'OK' if cleaned else 'FAIL'}] cleanup verify bucket: {cleanup_status} {cleanup_body[:180]}")
    ok = ok and cleaned

    if not ok:
        print()
        print("Run supabase/migrations/20261224_low_severity_hardening.sql in the SQL editor,")
        print("then re-run this script.")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
