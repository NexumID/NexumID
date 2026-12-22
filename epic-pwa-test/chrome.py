import re,subprocess,time,xml.etree.ElementTree as ET
def sh(*args):
    return subprocess.check_output(['adb','shell',*map(str,args)], text=True,timeout=40)
home='https://epictvparaiphone.top/iphone/'
print(sh('pm','list','packages','chrome'))
print(sh('dumpsys','package','com.android.chrome').split('versionName=')[-1][:30])
def launch():
    print(sh('am','start','-W','-a','android.intent.action.VIEW','-d',home,'-p','com.android.chrome')[:400])
def read(delay=3):
    global items
    time.sleep(delay)
    for i in range(3):
        sh('uiautomator','dump','/sdcard/test.xml')
        try:
            items=list(ET.fromstring(sh('cat','/sdcard/test.xml')).iter('node'))
            break
        except Exception: time.sleep(1)
    print("UI",str([label(n)[:105] for n in items if label(n)])[:1900])
def label(n):
    return n.get('text','') or n.get('content-desc','')
def tap(pattern,delay=3):
    for n in items:
        if n.get('package')=='com.android.chrome' and re.fullmatch(pattern,label(n),re.I):
            x,y,r,b=map(int,re.findall(r'\d+',n.get('bounds')))
            print('Tapped',label(n))
            sh('input','tap',(x+r)//2,(y+b)//2)
            read(delay)
            return True
    return False
launch()
read(6)
for _ in range(5):
    if not tap("Use without an account|Continue without an account|No thanks|Not now|Skip|Don't turn on|Got it|No, thanks|Use without account"): break
if not any('epictvparaiphone' in label(n) for n in items): launch()
read(9)
if tap('More options|Customize and control Google Chrome'):
    if not tap('Add to Home screen|Install app|Install and create shortcut|Add to Home screen…|Install app…'):
        sh('input','swipe',800,1450,800,450,400)
        read()
        tap('Add to Home screen|Install app|Install and create shortcut')
    if tap('Install',8):
        tap('Add automatically|Add to Home screen|Add',4)
        read(20)
        print('WebAPK packages',sh('pm','list','packages','webapk'))
        sh('input','keyevent','3')
        read()
        sh('input','swipe',950,960,90,960,400)
        read()
        if any(re.fullmatch('EPIC[+]? *(TV)?',label(n),re.I) for n in items):
            for n in items:
                if re.fullmatch('EPIC[+]? *(TV)?',label(n),re.I):
                    x,y,r,b=map(int,re.findall(r'\d+',n.get('bounds')))
                    sh('input','tap',(x+r)//2,(y+b)//2)
                    read(10)
                    raise SystemExit(0)
        sh('input','swipe',510,1880,510,300,400)
        read()
        for n in items:
            if 'launcher' in n.get('package','') and re.fullmatch('EPIC[+]? *(TV)?',label(n),re.I):
                x,y,r,b=map(int,re.findall(r'\d+',n.get('bounds')))
                sh('input','tap',(x+r)//2,(y+b)//2)
                tap('Add automatically|Add to Home screen|Add',4)
        read(20)
                break
