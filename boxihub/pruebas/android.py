"""Maneja BoxiHub en el emulador como lo haría una persona, contra Forgejo y el cerebro reales."""
import atexit, base64, hashlib, json, os, subprocess, sys, time, urllib.request
import websocket

APK, IP, CLAVE, NUEVA = sys.argv[1], sys.argv[2], os.environ['CLAVE'], sys.argv[3]
PAQ = 'cl.nexumid.boxihub'
os.makedirs('capturas', exist_ok=True)


def adb(*a):
    return subprocess.run(['adb', *a], check=True, capture_output=True, text=True, timeout=60).stdout


def reabrir():
    adb('shell', 'am', 'force-stop', PAQ); time.sleep(2)
    adb('shell', 'am', 'start', '-W', '-n', f'{PAQ}/.Principal'); time.sleep(3)


class Pagina:
    """Conexión de depuración con una de las páginas de la app."""
    def __init__(self, contiene):
        self.contiene = contiene
        self.conectar()

    def conectar(self):
        contiene = self.contiene
        for k in range(40):
            if k == 20 and 'boxihub.invalid' in contiene:  # el emulador a veces ignora la orden de abrir
                print('  (abro otra vez)', flush=True); subprocess.run(['adb', 'shell', 'am', 'start', '-n', f'{PAQ}/.Principal'], capture_output=True)
            try:
                pid = adb('shell', 'pidof', PAQ).strip()
                adb('forward', 'tcp:9222', f'localabstract:webview_devtools_remote_{pid}')
                for t in json.load(urllib.request.urlopen('http://127.0.0.1:9222/json', timeout=5)):
                    if contiene in t['url'] or contiene == t['title']:
                        self.ws = websocket.create_connection(t['webSocketDebuggerUrl'], timeout=15, suppress_origin=True)
                        self.n = 0
                        return
            except (OSError, subprocess.SubprocessError):
                pass
            time.sleep(1)
        foto('falla')
        try:
            print([(t['url'][:80], t['title']) for t in json.load(urllib.request.urlopen('http://127.0.0.1:9222/json', timeout=5))])
        except OSError:
            pass
        raise SystemExit(f'No apareció la página {contiene}')

    def js(self, e, intentos=3):
        try:
            return self.evaluar(e)
        except (websocket.WebSocketException, OSError) as x:
            # La conexión puede engancharse justo cuando la página está cambiando
            print('  (reconecto:', type(x).__name__ + ')', flush=True)
            foto('reconexion')
            if not intentos:
                raise SystemExit('La página no responde')
            self.conectar()
            return self.js(e, intentos - 1)

    def evaluar(self, e):
        self.n += 1
        self.ws.send(json.dumps({'id': self.n, 'method': 'Runtime.evaluate', 'params': {'expression': e, 'returnByValue': True, 'awaitPromise': True, 'userGesture': True}}))
        while True:
            r = json.loads(self.ws.recv())
            if r.get('id') == self.n:
                if 'exceptionDetails' in r['result']:
                    raise SystemExit(f"Error en la página: {e[:90]} -> {r['result']['exceptionDetails']}")
                return r['result']['result'].get('value')

    def espera(self, e, que, seg=60):
        fin = time.time() + seg
        while time.time() < fin:
            if self.js(f'!!({e})'):
                print('  bien:', que, flush=True)
                return
            time.sleep(.5)
        foto('falla')
        raise SystemExit(f"FALLÓ: {que}. Aviso en pantalla: {self.js('document.getElementById(`av`)?.textContent')}")


def foto(n):
    with open(f'capturas/{n}.png', 'wb') as f:
        try:
            f.write(subprocess.run(['adb', 'exec-out', 'screencap', '-p'], capture_output=True, timeout=30).stdout)
        except subprocess.TimeoutExpired:
            print('  (sin captura)', flush=True)


@atexit.register
def registro():
    r = subprocess.run(['adb', 'logcat', '-d', '-v', 'brief'], capture_output=True, text=True, errors='replace', timeout=30).stdout
    print('\n'.join([x for x in r.splitlines() if 'I/chromium' in x or 'E/' in x and ('AndroidRuntime' in x or 'boxihub' in x)][-30:]))


def forgejo(ruta):
    a = base64.b64encode(f'gerardo:{CLAVE}'.encode()).decode()
    u = ruta if ruta.startswith('http') else 'http://127.0.0.1:3000/api/v1' + ruta
    return urllib.request.urlopen(urllib.request.Request(u, headers={'Authorization': 'Basic ' + a}), timeout=60).read()


