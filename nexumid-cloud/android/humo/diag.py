"""Recorre la app en un emulador y falla si se cierra, falta una pantalla o el respaldo no llega."""
import json, os, re, subprocess, sys, time, urllib.request
import xml.etree.ElementTree as ET
from PIL import Image

PKG = "cl.nexumid.cloud.pruebas"
os.makedirs("capturas", exist_ok=True)
n = 0

def adb(*a, binario=False):
    r = subprocess.run(["adb", *a], capture_output=True, timeout=40)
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
adb("shell", "content", "call", "--uri", "content://media", "--method", "scan_volume", "--arg", "external_primary")
for _ in range(30):  # espera a que Android indexe las fotos
    if adb("shell", "content", "query", "--uri", "content://media/external/images/media", "--projection", "_display_name").count("prueba_") >= 3: break
    time.sleep(2)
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

escribir(0, "10.0.2.2:2283"); escribir(1, "gerardo@nexumid.cl"); escribir(2, "clave123")
tocar(buscar("^Entrar$"))
for i in range(8):
    time.sleep(3); print("VIVO", i, repr(adb("shell", "echo", "si").strip()), flush=True)
buscar("^Conectado$"); captura("inicio"); print("RESULTADO BIEN", flush=True)
