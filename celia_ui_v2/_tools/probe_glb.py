import struct, json, os
os.chdir(r"C:\Users\ADMIN\Desktop\celia_IOS")
for p in ["android/app/src/main/assets/avatars/Celia_filament.glb",
          "assets/avatars/Celia.vrm"]:
    d = open(p, 'rb').read()
    magic, ver, ln = struct.unpack('<4sII', d[:12])
    off, chunks = 12, []
    while off < ln:
        clen, ctype = struct.unpack('<I4s', d[off:off+8])
        chunks.append((ctype, off+8, clen))
        off += 8 + clen
    j = None
    for ctype, o, l in chunks:
        if ctype == b'JSON':
            j = json.loads(d[o:o+l].decode('utf-8'))
    print("==", p)
    print("   glTF", ver, "bytes", ln, "chunks", [c[0].decode() for c in chunks])
    print("   extensionsUsed:", j.get('extensionsUsed'))
    print("   meshes", len(j.get('meshes', [])), "| materials", len(j.get('materials', [])),
          "| images", len(j.get('images', [])), "| nodes", len(j.get('nodes', [])),
          "| animations", len(j.get('animations', [])))
    if j.get('images'):
        print("   image mimes:", sorted({i.get('mimeType', '?') for i in j['images']}))
    for i, m in enumerate(j.get('materials', [])[:4]):
        print(f"   mat{i}:", m.get('name'), "| ext:", list(m.get('extensions', {}).keys()),
              "| pbr:", list(m.get('pbrMetallicRoughness', {}).keys()))
    print("   node names:", [n.get('name') for n in j.get('nodes', [])][:14])
