"""Verify 20261224_security_hardening.sql landed on the app Supabase project."""

from __future__ import annotations

import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from verify_user_profiles_migration import load_env, request  # noqa: E402


def denied(status: int, body: str) -> bool:
    text = body.lower()
    return status in (401, 403, 404) or "permission denied" in text or "not find the function" in text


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

    billing_calls = (
        ("grant_body_scan_scans", {"p_user_id": "__security_verify__", "p_scans": 0}),
        ("consume_body_scan_quota", {"p_user_id": "__security_verify__"}),
        ("refund_body_scan_quota", {"p_user_id": "__security_verify__"}),
        ("redeem_scanner_code", {"p_user_id": "__security_verify__", "p_code": "NO-SUCH-CODE"}),
        (
            "record_purchase_and_grant",
            {
                "p_user_id": "__security_verify__",
                "p_platform": "android",
                "p_product_id": "eu.thefit.celia.body_scan.single",
                "p_transaction_id": "__security_verify__",
                "p_purchase_token": None,
                "p_scans": 0,
                "p_raw": None,
            },
        ),
    )

    for name, payload in billing_calls:
        status, body = request(url, anon, f"/rest/v1/rpc/{name}", method="POST", body=payload)
        passed = denied(status, body)
        print(f"[{'OK' if passed else 'FAIL'}] anon cannot execute {name}: {status} {body[:180]}")
        ok = ok and passed

        status, body = request(url, service, f"/rest/v1/rpc/{name}", method="POST", body=payload)
        # Service role must still reach the function. A validation error is success.
        reachable = status < 500 and not denied(status, body)
        print(f"[{'OK' if reachable else 'FAIL'}] service role can execute {name}: {status} {body[:180]}")
        ok = ok and reachable

    status, body = request(
        url,
        anon,
        "/rest/v1/rpc/increment_routine_completion",
        method="POST",
        body={"routine_id": "00000000-0000-0000-0000-000000000000"},
    )
    passed = status in (200, 204)
    print(f"[{'OK' if passed else 'FAIL'}] anon can still call increment_routine_completion: {status} {body[:180]}")
    ok = ok and passed

    status, body = request(
        url,
        anon,
        "/rest/v1/routines",
        method="POST",
        body={
            "title": "__security_verify__",
            "duration_minutes": 10,
            "difficulty": "beginner",
            "category": "full_body",
            "is_published": True,
            "created_by": "ai",
        },
        prefer="return=minimal",
    )
    passed = denied(status, body) or status in (401, 403)
    print(f"[{'OK' if passed else 'FAIL'}] anon cannot insert routines: {status} {body[:180]}")
    ok = ok and passed

    status, body = request(url, anon, "/rest/v1/routines?select=id&is_published=eq.true&limit=1")
    passed = status in (200, 206)
    print(f"[{'OK' if passed else 'FAIL'}] published routines remain readable: {status} {body[:180]}")
    ok = ok and passed

    if not ok:
        print()
        print("Run supabase/migrations/20261224_security_hardening.sql in the SQL editor,")
        print("then re-run this script.")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
