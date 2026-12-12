import json, urllib.request

env = {}
for line in open(".env.local", encoding="utf-8"):
    line = line.strip()
    if line and not line.startswith("#") and "=" in line:
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
url = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
key = env["SUPABASE_SERVICE_ROLE_KEY"]

req = urllib.request.Request(
    url + "/rest/v1/routines?select=id,title,created_at,is_curated,steps&is_published=eq.true&order=created_at.desc",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
routines = json.loads(urllib.request.urlopen(req).read().decode())
print(f"Published routines shown in app ({len(routines)}):")
for r in routines:
    steps = r.get("steps") or []
    print(f"- '{r['title']}' (id: {r['id']}, steps: {len(steps)})")
