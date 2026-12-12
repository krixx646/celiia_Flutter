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
    url + "/rest/v1/exercise_clips?select=slug,name_en",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
clips = {r["slug"]: r["name_en"] for r in json.loads(urllib.request.urlopen(req).read().decode())}

print("Looking for jog, dip, burpee, knee, arm circle...")
for s, n in clips.items():
    if any(k in s for k in ["jog", "dip", "burpee", "knee", "circle", "jump", "warm"]):
        print(f"  {s}: {n}")
