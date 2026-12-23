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
def ver():print('VERSION',sh('shell','dumpsys','package','com.nexumid.iptv.sbc').decode().split('versionName=')[1][:8].strip())
def abrir():sh('shell','am','force-stop','com.nexumid.iptv.sbc');sh('shell','am','start','-n','com.nexumid.iptv.sbc/com.nexumid.iptv.ui.SplashActivity');time.sleep(16)
ver();abrir();shot('viejo');print(texts()[:300])
print(sh('install','-r','nueva.apk').decode());ver()
abrir();shot('cartel-tv');print(texts()[:300]);tap('Genial',3);shot('menu-nuevo');leak('menu')
abrir();print('segunda vez:',texts()[:160]);shot('segunda')
tap('tileLive',8);tap('Canal Bueno',12);shot('canal')

print('=== celular vertical')
sh('uninstall','com.nexumid.iptv.sbc');print(sh('install','nexumid-iptv/apk/NexumID-IPTV-SBC-2.5.0.apk').decode())
sh('shell','am','start','-n','com.nexumid.iptv.sbc/com.nexumid.iptv.ui.SplashActivity');time.sleep(14)
tap('optMobile',4);tap('etServer',1)
for v in ['http://10.0.2.2:8080','clienteprueba77','clavesecreta88']:
 sh('shell','input','text',v);time.sleep(1);sh('shell','input','keyevent','66');time.sleep(1)
tap('btnLogin',12);print(sh('install','-r','nueva.apk').decode());ver()
abrir();shot('cartel-celular');tap('Genial',3);shot('menu-celular')
