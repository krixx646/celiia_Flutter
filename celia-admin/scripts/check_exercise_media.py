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
    url + "/rest/v1/exercise_media?select=exercise_name,gif_url&limit=10",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
try:
    data = json.loads(urllib.request.urlopen(req).read().decode())
    print(f"exercise_media table exists! Samples: {len(data)}")
    for d in data[:5]:
        print(f"  {d['exercise_name']}: {d.get('gif_url')}")
except Exception as e:
    print(f"Error checking exercise_media: {e}")