adb('shell', 'wm', 'size', '720x1600'); adb('shell', 'wm', 'density', '290')  # menos carga para el emulador
adb('shell', 'settings', 'put', 'secure', 'immersive_mode_confirmations', 'confirmed')
adb('shell', 'settings', 'put', 'global', 'hide_error_dialogs', '1')
adb('install', '-r', APK)
adb('shell', 'pm', 'grant', PAQ, 'android.permission.POST_NOTIFICATIONS')
adb('shell', 'am', 'start', '-W', '-n', f'{PAQ}/.Principal')
p = Pagina('boxihub.invalid')
p.espera("document.querySelectorAll('[data-ab]').length==10", 'el inicio muestra las 10 tarjetas')
time.sleep(2); foto('1-inicio-sin-nube')

print('Conectar la nube')
clic = lambda s: p.js(f"document.querySelector({json.dumps(s)}).click()")
pon = lambda i, v: p.js(f"document.getElementById('{i}').value={json.dumps(v)}")
clic('[data-ir=nube]'); clic('[data-en]')
pon('su', 'http://8.8.8.8:3000'); pon('us', 'gerardo'); pon('cl', CLAVE); clic('#en')
p.espera("document.getElementById('av').textContent.includes('https')", 'no manda la contraseña por http hacia internet')
pon('su', '10.0.2.2:8090'); pon('cl', 'incorrecta-123'); clic('#en')
p.espera("document.getElementById('av').textContent.includes('incorrectos')", 'avisa la contraseña incorrecta')
pon('cl', CLAVE); clic('#en')
p.espera("document.querySelector('#s-forgejo .si')", 'sesión real con Forgejo')
p.espera("JSON.parse(Android.estado()).url=='http://10.0.2.2:3000'", 'corrige sola la dirección de otro servicio')
p.espera("document.getElementById('eq').textContent.includes('libres de')", 'disco y memoria del servidor')

print('Cerebro de Boxi')
clic('[data-ir=ajustes]'); clic('#a3')
p.espera("document.getElementById('nd')", 'ajustes del notebook')
pon('nd', IP); clic('#ns')
p.espera("document.getElementById('av').textContent.includes('cerebro')", 'notebook conectado')
clic('[data-ir=boxi]')
p.espera("document.querySelectorAll('.m').length==1", 'saludo de Boxi')
pon('tx', 'prueba número siete'); clic('#ev')
p.espera("[...document.querySelectorAll('.m')].pop().textContent.includes('recibí: prueba número siete')", 'respuesta completa de Boxi')
time.sleep(1); foto('2-boxi')
clic('#m2')
p.espera("document.querySelectorAll('.m').length==1&&document.querySelector('.m').textContent.includes('IA personal')", 'Mi IA parte con su propia conversación')
pon('tx', 'pregunta libre'); clic('#ev')
p.espera("[...document.querySelectorAll('.m')].pop().textContent.includes('recibí: pregunta libre (memoria 0)')", 'Mi IA responde sin mezclarse con Boxi')
clic('#mx'); p.espera("document.getElementById('ml')", 'opciones de Mi IA'); clic('#ml')
p.espera("document.querySelector('[data-mo^=dolphin3]')", 'lista los modelos del notebook'); time.sleep(1); foto('2-mi-ia')
clic('[data-mo^=dolphin3]'); time.sleep(2); clic('#m1')
p.espera("[...document.querySelectorAll('.m')].some(m=>m.textContent.includes('prueba número siete'))&&!document.getElementById('ms').textContent.includes('pregunta libre')", 'Boxi conserva la suya')

print('Subir un APK')
adb('push', APK, '/data/local/tmp/muestra.apk'); adb('shell', 'chmod', '644', '/data/local/tmp/muestra.apk')
compartir = lambda: adb('shell', 'am', 'start', '-a', 'android.intent.action.SEND', '-t', 'application/vnd.android.package-archive',
                        '--eu', 'android.intent.extra.STREAM', 'file:///data/local/tmp/muestra.apk', '-n', f'{PAQ}/.Principal')
