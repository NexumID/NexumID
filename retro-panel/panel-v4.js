'use strict';
const REPO='NexumID/retro-juegos', API='https://api.github.com/repos/'+REPO, MAX_ROM=64*1024*1024, MAX_TOTAL=512*1024*1024, MAX_ENTRIES=1000;
const formats={auto:['smc','sfc','fig','swc','zip'],snes:['smc','sfc','fig','swc'],neogeo:['zip'],arcade:['zip'],bios:['zip']};
const $=id=>document.getElementById(id);
let token='',catalog=null,sha='',pending=[],rejected=[],busy=false;
const fmt=n=>Number.isFinite(n)?(n/1048576).toFixed(2)+' MB':'—';
const ext=name=>base(name).includes('.')?base(name).split('.').pop().toLowerCase():'';
const base=name=>name.split('/').pop().split('\\').pop();
const nameOf=name=>base(name).replace(/\.[^.]+$/,'').replace(/_/g,' ').trim();
async function snesHeader(data){if(data.size<32768)return false;const h=data.size%1024===512?512:0;if((data.size-h)%1024)return false;for(const p of [0x7fc0,0xffc0,0x40ffc0]){if(p+h+32>data.size)continue;const b=new DataView(await data.slice(p+h,p+h+32).arrayBuffer());const mode=b.getUint8(21),a=b.getUint16(28,true),c=b.getUint16(30,true);if([0x20,0x21,0x22,0x23,0x25,0x30,0x31,0x32,0x35,0x3a].includes(mode)&&a&&c&&(a^c)===0xffff)return true}return false}
const hash=async b=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',b))).map(x=>x.toString(16).padStart(2,'0')).join('');
const bytes64=str=>{const b=new TextEncoder().encode(str);let t='';for(let i=0;i<b.length;i+=8192)t+=String.fromCharCode(...b.subarray(i,i+8192));return btoa(t)};
const from64=s=>new TextDecoder().decode(Uint8Array.from(atob(s),x=>x.charCodeAt(0)));
function say(msg,error=false){$('status').textContent=msg;$('status').className=error?'error':''}
function cell(tr,value){let td=document.createElement('td');td.textContent=value;tr.append(td);return td}
function publishBlocker(){if(busy)return 'Operación en curso…';if(!token||!catalog)return 'Conecta el repositorio.';if(!pending.length)return 'Selecciona y analiza archivos válidos.';if(!pending.some(x=>!x.duplicate))return 'Todos los archivos válidos ya están en el catálogo.';if(!$('rights').checked)return 'Confirma que tienes autorización para distribuir los archivos.';if(!$('license').value.trim())return 'Indica la licencia o autorización real de distribución.';return ''}
function controls(){for(const id of ['token','connect','disconnect','refresh','files','system','mode','license','rights','scan','clear'])$(id).disabled=busy||(['disconnect','refresh'].includes(id)&&!token);const blocker=publishBlocker();$('publish').disabled=Boolean(blocker);$('publish-help').textContent=blocker||'Listo para publicar los archivos nuevos.';for(const btn of $('catalog').querySelectorAll('button'))btn.disabled=busy||!token}
function setBusy(v){busy=v;controls()}
const sleep=ms=>new Promise(r=>setTimeout(r,ms));
class GitHubError extends Error{constructor(message,status=0){super(message);this.status=status}}
function retryable(e){return !e.status||[408,429,500,502,503,504].includes(e.status)}
async function request(url,options={}){
 if(!token)throw Error('Conecta GitHub primero');
 const method=options.method||'GET',headers={Accept:'application/vnd.github+json',Authorization:'Bearer '+token,...options.headers};
 if(options.body&&typeof options.body==='string')headers['Content-Type']='application/json';
 const upload=url.startsWith('https://uploads.github.com/'), attempts=method==='GET'?3:1;
 for(let i=0;i<attempts;i++){
  const abort=new AbortController(),timer=setTimeout(()=>abort.abort(),upload?180000:45000);
  try{
   let res=await fetch(url,{...options,headers,cache:'no-store',credentials:'omit',redirect:'error',signal:abort.signal});
   if(!res.ok){let body={};try{body=await res.json()}catch{}throw new GitHubError('GitHub '+res.status+': '+(body.message||res.statusText),res.status)}
   return res.status===204?null:await res.json();
  }catch(error){
   const e=error instanceof GitHubError?error:new GitHubError((error.name==='AbortError'?'Tiempo límite agotado':'No se pudo establecer la conexión')+' con '+(upload?'uploads.github.com (subida de archivos)':'api.github.com')+'. Comprueba internet o bloqueo del navegador.');
   if(i+1===attempts||!retryable(e))throw e;
   await sleep(1000*(2**i));
  }finally{clearTimeout(timer)}
 }
}
async function releaseAssets(id){let out=[];for(let page=1;page<=11;page++){const a=await request(API+'/releases/'+id+'/assets?per_page=100&page='+page);if(!Array.isArray(a))throw Error('Respuesta de activos inválida');out.push(...a);if(a.length<100)return out}throw Error('Demasiados activos; revisa el release.')}
async function lookupRelease(tag){for(let page=1;page<=5;page++){const a=await request(API+'/releases?per_page=100&page='+page);const found=a.find(x=>x.tag_name===tag);if(found)return found;if(a.length<100)return null}throw Error('No se pudo confirmar si existe el lote. Revisa GitHub.')}
function jobRead(key){try{return JSON.parse(sessionStorage.getItem(key)||'null')}catch{return null}}
function jobSave(key,job){try{sessionStorage.setItem(key,JSON.stringify(job))}catch{}}
function jobClear(key){try{sessionStorage.removeItem(key)}catch{}}
function validAsset(a,p,tag){return a&&a.state==='uploaded'&&a.size===p.size&&a.name===p.assetName&&a.label==='sha256:'+p.sha256&&typeof a.browser_download_url==='string'&&a.browser_download_url.startsWith('https://github.com/'+REPO+'/releases/download/'+tag+'/')&&(!a.digest||a.digest==='sha256:'+p.sha256)}
async function uploadOne(release,p,existing){
 const label='sha256:'+p.sha256,upload=release.upload_url.split('{')[0];
 if(!upload.startsWith('https://uploads.github.com/repos/'+REPO+'/releases/'))throw Error('URL de carga inesperada');
 for(let i=0;i<3;i++){
  let a=existing.find(x=>x.name===p.assetName);
  if(a){if(validAsset(a,p,release.tag_name))return a;throw Error('Existe un activo sin integridad confirmada: '+p.assetName+'. Revisa el release antes de reintentar.')}
  try{
   a=await request(upload+'?name='+encodeURIComponent(p.assetName)+'&label='+encodeURIComponent(label),{method:'POST',headers:{'Content-Type':'application/octet-stream'},body:p.data});
   if(!validAsset(a,p,release.tag_name))throw new GitHubError('GitHub no confirmó la integridad de '+p.name,422);return a;
  }catch(e){if(!retryable(e)&&e.status!==422)throw e;existing=await releaseAssets(release.id);a=existing.find(x=>x.name===p.assetName);if(validAsset(a,p,release.tag_name))return a;if(a)throw Error('Subida incompleta o activo inesperado: '+p.assetName+'. Revisa GitHub.');if(i===2)throw e;await sleep(1000*(2**i))}
 }
}
async function getCatalog(){const file=await request(API+'/contents/catalogo.json?ref=main');const data=JSON.parse(from64(file.content));if(!data||!Array.isArray(data.games)||data.games.some(g=>!g||typeof g.name!=='string'||typeof g.system!=='string'||typeof g.rom!=='string'))throw Error('Formato del catálogo no reconocido; no se modificará.');catalog=data;sha=file.sha;renderCatalog();renderPreview();return data}
function renderCatalog(){const rows=$('catalog');rows.replaceChildren();$('stats').replaceChildren();if(!catalog)return;const counts={Total:catalog.games.length};if(catalog.bios?.neogeo)counts['BIOS Neo Geo']=1;for(const g of catalog.games)counts[g.system]=(counts[g.system]||0)+1;for(const [k,v] of Object.entries(counts)){const el=document.createElement('span');el.className='stat';el.textContent=k.toUpperCase()+' · '+v;$('stats').append(el)}const q=$('search').value.toLowerCase();for(const g of catalog.games){if(!(g.name+' '+g.system).toLowerCase().includes(q))continue;const tr=document.createElement('tr');cell(tr,g.name);cell(tr,g.system.toUpperCase());cell(tr,fmt(g.size));const td=cell(tr,'');const b=document.createElement('button');b.className='danger';b.textContent='Quitar';b.onclick=()=>remove(g);b.disabled=busy||!token;td.append(b);rows.append(tr)}}
function isDuplicate(x,games){return games.some(g=>g.system===x.system&&(g.sha256===x.sha256||g.name.trim().toLowerCase()===x.name.trim().toLowerCase()||(x.assetName&&x.assetName.toLowerCase()===base(g.assetName||g.rom||'').toLowerCase())))}
function rejectFile(name,error,size){rejected.push({name,reason:error.message||String(error),size});}
function renderPreview(){const rows=$('preview');rows.replaceChildren();const seen=[];for(const p of pending){p.duplicate=p.system==='bios'?Boolean(catalog?.bios?.neogeo?.sha256===p.sha256||seen.some(g=>g.system==='bios')):isDuplicate(p,[...(catalog?.games||[]),...seen]);seen.push(p);const tr=document.createElement('tr');cell(tr,p.name);cell(tr,p.system.toUpperCase());cell(tr,fmt(p.size));cell(tr,p.duplicate?'Duplicado: se omite':'Listo');rows.append(tr)}for(const p of rejected){const tr=document.createElement('tr');cell(tr,p.name);cell(tr,'—');cell(tr,fmt(p.size));const td=cell(tr,'Rechazado: '+p.reason);td.className='error';rows.append(tr)}$('summary').textContent=pending.length||rejected.length?pending.length+' válidos · '+pending.filter(x=>!x.duplicate).length+' nuevos · '+rejected.length+' rechazados · '+fmt(pending.reduce((s,x)=>s+x.size,0)):'Sin archivos analizados.';controls()}
function reset(){pending=[];rejected=[];$('files').value='';renderPreview()}
function updateHint(){const system=$('system').value;const mode=$('mode').value;$('compat').hidden=system==='snes';$('hint').textContent=mode==='bundle'?'ZIP exterior con archivos '+formats[system].map(x=>'.'+x).join(', ')+'. Máximo 512 MB por lote.':'Formatos: '+formats[system].map(x=>'.'+x).join(', ')+'. Para Neo Geo o Arcade el ZIP de cada juego se conserva intacto.';$('files').accept=mode==='bundle'?'.zip':mode==='auto'?Array.from(new Set(['.zip',...formats[system].map(x=>'.'+x)])).join(','):formats[system].map(x=>'.'+x).join(',');reset()}
const CRC_TABLE=Uint32Array.from({length:256},(_,i)=>{for(let j=0;j<8;j++)i=i&1?0xedb88320^(i>>>1):i>>>1;return i>>>0});
function crc32(b){let c=0xffffffff;for(let i=0;i<b.length;i++)c=(c>>>8)^CRC_TABLE[(c^b[i])&255];return (c^0xffffffff)>>>0}
async function unzip(file,allowed,maxOutput=MAX_TOTAL){if(file.size>MAX_TOTAL)throw Error('ZIP supera 512 MB');const tail=new Uint8Array(await file.slice(Math.max(0,file.size-65557)).arrayBuffer()),tv=new DataView(tail.buffer);let e=-1;for(let i=tail.length-22;i>=0;i--)if(tv.getUint32(i,true)===0x06054b50&&i+22+tv.getUint16(i+20,true)===tail.length){e=i;break}if(e<0)throw Error('ZIP inválido');const count=tv.getUint16(e+10,true), cs=tv.getUint32(e+12,true),co=tv.getUint32(e+16,true);if(tv.getUint16(e+4,true)||tv.getUint16(e+6,true)||tv.getUint16(e+8,true)!==count||count>MAX_ENTRIES||cs>16*1024*1024||co+cs>file.size-tail.length+e)throw Error('ZIP múltiple, ZIP64 o demasiado grande no admitido');const dir=new Uint8Array(await file.slice(co,co+cs).arrayBuffer()),dv=new DataView(dir.buffer);let o=0,total=0;const entries=[];for(let i=0;i<count;i++){if(o+46>dir.length||dv.getUint32(o,true)!==0x02014b50)throw Error('Directorio ZIP inválido');const flags=dv.getUint16(o+8,true),method=dv.getUint16(o+10,true),crc=dv.getUint32(o+16,true),compressed=dv.getUint32(o+20,true),size=dv.getUint32(o+24,true),nl=dv.getUint16(o+28,true),xl=dv.getUint16(o+30,true),cl=dv.getUint16(o+32,true),offset=dv.getUint32(o+42,true);if(o+46+nl+xl+cl>dir.length)throw Error('Entrada ZIP truncada');const name=new TextDecoder().decode(dir.subarray(o+46,o+46+nl));o+=46+nl+xl+cl;if(name.endsWith('/')||name.startsWith('__MACOSX/')||base(name).startsWith('.')||!allowed.includes(ext(name)))continue;if(!base(name)||name.includes('\0')||flags&1||![0,8].includes(method)||!size||size>MAX_ROM||compressed>MAX_ROM||offset+30>co||total+size>maxOutput){rejectFile(base(name),Error('Entrada ZIP incompatible o supera los límites'),size);continue;}total+=size;entries.push({name,offset,compressed,size,method,crc,flags})}const out=[];for(const ent of entries){try{let local=new DataView(await file.slice(ent.offset,ent.offset+30).arrayBuffer());if(local.getUint32(0,true)!==0x04034b50||local.getUint16(8,true)!==ent.method)throw Error('Cabecera ZIP inválida');const start=ent.offset+30+local.getUint16(26,true)+local.getUint16(28,true);if(start+ent.compressed>co)throw Error('Datos ZIP fuera de límites');let data=file.slice(start,start+ent.compressed);if(ent.method===8){const reader=data.stream().pipeThrough(new DecompressionStream('deflate-raw')).getReader();let parts=[],size=0;try{while(true){const {value,done}=await reader.read();if(done)break;size+=value.byteLength;if(size>ent.size)throw Error('ZIP excede tamaño declarado');parts.push(value)}}finally{await reader.cancel().catch(()=>{})}data=new Blob(parts)}if(data.size!==ent.size)throw Error('Tamaño ZIP incorrecto');const bytes=new Uint8Array(await data.arrayBuffer());if(crc32(bytes)!==ent.crc)throw Error('CRC incorrecto: '+base(ent.name));out.push({name:base(ent.name),data});}catch(error){rejectFile(base(ent.name),error,ent.size)}}return out}
async function validateBios(data){if(data.size>16*1024*1024)throw Error('BIOS demasiado grande');const a=new Uint8Array(await data.arrayBuffer()),v=new DataView(a.buffer);let e=-1;for(let i=a.length-22;i>=Math.max(0,a.length-65557);i--)if(v.getUint32(i,true)===0x06054b50&&i+22+v.getUint16(i+20,true)===a.length){e=i;break}if(e<0)throw Error('BIOS ZIP inválida');const count=v.getUint16(e+10,true),end=v.getUint32(e+12,true)+v.getUint32(e+16,true);let o=v.getUint32(e+16,true);if(count>MAX_ENTRIES||end>e||v.getUint16(e+4,true)||v.getUint16(e+6,true))throw Error('BIOS ZIP incompatible');let crc=new Set();for(let i=0;i<count;i++){if(o+46>end||v.getUint32(o,true)!==0x02014b50)throw Error('BIOS ZIP dañada');crc.add(v.getUint32(o+16,true));o+=46+v.getUint16(o+28,true)+v.getUint16(o+30,true)+v.getUint16(o+32,true)}if(o!==end||![0x5a86cff2,0xc2ea0cfd,0x94416d67,0x9036d879].every(x=>crc.has(x)))throw Error('La BIOS no contiene todas las piezas que exige el motor');}
async function scan(){setBusy(true);pending=[];rejected=[];try{const chosen=$('system').value,allowed=formats[chosen];const files=[...$('files').files];if(!files.length)throw Error('Selecciona archivos.');if(files.length>MAX_ENTRIES||files.reduce((s,f)=>s+f.size,0)>MAX_TOTAL)throw Error('Lote demasiado grande.');let total=0,processed=0;const result=[];for(const file of files){say('Analizando '+file.name);let entries;try{const mode=$('mode').value, stem=base(file.name).replace(/\.[^.]+$/,'').toLowerCase();if(mode==='bundle'||(mode==='auto'&&ext(file.name)==='zip'&&stem!=='neogeo'&&!ARCADE_SETS[stem])){if(ext(file.name)!=='zip')throw Error('Selecciona un ZIP exterior.');entries=await unzip(file,allowed,MAX_TOTAL-total)}else{if(!allowed.includes(ext(file.name))||!file.size||file.size>MAX_ROM)throw Error('Archivo incompatible: '+file.name);entries=[{name:file.name,data:file}]} }catch(error){rejectFile(file.name,error,file.size);continue;}for(const e of entries){if(total+e.data.size>MAX_TOTAL||processed>=MAX_ENTRIES){rejectFile(e.name,Error('Límite del lote alcanzado'),e.data.size);break;}total+=e.data.size;processed++;try{const set=base(e.name).replace(/\.[^.]+$/,'').toLowerCase(),system=ext(e.name)==='zip'?(set==='neogeo'?'bios':ARCADE_SETS[set]):'snes';if(!system|| (chosen!=='auto'&&system!==chosen))throw Error('ROMset no reconocido o consola incorrecta: '+e.name);if(system==='snes'&&(e.data.size<32768||e.data.size>16*1024*1024))throw Error('Tamaño SNES fuera de rango: '+e.name);if(system==='snes'&&['fig','swc'].includes(ext(e.name))&&!await snesHeader(e.data))throw Error('Cabecera SNES inválida: '+e.name);if(['arcade','neogeo','bios'].includes(system)){const head=new Uint8Array(await e.data.slice(0,4).arrayBuffer());if(head[0]!==80||head[1]!==75||head[2]!==3||head[3]!==4)throw Error('ROM ZIP inválida: '+e.name)}if(system==='bios')await validateBios(e.data);const digest=await hash(await e.data.arrayBuffer());const name=system==='bios'?'BIOS Neo Geo':nameOf(e.name);if(!name)throw Error('Archivo sin nombre');const arcade=['arcade','neogeo','bios'].includes(system);if(arcade&&!/^[A-Za-z0-9_-]+\.zip$/.test(e.name))throw Error('Neo Geo/Arcade requiere el nombre original del set, por ejemplo demo.zip: '+e.name);const assetName=arcade?e.name.toLowerCase():e.name.replace(/[^A-Za-z0-9._()-]/g,'.').replace(/\.(fig|swc)$/i,'.smc');result.push({name,system,size:e.data.size,sha256:digest,extension:ext(e.name),originalName:e.name,assetName,data:e.data})}catch(error){rejectFile(e.name,error,e.data.size)}}}pending=result;if(!result.length){say('No se encontraron ROM compatibles. Revisa los archivos rechazados.',true)}else{say('Análisis terminado: '+result.length+' válidos, '+rejected.length+' rechazados. Revisa antes de publicar.')}}catch(e){say(e.message,true)}finally{setBusy(false);renderPreview()}}
async function writeCatalog(next,expectedSha,message){return request(API+'/contents/catalogo.json',{method:'PUT',body:JSON.stringify({message,branch:'main',sha:expectedSha,content:bytes64(JSON.stringify(next,null,2)+'\n')})})}
async function publish(){
 if(publishBlocker())return;const license=$('license').value.trim();
 if(!confirm('Publicar únicamente los juegos autorizados en el repositorio público de GitHub?'))return;
 setBusy(true);let release=null,key='',job=null,committed=false;
 try{
  const signature=await hash(new TextEncoder().encode(JSON.stringify({license,files:pending.map(p=>[p.system,p.assetName,p.sha256]).sort()})));
  key='retro-upload-v4-'+signature;
  job=jobRead(key);
  await getCatalog();
  const todo=pending.filter(p=>!p.duplicate);
  if(!todo.length){jobClear(key);say('Los juegos seleccionados ya están publicados.');$('progress').value=100;return}
  if(!job){job={tag:'retro-'+new Date().toISOString().replace(/[^0-9]/g,'')+'-'+crypto.randomUUID().slice(0,8),id:null};jobSave(key,job)}
  say('Comprobando lote '+job.tag+'…');
  if(job.id){release=await request(API+'/releases/'+job.id);if(release.tag_name!==job.tag)throw Error('El identificador del lote no coincide.')}
  else{
   release=await lookupRelease(job.tag);
   if(!release){
    try{release=await request(API+'/releases',{method:'POST',body:JSON.stringify({tag_name:job.tag,target_commitish:'main',name:'Smart Box Retro · '+job.tag,draft:true,body:'Importación autorizada desde el panel Smart Box Retro.'})})}
    catch(e){if(!retryable(e))throw e;release=await lookupRelease(job.tag);if(!release)throw e;}
   }
   job.id=release.id;jobSave(key,job)
  }
  const existing=await releaseAssets(release.id),games=[];
  for(let i=0;i<todo.length;i++){
   const p=todo[i];say('Archivo '+(i+1)+' de '+todo.length+' · '+p.name+' (comprobando o subiendo)');
   const a=await uploadOne(release,p,existing);
   games.push({name:p.name,system:p.system,rom:a.browser_download_url,size:p.size,sha256:p.sha256,license});
   $('progress').value=90*(i+1)/todo.length;
  }
  await getCatalog();
  const additions=games.filter(g=>g.system==='bios'?catalog.bios?.neogeo?.sha256!==g.sha256:!isDuplicate(g,catalog.games));
  if(additions.length!==games.length)throw Error('El catálogo cambió durante la carga. Reintenta para confirmar el estado.');
  if(release.draft)await request(API+'/releases/'+release.id,{method:'PATCH',body:JSON.stringify({draft:false,make_latest:'false'})});
  const bios=games.find(g=>g.system==='bios'),next={...catalog,games:[...catalog.games,...games.filter(g=>g.system!=='bios')]};
  if(bios)next.bios={...catalog.bios,neogeo:{url:bios.rom,size:bios.size,sha256:bios.sha256,license:bios.license}};
  await writeCatalog(next,sha,'Importa '+games.length+' archivos autorizados');
  committed=true;jobClear(key);pending=[];$('files').value='';$('progress').value=100;
  await getCatalog();say(games.length+' archivos publicados correctamente.')
 }catch(e){
  let extra=committed?' El catálogo fue guardado, pero no se pudo recargar.':job?' Lote conservado: '+job.tag+'. En esta misma pestaña, vuelve a pulsar Publicar con los mismos archivos y licencia; los activos ya confirmados se reutilizarán.':'';
  say(e.message+extra,true)
 }finally{setBusy(false);renderPreview()}
}
async function remove(game){if(!confirm('¿Quitar '+game.name+' del catálogo remoto?'))return;setBusy(true);try{await getCatalog();const i=catalog.games.findIndex(g=>g.rom===game.rom&&g.system===game.system&&g.name===game.name);if(i<0)throw Error('El juego ya no está en el catálogo.');const games=catalog.games.slice();games.splice(i,1);await writeCatalog({...catalog,games},sha,'Quita juego del catálogo');await getCatalog();say('Juego retirado del catálogo. El archivo permanece en el release.')}catch(e){say(e.message,true)}finally{setBusy(false)}}
$('connect').onclick=async()=>{token=$('token').value.trim();$('token').value='';if(!token){say('Ingresa el token.',true);return}setBusy(true);try{await getCatalog();say('Catálogo conectado. Permiso de escritura se comprobará al publicar.')}catch(e){token='';catalog=null;sha='';renderCatalog();say(e.message,true)}finally{setBusy(false)}};
$('disconnect').onclick=()=>{token='';catalog=null;sha='';$('token').value='';renderCatalog();renderPreview();say('Sesión desconectada.');controls()};
$('refresh').onclick=async()=>{setBusy(true);try{await getCatalog();say('Catálogo actualizado.')}catch(e){say(e.message,true)}finally{setBusy(false)}};
$('panel-version').textContent='Panel v4 · activo';$('system').onchange=updateHint;$('mode').onchange=updateHint;$('files').onchange=()=>{pending=[];rejected=[];renderPreview()};$('scan').onclick=scan;$('clear').onclick=reset;$('publish').onclick=publish;$('license').oninput=controls;$('rights').onchange=controls;$('search').oninput=renderCatalog;updateHint();
