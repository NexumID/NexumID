"""Recorre la app en un emulador y falla si se cierra, falta una pantalla o el respaldo no llega."""
import json, os, re, subprocess, sys, time, urllib.request
import xml.etree.ElementTree as ET
from PIL import Image

PKG = "cl.nexumid.cloud.pruebas"
os.makedirs("capturas", exist_ok=True)
n = 0

def adb(*a, binario=False):
    r = subprocess.run(["adb", *a], capture_output=True, timeout=90)
    return r.stdout if binario else r.stdout.decode(errors="replace") + r.stderr.decode(errors="replace")
def captura(nombre):
    global n; n += 1
    open(f"capturas/{n:02d}-{nombre}.png", "wb").write(adb("exec-out", "screencap", "-p", binario=True))
def nodos():
    for _ in range(5):
        adb("shell", "rm", "-f", "/sdcard/v.xml")
        adb("shell", "uiautomator", "dump", "/sdcard/v.xml")
        t = adb("shell", "cat", "/sdcard/v.xml")
        if "<hierarchy" in t:
            try:
                l = list(ET.fromstring(t[t.index("<?xml"):]).iter("node"))
                aviso = next((x.get("text") for x in l if "isn't responding" in x.get("text", "")), None)
                if aviso is None: return l
                # El emulador es lento: solo se tolera el aviso si es de otra app
                if "NexumID" in aviso: captura("FALLO"); sys.exit(aviso)
                tocar(next(x for x in l if x.get("text") == "Wait"))
            except ET.ParseError: pass
        time.sleep(1)
    return []
def buscar(texto, espera=25, clase=None):
    fin = time.time() + espera
    while time.time() < fin:
        for x in nodos():
            if (clase is None and (re.search(texto, x.get("text", "")) or re.search(texto, x.get("content-desc", "")))) or (clase and x.get("class") == clase):
                return x
        time.sleep(1)
    captura("FALLO")
    print("EN PANTALLA:", [(x.get("text") or x.get("content-desc"), x.get("bounds")) for x in nodos() if x.get("text") or x.get("content-desc")])
    sys.exit(f"No apareció: {texto or clase}")
def centro(x):
    a, b, c, d = map(int, re.findall(r"\d+", x.get("bounds"))); return (a + c) // 2, (b + d) // 2
def tocar(x): adb("shell", "input", "tap", *map(str, centro(x))); time.sleep(1.5)
def bajar(texto, n=8):
    for _ in range(n):
        c = [x for x in nodos() if re.search(texto, x.get("text", ""))]
        if c and centro(c[0])[1] < 2050: return c[0]
        adb("shell", "input", "swipe", "500", "1500", "500", "900", "400"); time.sleep(1)
    captura("FALLO"); sys.exit(f"No apareció: {texto}")

for i in range(3):
    Image.effect_noise((900, 700), 60 + i).convert("RGB").save(f"/tmp/p{i}.jpg")
    adb("push", f"/tmp/p{i}.jpg", f"/sdcard/DCIM/Camera/prueba_{i}.jpg")
for _ in range(30):  # pide indexar las fotos hasta que Android lo haga: recién encendido puede ignorarlo
    adb("shell", "content", "call", "--uri", "content://media", "--method", "scan_volume", "--arg", "external_primary")
    if adb("shell", "content", "query", "--uri", "content://media/external/images/media", "--projection", "_display_name").count("prueba_") >= 3: break
    time.sleep(2)
else: sys.exit("El emulador no indexó las fotos de muestra: falla de la prueba, no de la app")
# El escritorio del emulador se cuelga y su aviso tapa la app
adb("shell", "settings", "put", "global", "hide_error_dialogs", "1")

time.sleep(20)  # deja que el emulador termine de arrancar
print(adb("install", "-r", sys.argv[1]))
adb("logcat", "-c")
# El teclado del emulador a veces se traga las teclas: se escribe como con un teclado físico
for t in adb("shell", "ime", "list", "-s").split(): print(adb("shell", "ime", "disable", t).strip())
adb("shell", "am", "start", "-W", "-n", f"{PKG}/cl.nexumid.cloud.MainActivity"); time.sleep(6)
buscar("^Entrar$"); captura("entrada")

