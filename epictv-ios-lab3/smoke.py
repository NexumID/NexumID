"""Run against the lab emulator with LAB3 open. Touch only Android app controls."""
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
            if node.get('package') != 'cl.smartboxconnect.epiclab3':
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

tap('LAB')
tap('Safari móvil')
tap('iOS')
tap('Diagnóstico')
tap('iPhone OS 17_5',False)
shell('input','keyevent','4')
tap('iOS')
tap('Android WebView')
tap('LAB',False)
tap('LAB')
tap('Probar enlace')
tap('example.org',False)
tap('Cancelar')
tap('LAB')
tap('Diagnóstico')
tap('Cancelado',False)
