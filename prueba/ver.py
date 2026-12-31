import subprocess as S,re,time,os,json
os.makedirs('cap',exist_ok=True)
def sh(*a,b=False): r=S.run(['adb',*a],capture_output=True); return r.stdout if b else r.stdout.decode(errors='ignore')
P='cl.smartboxconnect.boxi'; log=open('cap/log.txt','w',buffering=1); T0=time.time()
def say(*a): print(round(time.time()-T0),*a,file=log); print(*a,flush=True)
def pic(n): time.sleep(1); open(f'cap/{n}.png','wb').write(sh('exec-out','screencap','-p',b=True))
def ui(): sh('shell','uiautomator','dump','/sdcard/u.xml'); return sh('shell','cat','/sdcard/u.xml')
def tap(t,last=False):
    m=re.findall(r'(?:text|content-desc)="'+re.escape(t)+r'"[^>]*?bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',ui())
    if not m: say('NO ENCONTRADO',t); return False
    a,b,c,d=map(int,m[-1 if last else 0]); sh('shell','input','tap',str((a+c)//2),str((b+d)//2)); time.sleep(1.5); return True
def wait(t,s):
    e=time.time()+s
    while time.time()<e:
        if t in ui(): say('OK',t); return True
        time.sleep(2)
    say('FALLA: no aparecio',t); return False
def put(n,k,v,first=False):
    open('/tmp/p.xml','w').write(f"<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n<map>\n<string name=\"{k}\">{v}</string>\n</map>\n")
    d=f'/data/data/{P}/shared_prefs'; sh('shell','mkdir','-p',d); sh('push','/tmp/p.xml',f'{d}/{n}.xml'); u=sh('shell','stat','-c','%U',f'/data/data/{P}').strip(); sh('shell','chown','-R',f'{u}:{u}',d); sh('shell','restorecon','-R',d)
def brain():
    tap('Ajustes',True); tap('Cerebro con IA')
IP=S.run(['docker','exec','nodo','tailscale','ip','-4'],capture_output=True,text=True).stdout.strip()
KEY=S.run("sudo sed -n 's/^CLAVE=//p' /srv/nexumid/boxi-atencion/.env",shell=True,capture_output=True,text=True).stdout.strip()
say('nube',IP,'clave',len(KEY)); sh('root'); time.sleep(4); sh('wait-for-device')
say(sh('install','app.apk')); sh('shell','am','start','-n',f'{P}/.ui.MainActivity'); time.sleep(4); sh('shell','am','force-stop',P)
put('boxi_red','a.control','http://10.0.2.2:8085'); put('boxi_brain','code',f'http://{IP}:8092#{KEY}')
sh('logcat','-c'); sh('shell','monkey','-p',P,'1'); time.sleep(5)
brain(); wait('No conecta',60); pic('1-sin-red')
tap('Conexión integrada (Tailscale)'); ok=wait('Autorizar este teléfono',90); pic('2-autorizar')
u=re.findall(r'pagina (\S+)',sh('logcat','-d','-s','BoxiRed:I')); say('pagina',bool(u))
if u: say(S.run(['docker','exec','headscale','headscale','auth','register','--user','casa','--auth-id',u[-1].split('/register/')[1]],capture_output=True,text=True).stdout[-120:])
wait('Cerebro conectado y listo',90); pic('3-listo')
tap('Usar el cerebro'); sh('shell','input','keyevent','4'); time.sleep(1); tap('Probar',True)
tap('Ej: no me funciona la app'); sh('shell','input','text','hola%ssabe%sque%sxuper%sno%sme%sfunciona%shace%sdos%ssemanas'); sh('shell','input','keyevent','111'); time.sleep(1); pic('4-escribe')
m=re.findall(r'class="android.widget.(?:ImageButton|Button|ImageView)"[^>]*?bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',ui()); 
b=[tuple(map(int,x)) for x in m]; b=[x for x in b if x[0]>850 and x[1]>1500]; say('enviar',b)
if b: x=b[0]; sh('shell','input','tap',str((x[0]+x[2])//2),str((x[1]+x[3])//2))
wait('el cerebro en',60); pic('5-respuesta')
say('actualizar',sh('install','-r','app.apk')); sh('shell','monkey','-p',P,'1'); time.sleep(5)
brain(); wait('Código guardado',10); wait('Cerebro conectado y listo',90); pic('6-tras-actualizar')
say(sh('logcat','-d','-s','AndroidRuntime:E')[:3000])
