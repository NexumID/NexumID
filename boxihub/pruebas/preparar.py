"""Prepara de verdad un Android emulado desde BoxiHub: el mismo equipo hace de teléfono y de caja."""
import html, json, os, re, subprocess, sys, time, urllib.request
import websocket

APK, PAQ = sys.argv[1], 'cl.nexumid.boxihub'
LAUNCHER, TIENDA = 'com.smartboxconnect.launcher', 'cl.smartboxconnect.tienda'
os.makedirs('capturas', exist_ok=True)


def adb(*a, seg=60):
    return subprocess.run(['adb', *a], capture_output=True, text=True, timeout=seg).stdout.replace('\r', '')


sh = lambda c: adb('shell', c).strip()


def foto(n):
    with open(f'capturas/preparar-{n}.png', 'wb') as f:
        f.write(subprocess.run(['adb', 'exec-out', 'screencap', '-p'], capture_output=True, timeout=30).stdout)


def bien(ok, que):
    print('  bien:' if ok else '  FALLÓ:', que, flush=True)
    if not ok:
        foto('falla')
        print(adb('logcat', '-d', '-s', 'AndroidRuntime:E')[-3000:])
        raise SystemExit(1)


def pagina():
    error = None
    for _ in range(40):
        try:
            adb('forward', 'tcp:9222', f"localabstract:webview_devtools_remote_{sh('pidof ' + PAQ)}")
            for t in json.load(urllib.request.urlopen('http://127.0.0.1:9222/json', timeout=5)):
                if 'boxihub.invalid' in t['url']:
                    return websocket.create_connection(t['webSocketDebuggerUrl'], timeout=20, suppress_origin=True)
        except (OSError, subprocess.SubprocessError, websocket.WebSocketException) as x:
            error = x
        time.sleep(1)
    print('  proceso:', sh('pidof ' + PAQ), '| en pantalla:', sh('dumpsys window | grep -m1 mCurrentFocus'), '| sockets:', sh('grep -o webview_devtools.* /proc/net/unix'), '| error:', error)
    print(sh('logcat -d -b crash')[-1500:])
    bien(False, 'abre BoxiHub')


def evalua(e):
    ws.send(json.dumps({'id': 1, 'method': 'Runtime.evaluate', 'params': {'expression': e, 'returnByValue': True, 'userGesture': True}}))
    while True:
        r = json.loads(ws.recv())
        if r.get('id') == 1:
            return r['result']['result'].get('value')


def js(e, intentos=3):
    """La conexión puede engancharse mientras el emulador está cargado: se reconecta."""
    global ws
    try:
        return evalua(e)
    except (websocket.WebSocketException, OSError):
        if not intentos:
            raise
        ws = pagina()
        return js(e, intentos - 1)


def toca(patron):
    sh('uiautomator dump /sdcard/u.xml')
    for n in sh('cat /sdcard/u.xml').split('<node'):
        m = re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', n)
        if m and re.search(patron, n):
            a, b, c, d = map(int, m.groups())
            sh(f'input tap {(a + c) // 2} {(b + d) // 2}')
            return True


sh('wm size 720x1600; wm density 290')  # menos carga para el emulador
print('Android', sh('getprop ro.build.version.release'), sh('getprop ro.product.model'), '| adb seguro:', sh('getprop ro.adb.secure'))
# Las TV Box traen la depuración por red abierta; al emulador hay que abrírsela
if '15B3' not in sh("cat /proc/net/tcp /proc/net/tcp6 | grep ' 0A '"):
    print('  abriendo depuración por red:', adb('root').strip())
    time.sleep(4); adb('wait-for-device')
    sh('setprop service.adb.tcp.port 5555; setprop ctl.restart adbd')
    time.sleep(4); adb('wait-for-device')
