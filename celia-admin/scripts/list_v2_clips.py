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
    url
    + "/rest/v1/exercise_clips?select=slug,step_type,clip_seconds,reps_per_loop,source"
    + "&source=eq.client_clip_pack_v2&order=step_type,slug",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
rows = json.loads(urllib.request.urlopen(req, timeout=30).read().decode())
holds = [r for r in rows if r["step_type"] == "hold"]
reps = [r for r in rows if r["step_type"] != "hold"]
print(f"v2 total={len(rows)} holds={len(holds)} reps={len(reps)}")
print("HOLDS:")
for r in holds:
    print(f"  {r['slug']} {r['clip_seconds']}s")
print("LONG REPS (>12s):")
for r in reps:
    if (r["clip_seconds"] or 0) > 12:
        print(f"  {r['slug']} {r['clip_seconds']}s x{r['reps_per_loop']}")
