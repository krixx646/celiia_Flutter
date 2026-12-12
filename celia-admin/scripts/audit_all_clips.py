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
    url + "/rest/v1/exercise_clips?select=slug,name_en,step_type,default_hold_seconds,reps_per_loop,default_reps&order=slug",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
clips = json.loads(urllib.request.urlopen(req).read().decode())
print(f"Total clips: {len(clips)}\n")

holds = [c for c in clips if c["step_type"] == "hold"]
reps = [c for c in clips if c["step_type"] == "reps"]

print(f"=== HOLDS ({len(holds)}) ===")
for c in holds:
    print(f"  {c['slug']} | hold={c['default_hold_seconds']}s | {c['name_en']}")

print(f"\n=== REPS ({len(reps)}) ===")
for c in reps:
    # Flag any that might sound like a hold, plank, or stretch
    flag = ""
    s = c["slug"].lower()
    if "hold" in s or "plank" in s or "stretch" in s or "pose" in s or "sit" in s:
        flag = " <<< CHECK THIS!"
    print(f"  {c['slug']} | reps_loop={c['reps_per_loop']} | {c['name_en']}{flag}")
