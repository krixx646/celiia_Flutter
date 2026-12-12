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

# 1. Fetch all clips
req = urllib.request.Request(
    url + "/rest/v1/exercise_clips?select=slug,name_en,step_type,is_active",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
clips = {r["slug"]: r for r in json.loads(urllib.request.urlopen(req).read())}
print(f"Total clips in exercise_clips: {len(clips)}")

# 2. Fetch all routines
req = urllib.request.Request(
    url + "/rest/v1/routines?select=id,title,is_published,is_curated,steps&order=title",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
routines = json.loads(urllib.request.urlopen(req).read())
print(f"Total routines in DB: {len(routines)}\n")

for r in routines:
    steps = r.get("steps") or []
    print(f"=== Routine: '{r['title']}' (id: {r['id']}, published: {r.get('is_published')}) ===")
    for s in steps:
        title = s.get("title")
        slug = s.get("exerciseSlug") or s.get("exercise_slug")
        dur = s.get("durationSeconds") or s.get("duration_seconds")
        reps = s.get("reps")
        matched = slug in clips if slug else False
        print(f"   Step: '{title}' | slug: {slug} | reps: {reps} | dur: {dur}s | clip_matched: {matched}")
    print()
