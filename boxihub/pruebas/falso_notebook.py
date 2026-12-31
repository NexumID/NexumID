"""Ollama de mentira para las pruebas: repite el último mensaje."""
import json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


class M(BaseHTTPRequestHandler):
    def log_message(self, *a): pass

    def do_GET(self):
        self.send_response(200); self.end_headers()
        self.wfile.write(json.dumps({'models': [{'name': 'qwen3:8b'}, {'name': 'dolphin3:latest'}]}).encode())

    def do_POST(self):
        q = json.loads(self.rfile.read(int(self.headers['Content-Length'])))
        assert q['messages'][0]['role'] == 'system' and q['think'] is False
        assert q['model'].startswith('dolphin3') == ('asistente personal' in q['messages'][0]['content'])
        u = q['messages'][-1]['content']
        self.send_response(200); self.end_headers()
        for t in ('Hola, ', 'recibí: ', u, f" (memoria {len(q['messages']) - 2})"):
            self.wfile.write(json.dumps({'message': {'content': t}, 'done': False}).encode() + b'\n')
        self.wfile.write(b'{"message":{"content":""},"done":true}\n')


ThreadingHTTPServer(('', 11434), M).serve_forever()
