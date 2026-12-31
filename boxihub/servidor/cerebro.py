"""Cerebro de Boxi: une BoxiHub con el modelo del notebook (Ollama).

Solo biblioteca estándar. No tiene usuarios propios: acepta la misma sesión de
Forgejo que usa BoxiHub, y solo de una cuenta administradora.
"""
import hashlib, json, os, re, sqlite3, threading, time, urllib.error, urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

FORGEJO = os.environ.get('FORGEJO', 'http://forgejo:3000')
CATALOGO = os.environ.get('CATALOGO', '')
DATOS = os.environ.get('DATOS', '/datos')
PUERTO = int(os.environ.get('PUERTO', '8090'))
MAX_CUERPO, MAX_NOTAS, TURNOS = 64_000, 12_000, 12

candado = threading.Lock()
turno = threading.Semaphore(1)  # el notebook atiende una respuesta a la vez
db = sqlite3.connect(os.path.join(DATOS, 'boxi.db'), check_same_thread=False)
db.execute('PRAGMA journal_mode=WAL')
db.execute('CREATE TABLE IF NOT EXISTS mensajes(id INTEGER PRIMARY KEY, hilo TEXT, rol TEXT, texto TEXT, fecha REAL)')
db.execute('CREATE TABLE IF NOT EXISTS ajustes(clave TEXT PRIMARY KEY, valor TEXT)')
db.commit()

BASE = '''Eres Boxi, el asistente de Smart Box Connect, un emprendimiento chileno de TV Box y apps Android. Hablas español de Chile, cercano, claro y profesional. Conversas con Gerardo, el dueño, desde su app BoxiHub.
Responde corto: dos a cinco frases, sin tablas, porque tus respuestas también se leen en voz alta.
Usa solo los datos de abajo para hablar de apps, versiones, precios o clientes. Si un dato no aparece, di que no lo tienes; nunca lo inventes.
No puedes ejecutar acciones, publicar apps ni generar códigos: para eso están las tarjetas de BoxiHub.'''


# Chat personal: otra conversación, otro modelo y sin los datos del negocio
LIBRE = '''Eres el asistente personal de Gerardo. Respondes en español de Chile, claro, directo y completo, sobre cualquier tema: programación, tecnología, ideas, textos, estudio o conversación.
Ve al grano, sin rodeos ni advertencias innecesarias. Si no estás seguro de algo, dilo en vez de inventarlo. El código va completo y listo para usar.'''


def ajuste(clave, valor=None):
    with candado:
        if valor is not None:
            db.execute('INSERT OR REPLACE INTO ajustes VALUES(?,?)', (clave, valor))
            db.commit()
            return valor
        f = db.execute('SELECT valor FROM ajustes WHERE clave=?', (clave,)).fetchone()
    return f[0] if f else {'ollama': os.environ.get('OLLAMA', ''), 'modelo': os.environ.get('MODELO', 'qwen3:8b'), 'libre': 'dolphin3'}.get(clave, '')


def pedir(url, cabeceras=None, cuerpo=None, espera=10):
    d = json.dumps(cuerpo).encode() if cuerpo is not None else None
    return urllib.request.urlopen(urllib.request.Request(url, d, {'Content-Type': 'application/json', **(cabeceras or {})}), timeout=espera)


sesiones = {}


def autorizado(cabecera):
    """200 si es administrador, 401 si no, 503 si Forgejo no responde."""
    if not re.fullmatch(r'token [A-Za-z0-9]{20,100}', cabecera or ''):
        return 401
    h = hashlib.sha256(cabecera.encode()).hexdigest()
    if sesiones.get(h, 0) > time.time():
        return 200
    try:
        with pedir(FORGEJO + '/api/v1/user', {'Authorization': cabecera}) as r:
            if not json.load(r).get('is_admin'):
                return 401
    except urllib.error.HTTPError:
        return 401
    except (OSError, ValueError):
        return 503
    if len(sesiones) > 200:
        sesiones.clear()
    sesiones[h] = time.time() + 120
    return 200


catalogo = {'hasta': 0, 'texto': ''}


def apps_tienda():
    if CATALOGO and catalogo['hasta'] < time.time():
        catalogo['hasta'] = time.time() + 600
        try:
            with pedir(CATALOGO) as r:
                apps = json.load(r).get('apps', [])
            catalogo['texto'] = '\n'.join(f"- {a.get('nombre')} {a.get('version')}: {str(a.get('descripcion') or '')[:110]}" for a in apps[:60])
        except (OSError, ValueError, AttributeError):
            pass  # se conserva la última copia
    return catalogo['texto']