compartir()
p.espera("document.getElementById('ok')&&document.getElementById('ho').textContent.includes('cl.nexumid.boxihub')", 'lee nombre, versión y paquete')
time.sleep(1); foto('3-subir'); clic('#ok')
p.espera("document.querySelector('[data-b]')", 'versión guardada y visible', 120)
time.sleep(1); foto('4-app')
repo = json.loads(forgejo('/user/repos'))[0]
rel = json.loads(forgejo(f"/repos/{repo['full_name']}/releases"))[0]
baja = forgejo('http://127.0.0.1:3000/' + rel['assets'][0]['browser_download_url'].split('/', 3)[3])
assert hashlib.sha256(baja).digest() == hashlib.sha256(open(APK, 'rb').read()).digest(), 'El APK guardado no es idéntico'
assert repo['private'], 'El proyecto debía ser privado'
print('  bien: el APK en la nube es idéntico al original')
compartir()
p.espera("document.getElementById('ok')&&document.getElementById('ho').classList.contains('on')", 'reconoce la app existente')
clic('#ok')
p.espera("document.getElementById('av').textContent.includes('ya está subida')", 'no repite la misma versión')

print('Respaldo de GitHub')
clic('[data-ir=nube]'); clic('[data-ir=respaldos]')
p.espera("document.getElementById('cg')", 'pantalla de respaldos')
G = 'https://github.com/octocat/'
lista = json.dumps([{'n': 'git-consortium', 'url': G + 'git-consortium', 'kb': 2}, {'n': 'Hello-World', 'url': G + 'Hello-World', 'kb': 1},
                    {'n': 'no-existe', 'url': G + 'no-existe-7391', 'kb': 3}, {'n': 'privado', 'url': G + 'privado', 'kb': 4, 'p': True}])
assert p.js("Android.copiar(JSON.stringify([{n:'x',url:'https://example.com/a/b',kb:1}]),'')"), 'Aceptó un sitio que no es GitHub'
assert p.js(f"Android.copiar({json.dumps(lista)},'')") == '', 'No partió la copia'
adb('shell', 'input', 'keyevent', '3')  # con BoxiHub en segundo plano
print('  con la app en segundo plano:', 'CopiaService' in adb('shell', 'dumpsys', 'activity', 'services', PAQ))
for _ in range(90):
    c = {r['name'] for r in json.loads(forgejo('/user/repos')) if r['mirror'] and not r['empty']}
    if c >= {'Hello-World', 'git-consortium'}: break
    time.sleep(1)
assert c >= {'Hello-World', 'git-consortium'}, f'Solo se copió {c}'
print('  bien: copia automática de dos proyectos de GitHub, de fondo')
p.espera("JSON.parse(Android.copias()).fin", 'la copia termina sola', 120)
print('  ', p.js('Android.copias()'), flush=True)
adb('shell', 'am', 'start', '-W', '-n', f'{PAQ}/.Principal')
p.espera("(x=>x[0].e=='ok'&&x[1].e=='ok'&&x[2].e=='mal'&&x[3].d.includes('clave'))(JSON.parse(Android.copias()).l)", 'cuenta bien lo copiado y lo que falló')
p.espera("document.querySelectorAll('[data-s]').length==2&&document.getElementById('k1')", 'la pantalla muestra los respaldos y ofrece repetir')
time.sleep(1); foto('5-respaldos')
clic('#k1')
p.espera("(k=>k.fin&&k.l.length==2&&(k.l[0].re||k.l[0].d.includes('no lo encontró')))(JSON.parse(Android.copias()))", 'repite solo los que faltan, y no espera para siempre una copia cortada', 120)
p.espera("document.getElementById('k1')", 'ofrece repetir otra vez')
clic('#k1')
p.espera("(k=>k.fin&&k.l[0].d.includes('no lo encontró'))(JSON.parse(Android.copias()))", 'al repetir limpia lo vacío y dice el motivo', 120)
assert 'no-existe' not in [r['name'] for r in json.loads(forgejo('/user/repos'))], 'Quedó un respaldo vacío'
p.espera("document.getElementById('k2')", 'se puede ocultar')
clic('#k2')

print('Paneles')
p.js("Android.panel('iptv','NexumID IPTV','')")
q = Pagina('NexumID · Panel SBC')
q.espera("document.getElementById('token')", 'panel de NexumID IPTV')
q.js("NxPrivate.putToken('claveDePruebaSinValor123')")
time.sleep(1); foto('5-iptv')
adb('shell', 'input', 'keyevent', '4'); time.sleep(1.5); foto('6-confirmar')
p.js("Android.panel('launcher','Launcher','')")
q = Pagina('Launcher · BoxiHub')
# El emulador a veces pierde la red un momento: se toca «Reintentar», como haría una persona
time.sleep(5)
for k in range(5):
    if not q.js("document.getElementById('li').textContent.includes('No llego')"): break
    r = subprocess.run(['adb', 'shell', 'ping', '-c', '1', '-W', '3', 'api.github.com'], capture_output=True, text=True); print('  sin red en el panel; ping:', r.returncode, (r.stdout + r.stderr)[:120].replace('\n', ' '), flush=True)
    if k: adb('shell', 'svc', 'wifi', 'disable'); time.sleep(4); adb('shell', 'svc', 'wifi', 'enable'); time.sleep(8)
    q.js("document.getElementById('re')?.click()"); time.sleep(6)
