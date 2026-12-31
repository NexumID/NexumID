"""Corre con: python3 servidor/prueba_atencion.py  (usa un Ollama de mentira)"""
import json, os, tempfile, threading, unittest, urllib.error, urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

vistos, contesta = [], {}


class Falso(BaseHTTPRequestHandler):
    def log_message(self, *a): pass

    def salida(self, d):
        b = json.dumps(d).encode()
        self.send_response(200); self.send_header('Content-Length', str(len(b))); self.end_headers(); self.wfile.write(b)

    def do_GET(self): self.salida({'models': [{'name': 'qwen3:8b'}]})

    def do_POST(self):
        vistos.append(json.loads(self.rfile.read(int(self.headers['Content-Length']))))
        self.salida({'message': {'content': contesta['crudo'] if 'crudo' in contesta else json.dumps(contesta)}})


falso = ThreadingHTTPServer(('127.0.0.1', 0), Falso)
os.environ.update(DATOS=tempfile.mkdtemp(), CLAVE='k' * 32, OLLAMA=f'http://127.0.0.1:{falso.server_port}')
import atencion as a
serv = ThreadingHTTPServer(('127.0.0.1', 0), a.Manejador)
for s in (falso, serv):
    threading.Thread(target=s.serve_forever, daemon=True).start()

SABE = 'TV box: $34.990\nNexumID IPTV: $3.000/mes\nInstalación: $10.000\nPasos: https://photos.app.goo.gl/Ce1Rqq'


def llamar(ruta, clave='k' * 32, **q):
    r = urllib.request.Request(f'http://127.0.0.1:{serv.server_port}{ruta}', json.dumps(q).encode() if q else None, {'Authorization': 'Bearer ' + clave})
    try:
        with urllib.request.urlopen(r) as x: return x.status, json.load(x)
    except urllib.error.HTTPError as e: return e.code, json.load(e)


def modelo(accion='responder', respuesta='', motivo='', recordar='', **k):
    contesta.clear(); contesta.update(k or dict(accion=accion, respuesta=respuesta, motivo=motivo, recordar=recordar))


class Prueba(unittest.TestCase):
    def pedir(self, texto, cliente='ana'): return llamar('/responder', cliente=cliente, texto=texto, sabe=SABE)

    def test_clave(self):
        self.assertEqual(401, llamar('/estado', clave='mala')[0])
        self.assertTrue(llamar('/estado')[1]['listo'])

    def test_memoria_separada_y_confirmada(self):
        modelo(respuesta='Reinicia el equipo.', recordar='Tiene un TV Box Q96')
        r = self.pedir('mi q96 anda lento', 'uno')[1]
        self.assertEqual('responder', r['accion'])
        modelo(respuesta='Revisa el wifi.')
        self.pedir('sigue igual', 'uno')
        self.assertNotIn('Reinicia el equipo.', json.dumps(vistos[-1], ensure_ascii=False))  # no se confirmó
        llamar('/confirmar', turno=r['turno'])
        self.pedir('nada', 'uno')
        s = json.dumps(vistos[-1], ensure_ascii=False)
        self.assertIn('Reinicia el equipo.', s); self.assertIn('- Tiene un TV Box Q96', s)
        self.pedir('hola necesito ayuda', 'dos')
        s = json.dumps(vistos[-1], ensure_ascii=False)
        self.assertNotIn('- Tiene un TV Box Q96', s); self.assertNotIn('mi q96 anda lento', s)
        llamar('/olvidar', cliente='uno'); self.pedir('hola de nuevo', 'uno')
        self.assertNotIn('mi q96 anda lento', json.dumps(vistos[-1], ensure_ascii=False))

    def test_precios(self):
        for bien in ('El TV box cuesta $34.990.', 'Vale 34990 pesos', 'La IPTV sale 3 mil al mes', 'Atendemos hasta las 21:00', 'Espera 30 segundos'):
            modelo(respuesta=bien); self.assertEqual('responder', self.pedir('cuanto sale', bien)[1]['accion'], bien)
        for mal in ('Te lo dejo en $29.990', 'Son 25 lucas', 'Cuesta $500', 'Escribe al +56 9 1111 2222', 'Te doy un descuento', 'Entra a www.otra-tienda.com', 'Listo, ya activé tu cuenta', 'El envío es gratis'):
            modelo(respuesta=mal); self.assertEqual('persona', self.pedir('cuanto sale', mal)[1]['accion'], mal)

    def test_delicado_no_llega_al_modelo(self):
        n = len(vistos)
        for t in ('Ya pagué y no me activan', 'quiero la devolución', 'esto es una estafa', 'te mandé el comprobante'):
            self.assertEqual('persona', self.pedir(t, t)[1]['accion'])
        self.assertEqual(n, len(vistos))

    def test_modelo_malo_usa_menu(self):
        for c in ('no soy json', '{"accion":"otra"}', '[]', ''):
            modelo(crudo=c); self.assertEqual(503, self.pedir('ayuda', 'malo')[0])

    def test_recuerdos_sensibles_no(self):
        for t in ('Su clave es perro', 'Vive en la direccion X 123', 'Telefono 912345678', 'Tiene descuento especial'):
            self.assertEqual('', a.recuerdo_valido(t), t)

    def test_limite(self):
        modelo(respuesta='Dale.')
        r = [self.pedir('mensaje', 'pesado')[1]['accion'] for _ in range(a.POR_HORA + 1)]
        self.assertEqual(['responder', 'persona'], [r[-2], r[-1]])


unittest.main()