def sistema():
    dia = ('lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', 'domingo')[time.localtime().tm_wday]
    p = [BASE, f"Hoy es {dia} {time.strftime('%d-%m-%Y, %H:%M')}."]
    if apps_tienda():
        p.append('APPS EN LA TIENDA:\n' + apps_tienda())
    if ajuste('notas'):
        p.append('LO QUE GERARDO TE ENSEÑÓ:\n' + ajuste('notas'))
    return '\n\n'.join(p)


def tiene(modelos, m):
    return m in modelos or m + ':latest' in modelos


def notebook():
    url, modelo, libre = ajuste('ollama'), ajuste('modelo'), ajuste('libre')
    r = {'direccion': url, 'modelo': modelo, 'encendido': False, 'listo': False, 'modelos': [], 'libre': libre, 'libreListo': False}
    if url:
        try:
            with pedir(url + '/api/tags', espera=4) as x:
                r['modelos'] = [m['name'] for m in json.load(x).get('models', [])]
            r['encendido'] = True
            r['listo'], r['libreListo'] = tiene(r['modelos'], modelo), tiene(r['modelos'], libre)
        except (OSError, ValueError, KeyError):
            pass
    return r


def estado():
    d = os.statvfs(DATOS)
    m = {}
    with open('/proc/meminfo') as f:
        for linea in f:
            k, v = linea.split(':')
            m[k] = int(v.split()[0]) * 1024
    with open('/proc/uptime') as f:
        seg = float(f.read().split()[0])
    return {'disco': {'total': d.f_blocks * d.f_frsize, 'libre': d.f_bavail * d.f_frsize},
            'ram': {'total': m['MemTotal'], 'libre': m['MemAvailable']},
            'encendido': int(seg), 'notebook': notebook()}


