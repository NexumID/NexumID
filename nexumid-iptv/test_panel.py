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
  r.fulfill(status=404,json={})
 page.route('https://api.github.com/**',mock)
 page.goto((Path(__file__).parent/'panel/index.html').resolve().as_uri())
 page.locator('#importer').set_input_files(sys.argv[1])
 page.locator('#clients option').nth(1).wait_for(state='attached')
 print('registros',page.locator('#clients option').count()-1)
 page.select_option('#clients',index=1)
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
 page.click('#revoke')
 page.locator('#status').filter(has_text='Desactivación').wait_for()
 assert decrypt()['expires']==1 and not decrypt()['lists']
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
