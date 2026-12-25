"""Prepara de verdad un Android emulado desde BoxiHub: el mismo equipo hace de teléfono y de caja."""
import json, os, re, subprocess, sys, time, urllib.request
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
    for _ in range(40):
        try:
            adb('forward', 'tcp:9222', f"localabstract:webview_devtools_remote_{sh('pidof ' + PAQ)}")
            for t in json.load(urllib.request.urlopen('http://127.0.0.1:9222/json', timeout=5)):
                if 'boxihub.invalid' in t['url']:
                    return websocket.create_connection(t['webSocketDebuggerUrl'], timeout=20, suppress_origin=True)
        except OSError:
            pass
        time.sleep(1)
    bien(False, 'abre BoxiHub')


def js(e):
    ws.send(json.dumps({'id': 1, 'method': 'Runtime.evaluate', 'params': {'expression': e, 'returnByValue': True, 'userGesture': True}}))
    while True:
        r = json.loads(ws.recv())
        if r.get('id') == 1:
            return r['result']['result'].get('value')


def toca(patron):
    sh('uiautomator dump /sdcard/u.xml')
    for n in sh('cat /sdcard/u.xml').split('<node'):
        m = re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', n)
        if m and re.search(patron, n):
            a, b, c, d = map(int, m.groups())
            sh(f'input tap {(a + c) // 2} {(b + d) // 2}')
            return True


print('Android', sh('getprop ro.build.version.release'), sh('getprop ro.product.model'), '| adb seguro:', sh('getprop ro.adb.secure'))
print('antes:', sh('getprop persist.sys.timezone'), '|', sh('am get-config').split('\n')[0][:60])
adb('install', '-r', APK, seg=180)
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
bien(js("!!document.getElementById('pp')"), 'lee la caja')
apps = js("[...document.querySelectorAll('[data-q]')].map(b=>b.dataset.q).join()").split(',')
print('  ofrece:', apps)
bien(not any(x in a for a in apps for x in ('settings', 'gms', 'vending', 'webview', LAUNCHER)), 'no ofrece nada delicado')
elegida = next(a for a in apps if a and a != PAQ)
js(f"document.querySelector('[data-q=\"{elegida}\"]').click();document.getElementById('xt').value='adb shell settings put global sbc_prueba 7'")
time.sleep(1); foto('1-lista')
js("document.getElementById('pp').click()")
visto, fin = '', time.time() + 240
while time.time() < fin:
    try:
        visto = js("document.getElementById('v').innerText") or visto
    except Exception:
        break  # la caja (y con ella BoxiHub) se está reiniciando
    if 'Intentar otra vez' in visto:
        break
    if 'Reiniciando' not in visto and int(time.time()) % 4 == 0:
        foto('2-avance')
    time.sleep(.3)
print('  ' + visto.replace('\n', ' | '))
bien('Reiniciando' in visto, 'llega hasta el reinicio')
bien('Falló' not in visto, 'ningún paso falla')
time.sleep(10)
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
bien(LAUNCHER in sh('cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME'), 'el launcher manda después de reiniciar')
bien(LAUNCHER in sh('dumpsys activity activities | grep -iE "ResumedActivity"'), 'el launcher está en pantalla')
bien(f'package:{elegida}' not in sh('pm list packages -e --user 0').split(), f'se fue {elegida}')
bien(sh('getprop persist.sys.timezone') == 'America/Santiago', 'hora de Santiago')
bien('es-rCL' in sh('am get-config'), 'español de Chile')
bien(sh('settings get global sbc_prueba') == '7', 'corrió el comando del TXT')
print('TODO BIEN')