print('puertos:', sh("cat /proc/net/tcp /proc/net/tcp6 | grep ' 0A ' | awk '{print $2}' | tr '\\n' ' '"))
print('antes:', sh('getprop persist.sys.timezone'), '|', sh('am get-config').split('\n')[0][:60])
adb('install', '-r', APK, seg=180)
sh(f'pm grant {PAQ} android.permission.POST_NOTIFICATIONS')
sh(f'am start -W -n {PAQ}/.Principal')
ws = pagina()
time.sleep(2)
js("document.querySelector('[data-ab=preparar]').click()")
js("document.getElementById('ip').value='127.0.0.1';document.querySelector('#fi button').click()")
for _ in range(30):
    if js("!!document.getElementById('pp')"):
        break
    if toca(r'text="(Always allow|Permitir siempre)[^"]*"'):
        foto('0-permiso')
    toca(r'text="(Allow|ALLOW|Permitir|OK)"')
    time.sleep(1.5)
if not js("!!document.getElementById('pp')"):
    print('  aviso:', js("document.getElementById('av').textContent+' | '+document.getElementById('ho').innerText"))
bien(js("!!document.getElementById('pp')"), 'lee la caja')
apps = js("[...document.querySelectorAll('[data-q]')].map(b=>b.dataset.q).join()").split(',')
print('  ofrece:', apps)
bien(not any(x in a for a in apps for x in ('settings', 'gms', 'vending', 'webview', LAUNCHER)), 'no ofrece nada delicado')
elegida = next(a for a in apps if a and a != PAQ)
js(f"document.querySelector('[data-q=\"{elegida}\"]').click();document.getElementById('xt').value='adb shell settings put global sbc_prueba 7'")
for _ in range(40):
    if js("!!document.querySelector('[data-i=\"com.nexumid.iptv.sbc\"]')"):
        break
    js("document.getElementById('rc')?.click()")
    time.sleep(1)
print('  tienda:', js("[...document.querySelectorAll('[data-i] b')].map(b=>b.textContent).join()"))
bien(js("!document.querySelector('#ca').textContent.includes('para celular')"), 'muestra solo las de TV')
js("document.querySelector('[data-i=\"com.nexumid.iptv.sbc\"]').click();document.getElementById('ca').scrollIntoView()")
bien('Apps a instalar: 1' in js("document.getElementById('ci').textContent"), 'elige una app de la tienda')
time.sleep(1); foto('1-lista')
js("document.getElementById('pp').click()")


def guardado():
    """El avance lo guarda el servicio: se lee sin abrir la app."""
    x = sh(f'run-as {PAQ} cat shared_prefs/boxihub.xml')
    m = re.search(r'name="a\.caja">([^<]*)<', x)
    return json.loads(html.unescape(m[1])) if m and m[1] else None


for _ in range(20):
    if guardado():
        break
    time.sleep(.3)
avisos = lambda: sh('dumpsys notification --noredact | grep -E "android.(title|text)="')
print('Cerrar BoxiHub y apagar la pantalla')
tarea = re.search(r'Task\{\S+ #(\d+)[^\n]*A=\d+:' + re.escape(PAQ), sh('dumpsys activity recents'))
print('  tarea', tarea and tarea[1], sh(f'am stack remove {tarea[1]}') if tarea else '')
sh('input keyevent 223'); time.sleep(1.5)
for _ in range(12):
    vivas = sh(f"dumpsys activity activities | grep 'Hist ' | grep {PAQ}")
    if not vivas:
        break
    time.sleep(1)
bien(not vivas, 'BoxiHub quedó cerrado ' + vivas)
if 'CajaService' not in sh(f'dumpsys activity services {PAQ}'):
    print('  proceso:', sh('pidof ' + PAQ), '| guardado:', guardado(), '| avisos:', avisos()[:600])
    print(sh(f"logcat -d | grep -E '{PAQ}|ForegroundService' | grep -vE 'chromium|InputDispatcher|SurfaceFlinger' | tail -30"))
