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
        for _ in range(4):
            if any(label(n).lower() in ['add to home screen','add automatically','add'] for n in items):
                for n in items:
                    if label(n).lower() in ['add to home screen','add automatically','add']:
                        x,y,r,b=map(int,re.findall(r'\d+',n.get('bounds')))
                        print("Tapped",label(n),n.get('package'))
                        sh('input','tap',(x+r)//2,(y+b)//2)
                        break
                break
            read(4)
        read(8)
        print('WebAPK packages',sh('pm','list','packages','webapk'))
        sh('input','keyevent','3')
        read()
        for swipe in [(950,960,90,960),(90,960,950,960),(510,1880,510,300),None]:
            for n in items:
                if re.fullmatch('EPIC[+]? *(TV)?',label(n),re.I):
                    x,y,r,b=map(int,re.findall(r'\d+',n.get('bounds')))
                    print("Opening icon",label(n),n.get("package"))
                    sh('input','tap',(x+r)//2,(y+b)//2)
                    read(12)
                    print("Activity", [l[:180] for l in sh("dumpsys","activity","activities").splitlines() if "topResumedActivity" in l][:1])
                    raise SystemExit(0)
            if swipe:
                sh('input','swipe',*swipe,400)
                read()
        raise AssertionError('Icon not found')
