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
    url + "/rest/v1/routines?select=id,title,steps&id=eq.5192a0a5-c5a2-4213-8ec5-d123c7ed73a2",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
res = json.loads(urllib.request.urlopen(req).read().decode())[0]
print("Strength Builder steps:")
for s in res.get("steps", []):
    print(" ", s)
