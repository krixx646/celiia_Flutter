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
    url + "/rest/v1/routines?select=id,title,steps&id=eq.a59bd09f-0e83-4f4d-89c0-f3050873ec3d",
    headers={"apikey": key, "Authorization": f"Bearer {key}"},
)
routine = json.loads(urllib.request.urlopen(req).read().decode())[0]
print("Morning Energizer steps:")
for s in routine.get("steps", []):
    print(" ", s)
