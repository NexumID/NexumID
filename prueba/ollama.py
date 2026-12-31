import json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
class M(BaseHTTPRequestHandler):
    def log_message(self,*a): pass
    def do_GET(self): self.send_response(200); self.end_headers(); self.wfile.write(json.dumps({'models':[{'name':'qwen2.5:7b'}]}).encode())
    def do_POST(self):
        self.rfile.read(int(self.headers['Content-Length'])); self.send_response(200); self.end_headers()
        self.wfile.write(json.dumps({'message':{'content':json.dumps({'accion':'responder','respuesta':'Hola, ¿tiene instalada nuestra tienda en el equipo?','motivo':'','recordar':''})}}).encode())
ThreadingHTTPServer(('',11434),M).serve_forever()