q.espera("(t=>{if(t.includes('No llego'))document.getElementById('re')?.click();return document.querySelectorAll('#fo button').length==0&&(t.includes('venció')||t.includes('permiso'))})(document.getElementById('li').textContent)", 'panel del launcher llega a GitHub y avisa si la clave no sirve', 150)
q.js("fetch('https://example.com/').then(r=>r.text()).then(t=>window.fuera=t,()=>window.fuera='')")
q.espera("window.fuera===''", 'el panel del launcher no habla con otros sitios')
q.js("C={avisos:[{id:'a',titulo:'Aviso de prueba',texto:'Solo en pantalla'}],fondo:{modo:'auto'}};pinta()")
q.espera("[...document.querySelectorAll('#fo img')].length==8 && [...document.querySelectorAll('#fo img')].every(i=>i.naturalWidth==480)", 'se ven los ocho fondos')
time.sleep(1); foto('6-launcher')
for cual, ruta, llave in (('codigos-tienda', '/tienda-panel/', 'sbc-tienda-cfg'), ('codigos', '/codigos/', 'sbc-dlcodes-cfg')):
    p.js(f"Android.panel('{cual}','Panel','')")
    q = Pagina('nexumid.cl' + ruta)
    q.espera(f"(localStorage.getItem('{llave}')||'').includes('claveDePruebaSinValor123')", f'{ruta} abre con la clave puesta')
    if cual == 'codigos-tienda':
        q.espera("document.getElementById('tCods').getAttribute('aria-selected')=='true'", 'directo en los códigos de acceso')
    time.sleep(1); foto('7-' + cual)

p.js("Android.panel('tecnico','SBC Técnico','')")
q = Pagina('sbc-soporte.nexumid-familia.workers.dev')
q.espera("document.title.includes('Soporte remoto')&&document.querySelector('input[type=password]')", 'SBC Técnico pide su clave')
q.espera("typeof NxPrivate=='undefined'&&typeof NxApp=='undefined'&&!JSON.stringify(localStorage).includes('claveDePrueba')", 'sin acceso a la clave de GitHub')
q.js("localStorage.setItem('marca','sigue')")
time.sleep(6); foto('7-tecnico')

print('Actualizar encima')
p.js("Android.guardar('ocultos','[\"apps\"]')")
time.sleep(1)
antes = adb('shell', 'dumpsys', 'package', PAQ)
adb('install', '-r', NUEVA)
ahora = adb('shell', 'dumpsys', 'package', PAQ)
v = lambda t: next(x for x in t.split() if x.startswith('versionCode='))
assert v(antes) != v(ahora), 'No cambió la versión'
print('  bien:', v(antes), '->', v(ahora))
adb('shell', 'am', 'start', '-W', '-n', f'{PAQ}/.Principal')
p = Pagina('boxihub.invalid')
p.espera("JSON.parse(Android.estado()).github===true||!!JSON.parse(Android.estado()).github", 'sigue la clave de GitHub')
p.espera("document.querySelectorAll('[data-ab]').length==9", 'sigue lo que ocultaste en el inicio')
p.espera("document.getElementById('es')?.textContent.includes('Nube encendida')", 'la sesión sigue guardada')
p.espera("[...document.querySelectorAll('h2')].map(x=>x.textContent).join()=='Clientes,Códigos'", 'el inicio ya no trae Listas')
time.sleep(2); foto('8-inicio')
p.js("Android.panel('tecnico','SBC Técnico','')")
q = Pagina('sbc-soporte.nexumid-familia.workers.dev')
q.espera("document.title.includes('Soporte remoto')&&localStorage.getItem('marca')=='sigue'", 'SBC Técnico recuerda su clave')