bien('CajaService' in sh(f'dumpsys activity services {PAQ}'), 'el servicio sigue trabajando')
for _ in range(6):
    if 'Preparando una caja' in avisos():
        break
    time.sleep(.5)
else:
    print(avisos())
bien('Preparando una caja' in avisos(), 'la notificación muestra el avance')
visto, hora, fin = '', '', time.time() + 300
while time.time() < fin:
    g = guardado()
    if g:
        visto = ' | '.join(f"{x['t']}: {x['e']}" for x in g['p']) + ' ' + g['error']
        if g['error']:
            break
    if 'Guardando' in visto and not hora:
        hora = sh('getprop persist.sys.timezone')
    if 'Reiniciando' in visto:
        break
    time.sleep(.5)
print('  ' + visto)
bien('Reiniciando' in visto, 'llega hasta el reinicio con BoxiHub cerrado')
bien(': mal' not in visto and ': aviso' not in visto, 'ningún paso falla')
time.sleep(15)
adb('wait-for-device', seg=180)
for _ in range(90):
    if sh('getprop sys.boot_completed') == '1':
        break
    time.sleep(2)
time.sleep(25)
sh('input keyevent 82; input keyevent 3'); time.sleep(6); foto('3-reiniciada')
print('después:', sh('getprop persist.sys.timezone'), '|', sh('am get-config').split('\n')[0][:60])
puestas = sh('pm list packages --user 0').split()
bien(f'package:{LAUNCHER}' in puestas and f'package:{TIENDA}' in puestas, 'launcher y tienda instalados')
bien('package:com.nexumid.iptv.sbc' in puestas, 'la app elegida de la tienda quedó instalada')
bien(LAUNCHER in sh('cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME'), 'el launcher manda después de reiniciar')
bien(LAUNCHER in sh('dumpsys activity activities | grep -iE "ResumedActivity"'), 'el launcher está en pantalla')
bien(f'package:{elegida}' not in sh('pm list packages -e --user 0').split(), f'se fue {elegida}')
bien(hora == 'America/Santiago', 'hora de Santiago antes de reiniciar')
# El emulador repone en cada arranque la zona del computador que lo ejecuta; una caja no
print('  zona que impone el emulador:', sh('getprop | grep -i timezone').replace('\n', ' '))
bien('es-rCL' in sh('am get-config'), 'español de Chile')
bien(sh('settings get global sbc_prueba') == '7', 'corrió el comando del TXT')
for x in (LAUNCHER, TIENDA):
    bien('allow' in sh(f'appops get {x} REQUEST_INSTALL_PACKAGES'), f'{x} puede actualizarse')
bien(TIENDA in sh('dumpsys deviceidle whitelist'), 'Android no duerme la tienda')
apagadas = sh('settings get global sbc_apagadas').split(',')
bien(apagadas[0].count('.') > 0, f'anotó lo que desactivó: {apagadas}')

print('Volver atrás')
sh('input keyevent 224; wm dismiss-keyguard')
sh(f'am start -W -n {PAQ}/.Principal')
ws = pagina(); time.sleep(3)
js("document.querySelector('[data-ab=preparar]').click()")
time.sleep(1); foto('5-retoma')
bien('No terminó' in js("document.getElementById('v').innerText") and js("!!document.getElementById('r1')"), 'recuerda el trabajo cortado y deja repetir')
js("document.getElementById('r2').click()")
js("document.getElementById('ip').value='127.0.0.1';document.querySelector('#fi button').click()")
for _ in range(30):
    if js("!!document.getElementById('vu')"):
        break
    time.sleep(1)
foto('4-otra-vez')
js("document.getElementById('vu').click();document.getElementById('vs').click()")
time.sleep(6)
activas = sh('pm list packages -e --user 0').split()
bien(all(f'package:{x}' in activas for x in apagadas), 'el inicio original vuelve a estar activo')
print('TODO BIEN')