def campos(): return [x for x in nodos() if x.get("class") == "android.widget.EditText"]
def escribir(i, valor):
    """Ubica el campo de nuevo cada vez (el teclado mueve la pantalla) y confirma lo escrito."""
    for _ in range(4):
        c = campos()
        if len(c) <= i: time.sleep(2); continue
        tocar(c[i]); time.sleep(1)
        adb("shell", "input", "keyevent", "123"); adb("shell", "input", "keyevent", *["67"] * 25)
        t0 = time.time(); r = adb("shell", "input", "text", valor); print("input:", round(time.time() - t0, 1), "s", r.strip()[:300]); time.sleep(2)
        c = campos(); print("campo", i, [x.get("text") for x in c], flush=True)
        if len(c) > i and len(c[i].get("text", "")) == len(valor): return
    print("TECLAS:", "\n".join(l for l in adb("logcat", "-d").splitlines() if any(k in l for k in ("InputDispatcher", "InputMethod", "ImeTracker", "nexumid", "ANR", "Compose", "Choreographer")))[-4500:])
    captura("FALLO"); print("FOCO:", [l.strip() for l in adb("shell", "dumpsys", "window").splitlines() if "mCurrentFocus" in l or "mFocusedApp" in l])
    print("EN PANTALLA:", [(x.get("package"), x.get("text") or x.get("content-desc"), x.get("focused"), x.get("bounds")) for x in nodos() if x.get("text") or x.get("content-desc") or x.get("focused") == "true"])
    sys.exit(f"No pude escribir en el campo {i}")

escribir(0, "10.0.2.2:2283"); escribir(1, "gerardo@nexumid.cl"); escribir(2, "mala"); captura("con-teclado")
tocar(buscar("^Entrar$")); buscar("incorrectos"); captura("clave-incorrecta")
escribir(2, "clave123")
tocar(buscar("^Entrar$")); buscar("^Conectado$"); time.sleep(3); captura("inicio")
adb("shell", "input", "swipe", "500", "1700", "500", "600", "500"); time.sleep(2); captura("inicio-abajo")

tocar(buscar("^Galería$")); buscar("^IMG_0000"); time.sleep(3); captura("galeria")
tocar(buscar("^IMG_0001")); buscar("Descargar original"); buscar("Rancagua, Chile"); captura("foto")
tocar(buscar("^Información$")); buscar("Motorola Edge 60"); captura("informacion"); tocar(buscar("^Cerrar$"))
tocar(buscar("^Agregar a un álbum$")); tocar(buscar("^Nuevo álbum$")); escribir(0, "Playa"); tocar(buscar("^Crear álbum$")); time.sleep(6)
tocar(buscar("Descargar original")); time.sleep(4); captura("descarga")
if "IMG_0001" not in adb("shell", "ls", "/sdcard/Download/NexumID\\ Cloud/"): sys.exit("La descarga no quedó guardada")
tocar(buscar("^Compartir original$")); time.sleep(5); captura("compartir")
foco = [l for l in adb("shell", "dumpsys", "window").splitlines() if "mCurrentFocus" in l]; print("COMPARTIR:", foco)
if not any("hooser" in l or "esolver" in l for l in foco): sys.exit("No se abrió el menú de compartir")
adb("shell", "input", "keyevent", "4"); time.sleep(2)
tocar(buscar("^Volver$")); tocar(buscar("^Álbumes$")); tocar(buscar("^Playa$")); buscar("^Eliminar álbum$"); buscar("^IMG_0001"); captura("album")
if [x for x in nodos() if re.search("^IMG_0000", x.get("content-desc", ""))]: sys.exit("El álbum muestra fotos que no son suyas")
tocar(buscar("^Volver a los álbumes$")); buscar("^Nuevo álbum$"); captura("albumes")
tocar(buscar("^Favoritos$")); time.sleep(3); captura("favoritos")
tocar(buscar("^Archivos$")); buscar("^Conectar$"); captura("archivos-conectar")
escribir(0, "10.0.2.2:2283")
tocar(buscar("^Conectar$")); time.sleep(8)
adb("shell", "am", "start", "-n", f"{PKG}/cl.nexumid.cloud.MainActivity"); buscar("^informe.pdf$"); buscar("^Proyectos$"); captura("archivos")
tocar(buscar("^Agregar$")); tocar(buscar("^Nueva carpeta$")); escribir(0, "Respaldo"); tocar(buscar("^Crear$")); buscar("^Respaldo$"); captura("carpeta-creada")

