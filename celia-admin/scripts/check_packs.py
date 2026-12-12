import json
import urllib.request

env = {}
for line in open(".env.local", encoding="utf-8"):
    line = line.strip()
    if line and not line.startswith("#") and "=" in line:
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
url = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
key = env["SUPABASE_SERVICE_ROLE_KEY"]

req = urllib.request.Request(
    url + "/rest/v1/exercise_clips?select=slug,name_en,step_type,default_hold_seconds,reps_per_loop,source&order=source,slug",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
data = json.loads(urllib.request.urlopen(req).read().decode())
print(f"Total clips in DB: {len(data)}")

p1 = [c for c in data if c.get("source") != "app_celine_pack_v2"]
p2 = [c for c in data if c.get("source") == "app_celine_pack_v2"]
print(f"Pack 1 (initial uploads): {len(p1)} clips")
print(f"Pack 2 (new uploads): {len(p2)} clips")

print("\n--- ALL PACK 1 CLIPS WITH 'step_type', 'hold' or 'plank' ---")
for c in p1:
    if c["step_type"] == "hold" or "hold" in c["slug"] or "plank" in c["slug"]:
        print(f"  {c['slug']}: type={c['step_type']}, hold_sec={c.get('default_hold_seconds')}, reps={c.get('reps_per_loop')}")

print("\n--- ALL PACK 2 CLIPS WITH 'step_type', 'hold' or 'plank' ---")
for c in p2:
    if c["step_type"] == "hold" or "hold" in c["slug"] or "plank" in c["slug"]:
        print(f"  {c['slug']}: type={c['step_type']}, hold_sec={c.get('default_hold_seconds')}, reps={c.get('reps_per_loop')}")