print('Desde fuera de casa')
reabrir()
p = Pagina('boxihub.invalid')
FUERA = subprocess.run(['docker', 'exec', 'nodo', 'tailscale', 'ip', '-4'], check=True, capture_output=True, text=True).stdout.strip()
assert FUERA.startswith('100.'), FUERA
red = lambda: json.loads(p.js('Android.red()'))
p.js("Android.guardar('control','http://10.0.2.2:8085')")
def entrar_fuera():
    clic('[data-ir=ajustes]'); clic('#a1')
    if p.js("!!document.getElementById('ca')"): clic('#ca')
    pon('su', FUERA + ':3000'); pon('us', 'gerardo'); pon('cl', CLAVE)
entrar_fuera(); clic('#en')
p.espera("document.getElementById('av').textContent.includes('No llego')", 'sin la conexión integrada no llega y lo dice', 40)
clic('#fu')
p.espera("document.getElementById('ra')", 'explica la conexión y ofrece activarla')
time.sleep(1); foto('10-red'); clic('#ra')
p.espera("JSON.parse(Android.red()).pagina&&document.querySelector('#rd [data-web]')", 'pide autorizar el teléfono', 90)
time.sleep(1); foto('11-autorizar')
llave = red()['pagina'].split('/register/')[1]
print(subprocess.run(['docker', 'exec', 'headscale', 'headscale', 'auth', 'register', '--user', 'casa', '--auth-id', llave], capture_output=True, text=True).stdout[-200:])
p.espera("JSON.parse(Android.red()).fase=='LISTA'&&document.getElementById('rs')", 'red privada conectada', 90)
time.sleep(1); foto('12-conectada'); clic('#rs')
pon('su', FUERA + ':3000'); pon('us', 'gerardo'); pon('cl', CLAVE); clic('#en')
p.espera(f"JSON.parse(Android.estado()).url=='http://{FUERA}:3000'", 'entra con la dirección de Tailscale', 60)
clic('[data-ir=nube]')
p.espera("document.querySelector('#s-forgejo .si')&&document.getElementById('eq').textContent.includes('libres de')", 'Forgejo y cerebro por la red privada', 60)
time.sleep(1); foto('13-nube-desde-fuera')
clic('[data-web=forgejo]')
q = Pagina(f'{FUERA}:3000')
q.espera("document.querySelector('input[name=password]')", 'Forgejo se abre dentro de BoxiHub, por la red privada', 60)
q.espera("document.querySelector('input[name=remember]').checked", 'deja marcado recordar la sesión')
time.sleep(1); foto('13b-forgejo-entrar')
q.js(f"(f=>{{f.querySelector('[name=user_name]').value='gerardo';f.querySelector('[name=password]').value={json.dumps(CLAVE)};f.submit()}})(document.querySelector('input[name=password]').form)")
time.sleep(4); q = Pagina(f'{FUERA}:3000')
q.espera("!document.querySelector('input[name=password]')&&document.body.innerHTML.includes('/user/logout')", 'inicia sesión en Forgejo', 60)
q.js(f"location.href='/{repo['full_name']}/releases'"); time.sleep(3)
q = Pagina('/releases')
q.espera("document.querySelector('a[href*=\".apk\"]')", 'navega por sus versiones', 60)
time.sleep(1); foto('13c-forgejo-dentro')
nombre = q.js("document.querySelector('a[href*=\".apk\"]').href").split('/')[-1]
print('  enlace:', q.js("document.querySelector('a[href*=\".apk\"]').outerHTML.slice(0,200)"))
q.js("document.querySelector('a[href*=\".apk\"]').click()"); time.sleep(3); foto('13d-descarga')
for _ in range(60):
    baja = [x for x in adb('shell', 'ls', '/sdcard/Download').split('\n') if x.endswith('.apk')]
    if baja and adb('shell', 'sha256sum', '/sdcard/Download/' + baja[0]).split()[0] == hashlib.sha256(open(APK, 'rb').read()).hexdigest(): break
    time.sleep(2)
else:
    foto('falla'); print(adb('logcat', '-d', '-s', 'BoxiHub'), adb('logcat', '-d', '-t', '400', '-s', 'cr_*', 'chromium')[-3000:]); print('  página:', q.js("location.href+' '+window.bxEnlaces+' '+document.querySelector('a[href*=\\'.apk\\']')?.href"))
    from PIL import Image
    import io
    for f in ('13d-descarga', 'falla'):
        im = Image.open(f'capturas/{f}.png').convert('RGB'); im.thumbnail((360, 800)); o = io.BytesIO(); im.save(o, 'JPEG', quality=55); t = base64.b64encode(o.getvalue()).decode()
        for i in range(0, len(t), 3000): print('IMG64', f, t[i:i + 3000])
    print(subprocess.run("sudo docker logs boxihub_forgejo 2>&1 | grep -E 'releases|attachments' | tail -8", shell=True, capture_output=True, text=True).stdout)
    raise SystemExit(f'FALLÓ: descarga desde la página de Forgejo {baja}')
