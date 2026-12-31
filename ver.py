import subprocess as S,re,time,os
os.makedirs('cap',exist_ok=True)
def sh(*a,b=False): r=S.run(['adb',*a],capture_output=True); return r.stdout if b else r.stdout.decode(errors='ignore')
P='cl.smartboxconnect.boxi'; log=open('cap/log.txt','w')
def pic(n): time.sleep(1.5); open(f'cap/{n}.png','wb').write(sh('exec-out','screencap','-p',b=True))
def tap(t,last=False):
    sh('shell','uiautomator','dump','/sdcard/u.xml'); x=sh('shell','cat','/sdcard/u.xml')
    m=re.findall(r'(?:text|content-desc)="'+re.escape(t)+r'"[^>]*?bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"',x)
    if not m: print('NO ENCONTRADO',t,file=log); return
    a,b,c,d=map(int,m[-1 if last else 0]); sh('shell','input','tap',str((a+c)//2),str((b+d)//2)); time.sleep(1.5)
def back(): sh('shell','input','keyevent','4'); time.sleep(1)
print(sh('root')); time.sleep(4); sh('wait-for-device')
# Actualizar encima de la versión actual, con datos
S.run('git fetch -q --depth 1 origin boxibot && git show FETCH_HEAD:apk/BoxiBot.apk > /tmp/v.apk',shell=True)
print('viejo',sh('install','/tmp/v.apk'),file=log); sh('shell','monkey','-p',P,'1'); time.sleep(6)
tap('Ajustes',True); tap('Respuestas',True); time.sleep(2); sh('shell','am','force-stop',P)
import json
base={"options":[{"code":"1","title":"No me funciona","keywords":"no funciona","reply":"Hola","subQuestion":"Que falla","subs":[{"code":"1","title":"Otra aplicación","reply":"x","handoff":True}]},{"code":"2","title":"Precios","keywords":"precio","reply":"TV box: $34.990\nNexumID IPTV: $3.000/mes"},{"code":"3","title":"Horario","keywords":"horario","reply":"mio"}],"blocked":["Contacto %02d"%i for i in range(1,31)]}
esc=json.dumps(base,ensure_ascii=False).replace('&','&amp;').replace('"','&quot;').replace('<','&lt;')
t=int((time.time()+7200)*1000)
def put(n,k,v):
    open('/tmp/p.xml','w').write(f"<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n<map>\n<string name=\"{k}\">{v}</string>\n</map>\n")
    d=f'/data/data/{P}/shared_prefs'; sh('shell','mkdir','-p',d); sh('push','/tmp/p.xml',f'{d}/{n}.xml'); u=sh('shell','stat','-c','%U',f'/data/data/{P}').strip(); sh('shell','chown','-R',f'{u}:{u}',d); sh('shell','restorecon','-R',d)
put('boxi_config','config',esc)
put('boxi_state','paused',json.dumps({"Rodrigo Prueba":t}).replace('"','&quot;'))
print('nuevo',sh('install','-r','apk/BoxiBot.apk'),file=log)
sh('logcat','-c'); sh('shell','monkey','-p',P,'1'); time.sleep(6); pic('01-inicio')
tap('Clientes',True); pic('02-pausa'); tap('Visitas'); pic('03-visitas'); tap('Nunca'); pic('04-nunca')
tap('Buscar o agregar nombre'); sh('shell','input','text','07'); pic('05-buscar-nunca'); back()
tap('Respuestas',True); pic('06-respuestas'); tap('Cargar en Boxi'); pic('07-confirma'); tap('Cargar'); pic('08-cargado')
tap('Precios y servicios'); pic('09-precios'); back()
tap('Probar',True); pic('10-probar')
tap('Ajustes',True); pic('11-ajustes'); 
for i,n in enumerate(['Cuando entro yo','A quién le responde','Horario','Cerebro con IA','Respaldo']): tap(n); pic(f'12-{i}'); back()
tap('Buscar un ajuste'); sh('shell','input','text','domicilio'); pic('13-buscar'); back(); back()
sh('shell','am','force-stop',P); sh('shell','monkey','-p',P,'1'); time.sleep(4); tap('Respuestas',True); pic('14-reinicio')
print(sh('shell','cat',f'/data/data/{P}/shared_prefs/boxi_config.xml')[:6000],file=log)
print(sh('logcat','-d','-s','AndroidRuntime:E'),file=log); log.close()