tocar(buscar("^Respaldos$")); captura("respaldos-sin-permiso"); tocar(buscar("^Permitir$"))
for _ in range(4):
    b = [x for x in nodos() if re.search("permission_allow(_all)?_button$|permission_allow_all_button", x.get("resource-id", ""))]
    if not b: break
    tocar(b[0])
time.sleep(3); captura("respaldos")
print("INDEXADAS:", adb("shell", "content", "query", "--uri", "content://media/external/images/media", "--projection", "_display_name").count("prueba_"))
t0 = time.time(); buscar("^Camera$", 100); print("CARPETA VISTA EN", round(time.time() - t0), "s"); tocar(bajar("^Camera$")); captura("carpeta-elegida")
adb("shell", "input", "swipe", "500", "600", "500", "1800", "300"); time.sleep(1)
adb("shell", "input", "swipe", "500", "600", "500", "1800", "300"); time.sleep(1)
tocar(buscar("^Respaldar ahora$")); captura("respaldando")
fin = time.time() + 90
while time.time() < fin:
    r = urllib.request.Request("http://127.0.0.1:2283/api/estado", headers={"Authorization": "Bearer T"})
    e = json.load(urllib.request.urlopen(r))
    if len(e["subidos"]) >= 3: break
    time.sleep(3)
print(e)
if len(e["subidos"]) != 3 or e["fallas"]:
    captura("FALLO")
    print("EN PANTALLA:", [(x.get("text"), x.get("checked"), x.get("enabled")) for x in nodos() if x.get("text") or x.get("checkable") == "true"])
    print("TRABAJOS:", "\n".join(l for l in adb("logcat", "-d").splitlines() if "WM-" in l or "AndroidRuntime" in l or "nexumid" in l)[-5000:])
    print("JOBS:", "\n".join(l.strip() for l in adb("shell", "dumpsys", "jobscheduler", PKG).splitlines() if "constraints" in l or "Ready" in l or "JOB #" in l)[:2500])
    sys.exit("El respaldo no subió los 3 archivos íntegros")
buscar("^3 respaldados, 0 en espera, 0 con error"); buscar("^Todo a salvo$"); captura("respaldo-completo")
tocar(buscar("^Ajustes$")); buscar("^Elige tu tema$"); captura("ajustes")
def color(): 
    captura("tema"); im = Image.open(f"capturas/{n:02d}-tema.png").convert("RGB"); return im.getpixel((im.width - 6, 400))
azul = color(); tocar(buscar("^Rosa$")); time.sleep(2); rosa = color(); print("TEMA:", azul, rosa)
if not (azul[2] > azul[0] and rosa[0] > rosa[2]): sys.exit("El tema no cambió de color")
bajar("^Personas$"); tocar(bajar("^Agregar persona$")); buscar("^Crear cuenta$")
for i, valor in enumerate(["Pareja", "pareja@nexumid.cl", "inicial123"]): escribir(i, valor)
captura("agregar-persona"); tocar(buscar("^Crear cuenta$")); buscar("^pareja@nexumid.cl$"); captura("persona-creada")
adb("shell", "am", "force-stop", PKG); adb("shell", "am", "start", "-W", "-n", f"{PKG}/cl.nexumid.cloud.MainActivity")
buscar("^Conectado$"); time.sleep(3); captura("reabierta-rosa")
if color()[0] <= color()[2]: sys.exit("El tema rosa no se conservó al reabrir")