print('  bien: descarga un APK desde la página de Forgejo', baja)
reabrir()
p = Pagina('boxihub.invalid'); p.espera("document.getElementById('es')?.textContent.includes('Nube encendida')", 'sigue conectada', 60)
clic('[data-ir=nube]'); p.espera("document.querySelector('#s-forgejo .si')", 'nube lista', 60); clic('[data-web=forgejo]')
q = Pagina(f'{FUERA}:3000')
q.espera("document.body.innerHTML.includes('/user/logout')", 'Forgejo recuerda la sesión', 60)
adb('shell', 'input', 'keyevent', '4'); time.sleep(2)
p = Pagina('boxihub.invalid')
clic('[data-ir=boxi]')
p.espera("document.querySelectorAll('.m').length>=2", 'historial de Boxi')
pon('tx', 'hola desde la calle'); clic('#ev')
p.espera("[...document.querySelectorAll('.m')].pop().textContent.includes('recibí: hola desde la calle')", 'Boxi responde desde fuera')
adb('push', NUEVA, '/data/local/tmp/muestra.apk'); adb('shell', 'chmod', '644', '/data/local/tmp/muestra.apk'); compartir()
p.espera("document.getElementById('ok')&&document.getElementById('ho').textContent.includes('1.0.1')", 'lee la versión nueva')
clic('#ok')
p.espera("document.querySelectorAll('[data-b]').length==2", 'sube el APK por la red privada', 180)
rel = json.loads(forgejo(f"/repos/{repo['full_name']}/releases"))[0]
arch = rel['assets'][0]; buena = hashlib.sha256(open(NUEVA, 'rb').read()).hexdigest()
assert hashlib.sha256(forgejo('http://127.0.0.1:3000/' + arch['browser_download_url'].split('/', 3)[3])).hexdigest() == buena, 'La subida desde fuera llegó distinta'
p.js(f"Android.bajar({json.dumps(arch['browser_download_url'])},'desde-fuera.apk')")
p.espera("document.getElementById('av').textContent.includes('quedó en Descargas')", 'baja el APK por la red privada', 180)
assert adb('shell', 'sha256sum', '/sdcard/Download/desde-fuera.apk').split()[0] == buena, 'La descarga desde fuera llegó distinta'
print('  bien: subida y descarga idénticas')
p.js("Android.guardar('sincorte','1')")  # el corte a propósito ya se probó en casa
assert p.js("Android.copiar(JSON.stringify([{n:'octocat.github.io',url:'https://github.com/octocat/octocat.github.io',kb:3}]),'')") == ''
adb('shell', 'input', 'keyevent', '3')
p.espera("JSON.parse(Android.copias()).fin", 'la copia desde fuera termina, con la app en segundo plano', 150)
print('  ', p.js('Android.copias()'), flush=True)
assert p.js("JSON.parse(Android.copias()).l[0].e") == 'ok', 'Falló el respaldo desde fuera'
p.espera("JSON.parse(Android.red()).fase=='APAGADA'", 'se apaga sola cuando no se usa', 150)
reabrir()
p = Pagina('boxihub.invalid')
p.espera("document.getElementById('es')?.textContent.includes('Nube encendida')", 'al reabrir se conecta sola, sin autorizar otra vez', 60)
time.sleep(1); foto('14-reabierta')
clic('[data-ir=ajustes]'); clic('#a4'); clic('#ro')
p.espera("(r=>!r.activada&&r.fase=='APAGADA')(JSON.parse(Android.red()))", 'se puede desactivar', 60)
clic('[data-ir=nube]')
p.espera("document.getElementById('eq').textContent.includes('No llego')", 'y sin ella ya no llega', 60)
adb('shell', 'input', 'keyevent', '3'); time.sleep(2); adb('shell', 'input', 'swipe', '360', '1300', '360', '300'); time.sleep(3); foto('9-icono')
assert 'FATAL EXCEPTION' not in adb('logcat', '-d', '-s', 'AndroidRuntime:E'), 'La app se cayó'
print('TODO BIEN')
