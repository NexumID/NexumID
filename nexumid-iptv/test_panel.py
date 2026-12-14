import os
from pathlib import Path
import base64,hashlib,json,sys
from playwright.sync_api import sync_playwright
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from io import BytesIO
from PIL import Image
code='AA23456789'
with sync_playwright() as p:
 browser=p.chromium.launch(executable_path=os.getenv('CHROME'),args=['--no-sandbox'])
 page=browser.new_page(viewport={'width':380,'height':790},timezone_id='America/Santiago')
 page.set_default_timeout(8000)
 page.on('dialog',lambda d:d.accept())
 errors=[]
 page.on('pageerror',lambda e:errors.append(str(e)))
 writes={}
 def mock(r):
  if r.request.method=='PUT':
   name=r.request.url.split('/contents/')[1]
   writes[name]=base64.b64decode(r.request.post_data_json['content'])
   return r.fulfill(status=201,json={'content':{'sha':'sample'}})
  name=r.request.url.split('/contents/')[1].split('?')[0]
  if name in writes:return r.fulfill(json={'sha':'sample','content':base64.b64encode(writes[name]).decode()})
  if name=='updates/fondo.json':return r.fulfill(json={'sha':'s0','content':base64.b64encode(b'{"enabled":false}').decode()})
  r.fulfill(status=404,json={})
 page.route('https://api.github.com/**',mock)
 page.goto((Path(__file__).parent/'panel/index.html').resolve().as_uri())
 def connect():
  page.click('#tabA');page.fill('#token','demo-local');page.click('#verify')
  page.locator('#gh.on').wait_for()
 def status(text):page.locator('#status').filter(has_text=text).wait_for()
 connect()
 page.locator('#importer').set_input_files(sys.argv[1])
 status('importados')
 print('registros',page.locator('#list .item').count())
 page.locator('#list .item').first.click()
 assert page.is_visible('#edit') and not page.is_visible('#browse')
 page.click('#back')
 page.click('#new')
 assert page.is_visible('#conn .server') and not page.is_visible('#dateOnly')
 page.fill('#code','NX-AA234-56789')
 page.fill('#client','demo')
 page.fill('#expiry','2030-01-02')
 page.fill('.server','https://demo.invalid')
 page.fill('.user','fixture')
 page.fill('.pass','test-only')
 page.click('#publish')
 status('Activación publicada')
 name='activaciones/'+hashlib.sha256(('nexumid-activacion:'+code).encode()).hexdigest()[:32]+'.json'
 def decrypt():
  d=json.loads(writes[name]);bs=base64.b64decode
  key=hashlib.pbkdf2_hmac('sha256',code.encode(),bs(d['salt']),d['iter'],32)
  return json.loads(AESGCM(key).decrypt(bs(d['iv']),bs(d['data']),None))
 assert decrypt()['lists'][0]['pass']=='test-only' and decrypt()['expires']==1893639599000,decrypt()['expires']
 assert page.is_visible('#dateOnly')
 page.fill('#expiry','2031-04-20')
 page.click('#days30')
 assert page.input_value('#expiry')=='2031-05-20'
 page.fill('#client','Cambio de nombre')
 page.click('#dateOnly')
 status('Fecha renovada')
 assert decrypt()['lists'][0]['pass']=='test-only'
 assert decrypt()['expires']>1900000000000
 page.reload()
 assert not page.input_value('#token')
 page.fill('#search','Cambio de nombre')
 page.locator('#list .item').filter(has_text='Fixture').wait_for(state='detached')
 assert page.locator('#list .item').count()==1
 page.locator('#list .item').click()
 assert page.input_value('#expiry')=='2031-05-20'
 connect();page.click('#tabC')
 page.click('#conn summary')
 page.click('#load')
 status('Datos cargados')
 assert page.input_value('.pass')=='test-only'
 page.fill('.user','changed')
 page.click('#publish')
 status('Activación publicada')
 assert decrypt()['lists'][0]['user']=='changed'
 page.click('#more summary')
 page.click('#revoke')
 status('Desactivación')
 assert decrypt()['expires']==1 and not decrypt()['lists']
 page.fill('#expiry','2031-04-23')
 page.fill('.server','https://demo.invalid')
 page.fill('.user','test')
 page.fill('.pass','new')
 page.click('#publish')
 status('Activación publicada')
 assert decrypt()['lists'][0]['pass']=='new'
 page.click('#more summary')
 page.click('#delete')
 status('cliente eliminado')
 assert decrypt()['expires']==1 and page.is_visible('#browse')
 page.reload()
 assert code not in page.evaluate("Object.keys(index)")
 connect()
 page.click('#tabF')
 b=BytesIO();img=Image.new('RGB',(400,400),'#d01010');img.paste((16,16,208),(200,0,400,400));img.save(b,'PNG')
 page.locator('#img').set_input_files(dict(name='test.png',mimeType='image/png',buffer=b.getvalue()))
 status('Vista previa')
 assert 'pequeña' in page.text_content('#quality')
 page.fill('#mobilePos','0')
 page.click('#apply')
 status('Fondo publicado')
 data=json.loads(writes['updates/fondo.json'])
 assert data['enabled']
 for field,size in [('tv',(1920,1080)),('mobile',(1080,1920))]:
  im=Image.open(BytesIO(writes[data[field]]));assert im.size==size and im.format=='JPEG',(field,im.size)
  assert len(writes[data[field]])<=3000000
 r,g,bl=Image.open(BytesIO(writes[data['mobile']])).convert('RGB').getpixel((540,960))
 assert r>150 and bl<80,(r,g,bl)
 page.click('#reset')
 status('original seleccionado')
 assert not json.loads(writes['updates/fondo.json'])['enabled']
 for t in ['C','F','A']:
  page.click('#tab'+t);assert page.evaluate('document.body.scrollWidth<=innerWidth'),t
 assert not errors,errors
 print('OK. Alta, renovación, edición de listas, desactivación, baja, fondos 1920×1080 y 1080×1920 con encuadre, y vuelta al original. GitHub simulado.')
 browser.close()