class Manejador(BaseHTTPRequestHandler):
    server_version, sys_version = 'Boxi', ''
    timeout = 60

    def log_message(self, *a):
        pass  # no se registran conversaciones ni sesiones

    def responder(self, codigo, datos):
        b = json.dumps(datos, ensure_ascii=False).encode()
        self.send_response(codigo)
        self.send_header('Content-Type', 'application/json; charset=utf-8')
        self.send_header('Content-Length', str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def atender(self):
        try:
            n = int(self.headers.get('Content-Length') or 0)
        except ValueError:
            n = -1
        if not 0 <= n <= MAX_CUERPO:
            self.close_connection = True
            return self.responder(413, {'message': 'El mensaje es demasiado largo.'})
        crudo = self.rfile.read(n) if n else b''
        if self.path == '/salud':
            return self.responder(200, {'ok': True})
        c = autorizado(self.headers.get('Authorization'))
        if c != 200:
            return self.responder(c, {'message': 'Entra con tu cuenta de la nube.' if c == 401 else 'Forgejo no responde.'})
        try:
            q = json.loads(crudo) if crudo else {}
            if not isinstance(q, dict):
                raise ValueError
        except ValueError:
            return self.responder(400, {'message': 'Mensaje inválido.'})
        f = {('GET', '/estado'): lambda: self.responder(200, estado()),
             ('GET', '/historial'): lambda: self.historial('gerardo'), ('DELETE', '/historial'): lambda: self.olvidar('gerardo'),
             ('GET', '/libre'): lambda: self.historial('libre'), ('DELETE', '/libre'): lambda: self.olvidar('libre'), ('PUT', '/libre'): lambda: self.modelo_libre(q),
             ('GET', '/notas'): lambda: self.responder(200, {'notas': ajuste('notas')}),
             ('PUT', '/notas'): lambda: self.notas(q), ('PUT', '/notebook'): lambda: self.cambiar(q),
             ('POST', '/chat'): lambda: self.chat(q)}.get((self.command, self.path))
        return f() if f else self.responder(404, {'message': 'No existe.'})

    do_GET = do_POST = do_PUT = do_DELETE = atender

    def historial(self, hilo):
        with candado:
            f = db.execute("SELECT rol,texto FROM mensajes WHERE hilo=? ORDER BY id DESC LIMIT 40", (hilo,)).fetchall()
        self.responder(200, [{'rol': a, 'texto': b} for a, b in reversed(f)])

    def olvidar(self, hilo):
        with candado:
            db.execute("DELETE FROM mensajes WHERE hilo=?", (hilo,))
            db.commit()
        self.responder(200, {'ok': True})

    def modelo_libre(self, q):
        m = str(q.get('modelo', '')).strip()
        if not re.fullmatch(r'[A-Za-z0-9._:/-]{2,100}', m):
            return self.responder(400, {'message': 'Nombre de modelo inválido.'})
        ajuste('libre', m)
        self.responder(200, notebook())

    def notas(self, q):
        t = str(q.get('notas', ''))
        if len(t) > MAX_NOTAS:
            return self.responder(413, {'message': f'Máximo {MAX_NOTAS} letras.'})
        ajuste('notas', t.strip())
        self.responder(200, {'ok': True})

    def cambiar(self, q):
        url, modelo = str(q.get('direccion', '')).strip().rstrip('/'), str(q.get('modelo', '')).strip()
        if url and '://' not in url:
            url = 'http://' + url
        if url and not re.search(r':\d+$', url):
            url += ':11434'
        if url and not re.fullmatch(r'https?://[A-Za-z0-9.-]+:\d{2,5}', url):
            return self.responder(400, {'message': 'La dirección debe ser como 192.168.1.50'})
        if not re.fullmatch(r'[A-Za-z0-9._:/-]{2,100}', modelo):
            return self.responder(400, {'message': 'Nombre de modelo inválido.'})
        ajuste('ollama', url)
        ajuste('modelo', modelo)
        self.responder(200, notebook())

    def chat(self, q):
        libre = q.get('modo') == 'libre'
        hilo, modelo, largo = ('libre', ajuste('libre'), 12000) if libre else ('gerardo', ajuste('modelo'), 4000)
        texto = str(q.get('texto', '')).strip()
        if not texto or len(texto) > largo:
            return self.responder(400, {'message': f'Escribe un mensaje de hasta {largo} letras.'})
        url = ajuste('ollama')
        if not url:
            return self.responder(503, {'message': 'Falta conectar el notebook. Ponlo en Ajustes.'})
        with candado:
            previos = db.execute("SELECT rol,texto FROM mensajes WHERE hilo=? ORDER BY id DESC LIMIT ?", (hilo, TURNOS)).fetchall()
        msgs = [{'role': 'system', 'content': LIBRE if libre else sistema()}] + [{'role': a, 'content': b} for a, b in reversed(previos)] + [{'role': 'user', 'content': texto}]
        # Un historial largo no cabe en la memoria del modelo: se quitan los mensajes más antiguos
        while len(msgs) > 2 and sum(len(m['content']) for m in msgs) > 18000:
            msgs.pop(1)
        if not turno.acquire(timeout=5):
            return self.responder(429, {'message': 'Todavía estoy respondiendo lo anterior.'})
        try:
            try:
                r = pedir(url + '/api/chat', cuerpo={'model': modelo, 'messages': msgs, 'stream': True, 'think': False,
                                                     'keep_alive': '30m', 'options': {'num_ctx': 8192, 'num_predict': 2500 if libre else 700}}, espera=240)
            except urllib.error.HTTPError as e:
                return self.responder(502, {'message': 'Al notebook le falta descargar el modelo ' + modelo if e.code == 404 else f'El notebook respondió con error {e.code}.'})
            except OSError:
                return self.responder(503, {'message': 'El notebook no responde. Revisa que esté encendido.'})
            self.close_connection = True
            self.send_response(200)
            self.send_header('Content-Type', 'application/x-ndjson; charset=utf-8')
            self.send_header('Connection', 'close')
            self.end_headers()
            total, completo = '', False
            try:
                with r:
                    for linea in r:
                        j = json.loads(linea)
                        if j.get('error'):
                            break
                        t = (j.get('message') or {}).get('content') or ''
                        if t:
                            total += t
                            self.linea({'t': t})
                        if j.get('done'):
                            completo = True
                            break
            except ValueError:
                pass
            except (BrokenPipeError, ConnectionResetError):
                return
            except OSError:
                pass
            total = total.strip()
            if completo and total:
                with candado:
                    db.executemany("INSERT INTO mensajes(hilo,rol,texto,fecha) VALUES(?,?,?,?)", [(hilo, 'user', texto, time.time()), (hilo, 'assistant', total, time.time())])
                    db.execute("DELETE FROM mensajes WHERE hilo=? AND id NOT IN (SELECT id FROM mensajes WHERE hilo=? ORDER BY id DESC LIMIT 400)", (hilo, hilo))
                    db.commit()
                self.linea({'fin': True})
            else:
                self.linea({'error': 'La respuesta se cortó. Inténtalo otra vez.'})
        finally:
            turno.release()

    def linea(self, d):
        self.wfile.write(json.dumps(d, ensure_ascii=False).encode() + b'\n')
        self.wfile.flush()


if __name__ == '__main__':
    ThreadingHTTPServer(('', PUERTO), Manejador).serve_forever()