print("ACTUALIZACION:", adb("install", "-r", sys.argv[2]).strip())
v = adb("shell", "dumpsys", "package", PKG); print([l.strip() for l in v.splitlines() if "versionCode" in l])
adb("shell", "am", "start", "-W", "-n", f"{PKG}/cl.nexumid.cloud.MainActivity")
buscar("^Conectado$"); tocar(buscar("^Archivos$")); buscar("^informe.pdf$"); captura("actualizada-encima")

# ---------- Conexión integrada: el servidor 192.168.77.6 solo existe dentro de la red privada ----------
def hs(*a): return subprocess.run(["docker", "exec", "headscale", "headscale", *a], capture_output=True, text=True).stdout
tocar(buscar("^Ajustes$")); tocar(bajar("^Cerrar sesión$")); time.sleep(1); tocar([x for x in nodos() if x.get("text") == "Cerrar sesión"][-1])
buscar("^Estoy fuera de casa$", 40)
tocar(bajar("^Cambiar servidor$")); escribir(0, "192.168.77.6:2283"); escribir(1, "gerardo@nexumid.cl"); escribir(2, "clave123")
tocar(buscar("^Entrar$")); buscar("No se pudo conectar", 40); captura("fuera-sin-conexion")
tocar(bajar("^Estoy fuera de casa$")); t = bajar("^Conexión integrada$"); y = centro(t)[1]
tocar([x for x in nodos() if x.get("checkable") == "true"][-1])
llave, fin = None, time.time() + 90
while time.time() < fin and not llave:
    m = re.findall(r"http://10\.0\.2\.2:8085/register/([\w-]+)", adb("shell", "run-as", PKG, "cat", "files/pagina.txt"))
    if m: llave = m[-1]
    time.sleep(2)
captura("autorizar"); print("REGISTRO:", bool(llave))
if not llave:
    print("EN PANTALLA:", [(x.get("text"), x.get("checked"), x.get("bounds")) for x in nodos() if x.get("text") or x.get("checkable") == "true"])
    r = [l[19:260] for l in adb("logcat", "-d").splitlines() if "GoLog" in l or "NexumRed" in l or " E AndroidRuntime" in l]
    print("CAIDA:", "\n".join(l[31:330] for l in adb("logcat", "-b", "crash", "-d").splitlines()[-70:]))
    print("RED:", "\n".join(r[:60] + ["..."] + r[-25:])); sys.exit("La red privada no pidió autorización")
print(hs("auth", "register", "--user", "casa", "--auth-id", llave)[-300:])
time.sleep(4); adb("shell", "am", "start", "-n", f"{PKG}/cl.nexumid.cloud.MainActivity"); time.sleep(3)
bajar("Conectada por tu red privada", 20); captura("red-lista")
for _ in range(4): adb("shell", "input", "swipe", "500", "700", "500", "1700", "300"); time.sleep(0.5)
tocar(bajar("^Entrar$")); buscar("^Conectado$", 60); time.sleep(4); captura("inicio-desde-fuera")
tocar(buscar("^Galería$")); buscar("^IMG_0000"); tocar(buscar("^IMG_0001")); tocar(buscar("Descargar original")); time.sleep(5)
r = subprocess.run(["docker", "logs", "fotos"], capture_output=True, text=True); accesos = r.stdout + r.stderr
print("POR LA RED PRIVADA:", accesos.count("/thumbnail"), "miniaturas,", accesos.count("/original"), "originales")
if accesos.count("/thumbnail") < 5 or "/original" not in accesos: captura("FALLO"); sys.exit("Las fotos no pasaron por la red privada")
# Se reabre desde cero: la autorización debe conservarse
adb("shell", "am", "force-stop", PKG); adb("shell", "am", "start", "-W", "-n", f"{PKG}/cl.nexumid.cloud.MainActivity")
buscar("^Conectado$", 60); captura("fuera-reabierta"); print("RED PRIVADA COMPLETA")

log = adb("logcat", "-d"); open("capturas/logcat.txt", "w").write(log)
if "FATAL EXCEPTION" in log and PKG in log[log.index("FATAL EXCEPTION"):][:400]: sys.exit("La app se cerró")
print("PRUEBA COMPLETA")
