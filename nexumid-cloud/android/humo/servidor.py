"""Servidor simulado con la forma de la API de Immich 4.0.1. Solo para la prueba automática."""
import email.parser, email.policy, hashlib, io, json, re, sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from PIL import Image, ImageDraw

subidos = {}
fallas = []
personas = []
carpetas = ['Proyectos']
albumes = []

def foto(i, lado):
    im = Image.new("RGB", (lado, lado * 3 // 4), ((i * 53) % 200 + 30, (i * 97) % 200 + 30, 200))
    ImageDraw.Draw(im).ellipse((lado // 4, lado // 6, lado * 3 // 4, lado * 3 // 5), fill=(240, 240, 250))
    b = io.BytesIO(); im.save(b, "JPEG"); return b.getvalue()

def activo(i):
    return {"id": f"00000000-0000-4000-8000-{i:012d}", "type": "VIDEO" if i % 7 == 3 else "IMAGE",
            "originalFileName": f"IMG_{i:04d}.jpg", "originalMimeType": "image/jpeg",
            "localDateTime": f"2026-12-{22 - i // 12:02d}T10:00:00.000Z",
            "duration": 61000 if i % 7 == 3 else None, "isFavorite": i % 9 == 0}

class M(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    def log_message(self, f, *a): print(f % a, flush=True)
    def enviar(self, cod, d, tipo="application/json"):
        b = d if isinstance(d, bytes) else json.dumps(d).encode()
        self.send_response(cod); self.send_header("Content-Type", tipo); self.send_header("Content-Length", str(len(b))); self.end_headers(); self.wfile.write(b)
    def cuerpo(self): return self.rfile.read(int(self.headers.get("Content-Length") or 0))
    def todo(self):
        c = self.cuerpo(); r = self.path.split("?")[0]; m = self.command
        if r == "/api/server/ping": return self.enviar(200, {"res": "pong"})
        if r == "/api/auth/login":
            j = json.loads(c)
            if j["password"] != "clave123": return self.enviar(401, {"message": "Incorrect email or password"})
            return self.enviar(201, {"accessToken": "T", "userId": "u1", "name": "Gerardo", "userEmail": j["email"]})
        # --- Nextcloud simulado ---
        if r == "/status.php": return self.enviar(200, {"installed": True})
        yo_url = "http://" + self.headers["Host"]
        if r == "/index.php/login/v2": return self.enviar(200, {"poll": {"token": "x", "endpoint": yo_url + "/poll"}, "login": yo_url + "/entrar"})
        if r == "/entrar": return self.enviar(200, b"<h1>Autorizar</h1>", "text/html")
        if r == "/poll": return self.enviar(200, {"server": yo_url, "loginName": "gerardo", "appPassword": "app"})
        if r.startswith(("/remote.php", "/ocs")):
            if self.headers.get("Authorization") != "Basic Z2VyYXJkbzphcHA=": return self.enviar(401, {})
            if r == "/ocs/v2.php/cloud/user": return self.enviar(200, {"ocs": {"data": {"id": "gerardo"}}})
            b = "/remote.php/dav/files/gerardo"
            if m == "MKCOL": carpetas.append(r[len(b):].strip("/")); return self.enviar(201, b"")
            if m == "PROPFIND":
                x = '<?xml version="1.0"?><d:multistatus xmlns:d="DAV:" xmlns:oc="http://owncloud.org/ns">'
                for n in [""] + [c + "/" for c in carpetas]:
                    x += f'<d:response><d:href>{b}/{n}</d:href><d:propstat><d:prop><d:resourcetype><d:collection/></d:resourcetype><oc:size>5</oc:size></d:prop></d:propstat></d:response>'
                x += f'<d:response><d:href>{b}/informe.pdf</d:href><d:propstat><d:prop><d:resourcetype/><d:getcontentlength>20480</d:getcontentlength><d:getcontenttype>application/pdf</d:getcontenttype></d:prop></d:propstat></d:response></d:multistatus>'
                return self.enviar(207, x.encode(), "application/xml")
        if self.headers.get("Authorization") != "Bearer T": return self.enviar(401, {"message": "Authentication required"})
        if r == "/api/server/version": return self.enviar(200, {"major": 4, "minor": 0, "patch": 1})
        if r == "/api/server/storage": return self.enviar(200, {"diskSizeRaw": 738000000000, "diskUseRaw": 340000000, "diskAvailableRaw": 701000000000})
        if r == "/api/assets/statistics": return self.enviar(200, {"images": 34, "videos": 6, "total": 40})
        yo = {"id": "u1", "name": "Gerardo", "email": "gerardo@nexumid.cl", "isAdmin": True, "profileImagePath": ""}
        if r == "/api/users/me": return self.enviar(200, yo)
        if r == "/api/admin/users" and m == "GET": return self.enviar(200, [yo] + personas)
        if r == "/api/admin/users":
            j = json.loads(c)
            if j["isAdmin"] or len(j["password"]) < 8: fallas.append("cuenta mal creada")
            personas.append({"id": "u2", "name": j["name"], "email": j["email"], "isAdmin": False, "profileImagePath": ""}); return self.enviar(201, personas[-1])
        if r == "/api/memories": return self.enviar(200, [{"type": "on_this_day", "data": {"year": 2024}, "assets": [activo(20), activo(21)]}])
        def album(a): return {"id": a["id"], "albumName": a["n"], "assetCount": len(a["f"]), "albumThumbnailAssetId": a["f"][0] if a["f"] else None, "albumUsers": [{"user": yo, "role": "owner"}]}
        if r == "/api/albums" and m == "GET": return self.enviar(200, [album(a) for a in albumes])
        if r == "/api/albums":
            j = json.loads(c); albumes.append({"id": f"a{len(albumes)}", "n": j["albumName"], "f": j["assetIds"]}); return self.enviar(201, album(albumes[-1]))
        x = re.match(r"/api/albums/(a\d+)(/assets)?$", r)
        if x:
            a = next(a for a in albumes if a["id"] == x[1])
            if not x[2]: albumes.remove(a); return self.enviar(204, b"")
            i = json.loads(c)["ids"][0]
            if m == "PUT" and i in a["f"]: return self.enviar(200, [{"id": i, "success": False, "error": "duplicate"}])
            a["f"].append(i) if m == "PUT" else a["f"].remove(i)
            return self.enviar(200, [{"id": i, "success": True}])
        x = re.match(r"/api/assets/([0-9a-f-]{36})$", r)
        if x and m == "GET": return self.enviar(200, {**activo(int(x[1][-12:])), "exifInfo": {"city": "Rancagua", "country": "Chile", "fileSizeInByte": 2400000, "make": "Motorola", "model": "Edge 60", "exifImageWidth": 4000, "exifImageHeight": 3000}})
        if r == "/api/search/metadata":
            f = json.loads(c)["filter"]; l = [activo(i) for i in range(40)]
            if "albumIds" in f: l = [a for a in l if a["id"] in next(b for b in albumes if b["id"] == f["albumIds"]["any"][0])["f"]]
            if "type" in f: l = [a for a in l if a["type"] == f["type"]["eq"]]
            if "isFavorite" in f: l = [a for a in l if a["isFavorite"]]
            if "originalFileName" in f: l = [a for a in l if f["originalFileName"]["like"].lower() in a["originalFileName"].lower()]
            return self.enviar(200, {"assets": {"count": len(l), "items": l, "nextCursor": None}})
        if r == "/api/assets/bulk-upload-check":
            a = json.loads(c)["assets"][0]
            return self.enviar(200, {"results": [{"id": a["id"], **({"action": "reject", "reason": "duplicate"} if a["checksum"] in subidos else {"action": "accept"})}]})
        if r == "/api/assets" and m == "POST":
            msg = email.parser.BytesParser(policy=email.policy.HTTP).parsebytes(b"Content-Type: " + self.headers["Content-Type"].encode() + b"\r\n\r\n" + c)
            p = {x.get_param("name", header="content-disposition"): x for x in msg.iter_parts()}
            datos = p["assetData"].get_payload(decode=True); sha = hashlib.sha1(datos).hexdigest()
            if sha != self.headers["x-immich-checksum"]: fallas.append("sha1 distinto")
            subidos[sha] = p["assetData"].get_filename()
            print("SUBIDO", subidos[sha], len(datos), flush=True)
            return self.enviar(201, {"id": "x", "status": "created"})
        x = re.match(r"/api/assets/[0-9a-f-]*?(\d+)/(thumbnail|original)$", r)
        if x: return self.enviar(200, foto(int(x[1]), 1200 if "preview" in self.path or x[2] == "original" else 250), "image/jpeg")
        if r == "/api/estado": return self.enviar(200, {"subidos": list(subidos.values()), "fallas": fallas})
        return self.enviar(404, {"message": "no simulado"})
    do_GET = do_POST = do_PATCH = do_PUT = do_DELETE = do_PROPFIND = do_MKCOL = todo

ThreadingHTTPServer(("0.0.0.0", int(sys.argv[1])), M).serve_forever()
