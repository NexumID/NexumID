"""Run against the lab emulator with LAB4 open. Touch only Android app controls."""
import re
import subprocess
import time
import xml.etree.ElementTree as ET

def shell(*args):
    return subprocess.check_output(['adb','shell',*map(str,args)], text=True)

def tap(label, activate=True):
    for attempt in range(4):
        time.sleep(2)
        shell('uiautomator','dump','/sdcard/lab.xml')
        for node in ET.fromstring(shell('cat','/sdcard/lab.xml')).iter('node'):
            if node.get('package') != 'cl.smartboxconnect.epiclab4':
                continue
            if node.get('class') not in ['android.widget.Button','android.widget.TextView']:
                continue
            if label.casefold() in node.get('text','').casefold():
                print('Verified',label)
                if activate:
                    x,y,r,b=map(int,re.findall(r'\d+',node.get('bounds')))
                    shell('input','tap',(x+r)//2,(y+b)//2)
                return
    raise AssertionError(label)


def observe(consult=False):
    shell('uiautomator','dump','/sdcard/lab.xml')
    nodes=list(ET.fromstring(shell('cat','/sdcard/lab.xml')).iter('node'))
    for node in nodes:
        label=(node.get('text','') or node.get('content-desc','')).strip()
        if not label: continue
        if any(w in label.lower() for w in ['vpn','guárdala','instala','opción','continuar','iphone','celular','en vivo','canales','safari','después','cerrar','ahora no','navegador','error','omitir','siguiente','entrar']):
            print('Visible',label[:125])
        if consult and label=='¿No te sale la opción?':
            x,y,r,b=map(int,re.findall(r'\d+',node.get('bounds')))
            shell('input','tap',(x+r)//2,(y+b)//2)
            time.sleep(2)
            return observe()
observe(False)
tap('iOS')
tap('Diagnóstico')
tap('iPhone OS 17_5',False)
shell('input','keyevent','4')
tap('iOS')
tap('Ayuda de instalación')
tap('LAB4 ya está instalada',False)
tap('Volver')
for _ in range(5):
    tap('iOS')
    tap('Avanzar guía del sitio')
    time.sleep(2)
    log=shell('logcat','-d','-s','EpicGuide:I')
    print(log[-350:])
    if 'Paso "sin' in log: break
time.sleep(3)
tap('iOS')
tap('Diagnóstico')
tap('iPhone OS 17_5',False)
for node in ET.fromstring(shell('cat','/sdcard/lab.xml')).iter('node'):
    if node.get('text','').startswith('Smartboxconnect · Chromium'):
        print('Page status',[x for x in node.get('text','').splitlines() if 'Página ·' in x or 'Paso de la guía' in x])
shell('input','keyevent','4')
tap('iOS')
tap('Android WebView')
tap('LAB')
tap('Safari móvil')
tap('iOS',False)
