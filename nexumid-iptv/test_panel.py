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
 page.set_default_timeout(6000)
 page.on('dialog',lambda d:d.accept())
 page.on('pageerror',lambda e:print(str(e)))
 writes={}
 def mock(r):
  if r.request.method=='PUT':
   name=r.request.url.split('/contents/')[1]
   writes[name]=base64.b64decode(r.request.post_data_json['content'])
   return r.fulfill(status=201,json={'content':{'sha':'sample'}})
  name=r.request.url.split('/contents/')[1].split('?')[0]
  if name in writes:return r.fulfill(json={'sha':'sample','content':base64.b64encode(writes[name]).decode()})
  r.fulfill(status=404,json={})
 page.route('https://api.github.com/**',mock)
 page.goto((Path(__file__).parent/'panel/index.html').resolve().as_uri())
 page.locator('#importer').set_input_files(sys.argv[1])
 page.locator('#clients option').nth(1).wait_for(state='attached')
 print('registros',page.locator('#clients option').count()-1)
 page.locator('#directory button').first.click()
 page.locator('summary').click()
 page.fill('#token','demo-local')
 page.fill('#code','NX-AA234-56789')
 page.fill('#client','demo')
 page.fill('#expiry','2030-01-02')
 page.fill('.server','https://demo.invalid')
 page.fill('.user','fixture')
 page.fill('.pass','test-only')
 page.click('#publish')
 page.locator('#status').filter(has_text='publicada').wait_for()
 name='activaciones/'+hashlib.sha256(('nexumid-activacion:'+code).encode()).hexdigest()[:32]+'.json'
 def decrypt():
  d=json.loads(writes[name]);bs=base64.b64decode
  key=hashlib.pbkdf2_hmac('sha256',code.encode(),bs(d['salt']),d['iter'],32)
  return json.loads(AESGCM(key).decrypt(bs(d['iv']),bs(d['data']),None))
 assert decrypt()['lists'][0]['pass']=='test-only' and decrypt()['expires']==1893639599000,decrypt()['expires']
 page.fill('#expiry','2031-04-20')
 page.fill('#client','Cambio de nombre')
 page.click('#dateOnly')
 page.locator('#status').filter(has_text='Fecha publicada').wait_for()
 assert decrypt()['lists'][0]['pass']=='test-only'
 assert decrypt()['expires']>1900000000000
 page.reload()
 page.fill('#search','Cambio de nombre')
 assert page.locator('#directory button').count()==1
 page.locator('#directory button').click()
 assert page.input_value('#expiry')=='2031-04-20'
 assert not page.input_value('#token')
 page.locator('summary').click()
 page.fill('#token','demo-local')
 page.click('#load')
 page.locator('#status').filter(has_text='Datos cargados').wait_for()
 assert page.input_value('.pass')=='test-only'
 page.fill('.user','changed')
 page.click('#publish')
 page.locator('#status').filter(has_text='Activación publicada').wait_for()
 assert decrypt()['lists'][0]['user']=='changed'
 page.click('#revoke')
 page.locator('#status').filter(has_text='Desactivación').wait_for()
 assert decrypt()['expires']==1 and not decrypt()['lists']
 page.fill('#expiry','2031-04-23')
 page.fill('.server','https://demo.invalid')
 page.fill('.user','test')
 page.fill('.pass','new')
 page.click('#publish')
 page.locator('#status').filter(has_text='Activación publicada').wait_for()
 assert decrypt()['lists'][0]['pass']=='new'
 page.click('#delete')
 page.locator('#status').filter(has_text='cliente eliminado').wait_for()
 assert decrypt()['expires']==1
 page.reload()
 assert code not in page.evaluate("Object.keys(index)")
 page.locator('summary').click()
 page.fill('#token','demo-local')
 page.click('#themes')
 b=BytesIO();Image.new('RGB',(320,180),'#23799a').save(b,'PNG')
 for field in ['mobile','tv']:
  page.locator('#'+field).set_input_files(dict(name='test.png',mimeType='image/png',buffer=b.getvalue()))
  page.locator('#'+field+'Prev[src]').wait_for()
 page.click('#apply')
 page.locator('#status').filter(has_text='Fondo publicado').wait_for()
 data=json.loads(writes['updates/fondo.json'])
 for field,size in [('tv',(1280,720)),('mobile',(720,1280))]:
  assert Image.open(BytesIO(writes[data[field]])).size==size
 page.click('#reset')
 page.locator('#status').filter(has_text='original seleccionado').wait_for()
 assert not json.loads(writes['updates/fondo.json'])['enabled']
 assert page.evaluate('document.body.scrollWidth<=innerWidth')
 print('OK. Activación, descifrado, revocación, dos formatos de fondo y restauración. GitHub simulado.')
 browser.close()
