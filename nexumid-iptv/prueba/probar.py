import re,subprocess,sys,time,xml.etree.ElementTree as E
O=sys.argv[1];k=[0]
def sh(*a,**w):return subprocess.run(['adb',*a],capture_output=True,timeout=90,**w).stdout
def shot(n):
 k[0]+=1;open(f'{O}/{k[0]:02d}-{n}.png','wb').write(sh('exec-out','screencap','-p'))
def nodes():
 for _ in range(4):
  sh('shell','rm','-f','/sdcard/u.xml');sh('shell','uiautomator','dump','/sdcard/u.xml')
  t=sh('exec-out','cat','/sdcard/u.xml')
  try:return [x.attrib for x in E.fromstring(t).iter('node')]
  except Exception:time.sleep(1)
 return []
def texts():return ' | '.join(x['text'] for x in nodes() if x['text'])
def tap(rx,wait=2,must=True):
 for _ in range(6):
  for x in nodes():
   if re.search(rx,x['text']+'#'+x['resource-id']+'#'+x['content-desc']):
    a,b,c,d=map(int,re.findall(r'\d+',x['bounds']))
    if c>a and d>b:
     sh('shell','input','tap',str((a+c)//2),str((b+d)//2));time.sleep(wait);print('OK toque',rx);return True
  time.sleep(2)
 print('NO encontrado',rx,'en:',texts());shot('no-encontrado')
 if must:raise SystemExit(1)
def leak(where):
 t=texts();bad=[x for x in ['clienteprueba77','clavesecreta88','10.0.2.2'] if x in t]
 print(where,'->',('FUGA '+str(bad)) if bad else 'sin datos de cuenta','::',t[:700])
sh('shell','wm','size','1080x1920');sh('shell','wm','density','320');time.sleep(3)
sh('shell','am','start','-n','com.nexumid.iptv.sbc/com.nexumid.iptv.ui.SplashActivity');time.sleep(14)
shot('inicio');print(texts())
tap('optTv',4,False);shot('login')
tap('etServer',1)
for v in ['http://10.0.2.2:8080','clienteprueba77','clavesecreta88']:
 sh('shell','input','text',v);time.sleep(1);sh('shell','input','keyevent','66');time.sleep(1)
tap('btnLogin',12);shot('menu');leak('menu')
tap('tileSettings|btnGear',3);shot('ajustes');leak('ajustes')
tap('^Cuenta#',5);shot('cuenta');leak('cuenta');sh('shell','input','keyevent','4');time.sleep(1)
tap('Cambiar de lista',4);shot('listas');leak('listas');sh('shell','input','keyevent','4');time.sleep(2)
sh('shell','input','keyevent','4');time.sleep(2)
tap('tileLive',8);shot('tv')
tap('Canal Bueno',12);shot('canal-bueno')
sh('shell','input','keyevent','4');time.sleep(2)
print('=== canal cortado');tap('Canal Cortado',5,False)
for i in range(9):time.sleep(12);shot('cortado')
for _ in range(2):sh('shell','input','keyevent','4');time.sleep(3)
shot('vuelta')
if not any('tileMovies' in x['resource-id'] for x in nodes()):sh('shell','input','keyevent','4');time.sleep(3)
print('=== pelicula');tap('tileMovies',8);shot('peliculas')
tap('Pelicula Prueba',5);shot('ficha');tap('btnPlay|Reproducir|Ver ',5,False)
for i in range(10):time.sleep(10);shot('pelicula')
