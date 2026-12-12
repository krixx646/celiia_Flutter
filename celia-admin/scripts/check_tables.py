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
print("Definitions in OpenAPI schema:")
for k in schema.get("definitions", {}).keys():
    if "exercise" in k.lower() or "routine" in k.lower() or "clip" in k.lower():
        print(f"  {k}")
