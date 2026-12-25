"""Compara el launcher de fábrica con el Launcher SBC en un equipo virtual de gama baja."""
import re,statistics as st,subprocess,sys,time
P='com.smartboxconnect.launcher';A=P+'/.MainActivity';META='com.google.android.youtube'
CARGA=['com.android.chrome','com.google.android.apps.maps','com.google.android.gm','com.google.android.apps.photos','com.android.settings']
def sh(c,t=90):
    try:return subprocess.run(['adb','shell',c],capture_output=True,text=True,errors='replace',timeout=t).stdout.strip()
    except subprocess.TimeoutExpired:return ''
tecla=lambda k:sh('input keyevent '+k)
def disp():
    d={k:int(v) for k,v in re.findall(r'(\w+):\s+(\d+)',sh('cat /proc/meminfo'))}
    # Los núcleos antiguos (Android 7) no informan MemAvailable: se aproxima con libre + caché
    return d.get('MemAvailable',d['MemFree']+d.get('Cached',0)-d.get('Shmem',0))//1024
def arriba():return sh("dumpsys activity activities | grep -m1 -E 'mResumedActivity|ResumedActivity'")
def dibujada(paq,seg=60):
    """Tiempo que informa Android desde que se pide la app hasta que se ve."""
    fin=time.time()+seg
    while time.time()<fin:
        m=re.findall(r'Displayed '+re.escape(paq)+r'/\S+: \+(?:(\d+)s)?(\d+)ms',sh('logcat -d -s ActivityManager:I ActivityTaskManager:I'))
        if m:return int(m[0][0] or 0)*1000+int(m[0][1])
        time.sleep(1)
def elegir(sbc,fabrica):
    sh('cmd package set-home-activity '+(A if sbc else fabrica));sh('am force-stop '+(P if not sbc else 'com.google.android.youtube'));tecla('HOME');time.sleep(8)
def vuelta(sbc):
    for a in CARGA+[META]:sh('am force-stop '+a)
    tecla('HOME');time.sleep(3)
    for a in CARGA:
        sh(f'monkey -p {a} -c android.intent.category.LAUNCHER 1');time.sleep(6)
    sh('logcat -c');t=time.time();tecla('HOME')
    quiere=P if sbc else 'launcher'
    while quiere not in arriba() and time.time()-t<40:pass
    vuelve=int((time.time()-t)*1000);time.sleep(4);antes=disp()
    if sbc and P not in arriba():return None
    sh('logcat -c')
    if sbc:tecla('DPAD_CENTER')
    else:sh(f'monkey -p {META} -c android.intent.category.LAUNCHER 1')
    abre=dibujada(META);time.sleep(5);desp=disp()
    muertos=len(re.findall(r'lowmemorykiller|lmkd.*[Kk]ill|am_low_memory|to free',sh("logcat -d -b all | grep -iE 'lowmemorykiller|lmkd|am_low_memory' | tail -200")))
    vivas=sum(bool(sh('pidof '+a)) for a in CARGA)
    r=dict(abre=abre,vuelve=vuelve,libre_antes=antes,libre_despues=desp,vivas=vivas,sistema_mato=muertos)
    print('  ','SBC    ' if sbc else 'fábrica',r,flush=True);return r
api,ram=sys.argv[1],sys.argv[2]
sh('settings put global auto_time 0');fab=sh("cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME").splitlines()[-1]
print('Android',sh('getprop ro.build.version.release'),'| RAM real',int(sh('cat /proc/meminfo').split()[1])//1024,'MB | núcleos',sh('nproc'),'| fábrica:',fab)
subprocess.run(['adb','install','-r','launcher.apk'],check=True,timeout=180);sh(f'am start -n {A}');time.sleep(8);sh('am force-stop '+P)
due=sh(f'su 0 stat -c %u /data/data/{P}');xml=f"<?xml version='1.0' encoding='utf-8' standalone='yes' ?><map><string name=\"home_order\">[&quot;{META}&quot;]</string><boolean name=\"home_asked\" value=\"true\" /></map>"
open('l.xml','w').write(xml);subprocess.run(['adb','push','l.xml','/data/local/tmp/l.xml'],check=True)
sh(f'su 0 cp /data/local/tmp/l.xml /data/data/{P}/shared_prefs/launcher.xml; su 0 chown {due}:{due} /data/data/{P}/shared_prefs/launcher.xml; su 0 chmod 660 /data/data/{P}/shared_prefs/launcher.xml; su 0 restorecon /data/data/{P}/shared_prefs/launcher.xml')
R={0:[],1:[]};reposo={0:[],1:[]};pss={0:[],1:[]}
def cpu(paq):
    p=sh('pidof '+paq).split()
    if not p:return None
    f=lambda:sum(map(int,sh(f'cat /proc/{p[0]}/stat').rsplit(')',1)[1].split()[11:13]))
    a=f();time.sleep(15);return f()-a
for bloque in (0,1,0,1):
    elegir(bloque,fab)
    paq=P if bloque else fab.split('/')[0]
    if bloque and not R[1]:
        subprocess.run('adb exec-out screencap -p > inicio.png',shell=True);print('  inicio SBC:',arriba()[-90:])
    reposo[bloque].append(cpu(paq));m=re.search(r'TOTAL\s+(?:PSS:\s+)?(\d+)',sh('dumpsys meminfo '+paq));pss[bloque].append(int(m[1])//1024 if m else None)
    vuelta(bloque) # calentamiento, no cuenta
    for _ in range(4):
        r=vuelta(bloque)
        if r:R[bloque].append(r)
print('\nRESULTADO (mediana) API',api)
med=lambda v:st.median([x for x in v if x is not None]) if any(x is not None for x in v) else None
for n,k in (('Abrir la app siguiente, ms','abre'),('Volver al inicio, ms','vuelve'),('Memoria libre antes, MB','libre_antes'),('Memoria libre con la app abierta, MB','libre_despues'),('Apps viejas todavía abiertas, de 5','vivas')):
    f,s=[[r[k] for r in R[i]] for i in (0,1)];print(f'RESULTADO {n}: fábrica {med(f)} {sorted(x for x in f if x)} | SBC {med(s)} {sorted(x for x in s if x)}')
print('RESULTADO Memoria del launcher, MB: fábrica',pss[0],'| SBC',pss[1]);print('RESULTADO CPU en reposo, centésimas en 15 s: fábrica',reposo[0],'| SBC',reposo[1])
