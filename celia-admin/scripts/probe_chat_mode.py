"""Check whether chat_conversations.mode exists and whether inserts work."""

from __future__ import annotations

import json
import os
import urllib.error
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENV = os.path.join(ROOT, ".env.local")


def load_env() -> dict[str, str]:
    out: dict[str, str] = {}
    with open(ENV, encoding="utf-8") as handle:
        for line in handle:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            k, v = line.split("=", 1)
            out[k.strip()] = v.strip().strip('"').strip("'")
    return out


def request(url: str, key: str, path: str, method: str = "GET", body: dict | None = None):
    headers = {
        "apikey": key,
        "Authorization": f"Bearer {key}",
        "Content-Type": "application/json",
        "Prefer": "return=representation",
    }
    data = None if body is None else json.dumps(body).encode()
    req = urllib.request.Request(url + path, data=data, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            return resp.status, resp.read().decode()
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read().decode()


def main() -> int:
    env = load_env()
    url = (env.get("NEXT_PUBLIC_SUPABASE_URL") or "").rstrip("/")
    key = env.get("SUPABASE_SERVICE_ROLE_KEY") or ""
    print("project:", url)

    # Probe columns via OpenAPI / select of mode
    status, body = request(url, key, "/rest/v1/chat_conversations?select=id,mode&limit=1")
    print(f"select id,mode -> {status} {body[:300]}")

    # Try insert with mode like the chat route does
    status, body = request(
        url,
        key,
        "/rest/v1/chat_conversations",
        method="POST",
        body={
            "user_id": "__chat_probe__",
            "title": "probe",
            "mode": "chat",
        },
    )
    print(f"insert with mode -> {status} {body[:400]}")

    # Cleanup if it worked
    if status in (200, 201):
        rows = json.loads(body)
        ids = [r["id"] for r in rows] if isinstance(rows, list) else [rows["id"]]
        for cid in ids:
            request(
                url,
                key,
                f"/rest/v1/chat_conversations?id=eq.{cid}",
                method="DELETE",
            )
        print("cleaned probe row(s)")

    # Try insert WITHOUT mode (legacy)
    status, body = request(
        url,
        key,
        "/rest/v1/chat_conversations",
        method="POST",
        body={"user_id": "__chat_probe2__", "title": "probe2"},
    )
    print(f"insert without mode -> {status} {body[:400]}")
    if status in (200, 201):
        rows = json.loads(body)
        ids = [r["id"] for r in rows] if isinstance(rows, list) else [rows["id"]]
        for cid in ids:
            request(
                url,
                key,
                f"/rest/v1/chat_conversations?id=eq.{cid}",
                method="DELETE",
            )
        print("cleaned probe2 row(s)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
