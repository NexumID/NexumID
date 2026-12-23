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
   if re.search('(?i)'+rx,x['text']+'#'+x['resource-id']+'#'+x['content-desc']):
    a,b,c,d=map(int,re.findall(r'\d+',x['bounds']))
    if c>a and d>b:
     sh('shell','input','tap',str((a+c)//2),str((b+d)//2));time.sleep(wait);print('OK toque',rx);return True
  time.sleep(2)
 print('NO encontrado',rx,'en:',texts());shot('no-encontrado')
 if must:raise SystemExit(1)
def leak(where):
 t=texts();bad=[x for x in ['clienteprueba77','clavesecreta88','10.0.2.2'] if x in t]
 print(where,'->',('FUGA '+str(bad)) if bad else 'sin datos de cuenta','::',t[:700])
sh('shell','wm','density','320');time.sleep(3)
sh('shell','am','start','-n','com.nexumid.iptv.sbc/com.nexumid.iptv.ui.SplashActivity');time.sleep(14)
shot('inicio');print(texts())
tap('optTv',4,False);shot('login')
tap('etServer',1)
for v in ['http://10.0.2.2:8080','clienteprueba77','clavesecreta88']:
 sh('shell','input','text',v);time.sleep(1);sh('shell','input','keyevent','66');time.sleep(1)
tap('btnLogin',12);shot('menu');leak('menu')
def ls():print('DESCARGAS:',sh('shell','ls','-la','/sdcard/Download').decode())
tap('tileMovies',7);tap('Pelicula Prueba',5);shot('ficha')
tap('btnDownload',2);shot('confirmar');tap('button1',4);shot('bajando');print(texts()[:300]);ls()
tap('btnDownload',2);shot('en-curso');tap('button1',30);shot('lista');print(texts()[:300]);ls()
tap('btnPlay',10);sh('shell','input','tap','600','500');time.sleep(1);shot('controles')
def abrir():
 # Los controles se ocultan a los pocos segundos: sin leer la pantalla entremedio.
 for _ in range(4):
  sh('shell','input','tap','600','500');time.sleep(.6);sh('shell','input','tap','1700','72');time.sleep(2)
  if 'Idioma:' in texts():return
  time.sleep(5)
 print('NO abre el menu')
time.sleep(6)
abrir();shot('menu');print(texts())
tap('^Subt.tulos:',2);shot('subs');print(texts());tap('^Espa',5);shot('subs-es')
abrir();tap('^Idioma:',2);shot('idiomas');print(texts());tap('^Ingl',4);shot('ingles')
sh('shell','input','keyevent','222');time.sleep(2);shot('tecla-audio');print(texts());sh('shell','input','keyevent','4');time.sleep(1)
for _ in range(5):
 if any('tileSeries' in x['resource-id'] for x in nodes()):break
 sh('shell','input','keyevent','4');time.sleep(3)
tap('tileSeries',7);tap('Serie Prueba',6);shot('serie')
tap('btnDownload',2);shot('capitulos');tap('^1\\. ',1);tap('^2\\. ',1);tap('button1',2);shot('confirmar2');tap('button1',4);shot('serie-bajando')
for x in nodes():
 if 'Capitulo 3' in x['text']:
  q=list(map(int,re.findall(r'\d+',x['bounds'])));X,Y=str((q[0]+q[2])//2),str((q[1]+q[3])//2)
  sh('shell','input','swipe',X,Y,X,Y,'900');time.sleep(2);shot('mantener');tap('button1',2,False);break
time.sleep(35);ls();shot('serie-lista')
tap('Capitulo 1',12);shot('capitulo')
sh('shell','settings','put','system','accelerometer_rotation','0')
