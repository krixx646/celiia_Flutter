import json
import urllib.parse
import urllib.request

env = {}
for line in open(".env.local", encoding="utf-8"):
    line = line.strip()
    if line and not line.startswith("#") and "=" in line:
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")

url = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
key = env["SUPABASE_SERVICE_ROLE_KEY"]
h = {"apikey": key, "Authorization": f"Bearer {key}"}


def get(path: str):
    req = urllib.request.Request(url + path, headers=h)
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode())


holds = get(
    "/rest/v1/exercise_clips?select=slug,name_en,step_type,pattern,source"
    "&step_type=eq.hold&order=source,slug"
)
print(f"ALL HOLDS ({len(holds)})")
for r in holds:
    print(f"  {r['source']:22} {r['pattern']:10} {r['slug']:35} {r['name_en']}")

print("\n--- jog / warm search in clips ---")
q = urllib.parse.quote("%jog%")
for term in ("%jog%", "%warm%", "%march%"):
    rows = get(
        "/rest/v1/exercise_clips?select=slug,name_en,step_type,source"
        f"&name_en=ilike.{urllib.parse.quote(term)}"
    )
    print(term, rows)

print("\n--- Strength Builder routines ---")
rows = get(
    "/rest/v1/routines?select=id,title,steps"
    "&title=ilike." + urllib.parse.quote("%Strength Builder%")
    + "&limit=5"
)
for r in rows:
    print("routine", r["id"], r["title"])
    steps = r.get("steps") or []
    if isinstance(steps, str):
        steps = json.loads(steps)
    for s in steps[:3]:
        print(" ", json.dumps(s)[:300])

print("\n--- any routine step titled Warm-up Jog ---")
# pull recent routines and scan
rows = get(
    "/rest/v1/routines?select=id,title,steps&order=created_at.desc&limit=30"
)
for r in rows:
    steps = r.get("steps") or []
    if isinstance(steps, str):
        steps = json.loads(steps)
    for s in steps:
        title = str(s.get("title") or "")
        if "jog" in title.lower() or "warm" in title.lower():
            print(r["title"], "->", json.dumps(s)[:400])
