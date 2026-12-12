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
    url + "/rest/v1/",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
res = urllib.request.urlopen(req).read().decode()
schema = json.loads(res)
print("exercise_media properties:", schema.get("definitions", {}).get("exercise_media", {}).get("properties", {}).keys())

req2 = urllib.request.Request(
    url + "/rest/v1/exercise_media?select=*&limit=5",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
data = json.loads(urllib.request.urlopen(req2).read().decode())
print(f"Sample count: {len(data)}")
for d in data:
    print(d)
