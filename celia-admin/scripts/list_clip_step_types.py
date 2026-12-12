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
    + "/rest/v1/exercise_clips?select=slug,name_en,step_type,pattern,default_reps,default_hold_seconds,reps_per_loop,source&order=pattern,slug",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
rows = json.loads(urllib.request.urlopen(req, timeout=30).read().decode())
print("total", len(rows))
print("--- recovery / stretch-like ---")
keys = [
    "stretch",
    "twist",
    "fold",
    "pose",
    "breath",
    "cow",
    "child",
    "pigeon",
    "sphinx",
    "cobra",
    "hamstring",
    "pec",
    "toe-touch",
    "90-90",
    "thread",
    "forward",
]
for r in rows:
    name = (r["name_en"] or "").lower()
    slug = r["slug"]
    if r["pattern"] == "recovery" or any(k in slug or k in name for k in keys):
        print(
            f"{r['step_type']:5} {r['pattern']:10} {r['slug']:35} "
            f"reps={r.get('default_reps')} hold={r.get('default_hold_seconds')} "
            f"loop={r.get('reps_per_loop')}  {r['name_en']}"
        )
print("--- all holds ---")
for r in rows:
    if r["step_type"] == "hold":
        print(
            f"hold  {r['pattern']:10} {r['slug']:35} "
            f"hold={r.get('default_hold_seconds')}  {r['name_en']}"
        )
print("--- reps that look like they should be holds ---")
for r in rows:
    if r["step_type"] != "reps":
        continue
    name = (r["name_en"] or "").lower()
    slug = r["slug"]
    if any(
        k in slug or k in name
        for k in [
            "stretch",
            "twist",
            "fold",
            "pose",
            "breath",
            "pigeon",
            "sphinx",
            "hold",
            "plank",
            "wall-sit",
            "toe-touch",
            "child",
            "cow",
        ]
    ):
        print(f"CHECK {r['slug']:35} {r['name_en']} loop={r.get('reps_per_loop')} dur?")
