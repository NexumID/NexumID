'use strict';
// Ciclo del juego: inicio, aparición de enemigos, interacción, túneles, portal y rendimiento
{
const {M,V,clamp,lerp,ss,Geo,hex}=BX;const $=id=>document.getElementById(id);const R=BX.R,W=BX.World,P=BX.Player;
const G=BX.Game={state:'load',busy:false,time:0,day:.36,got:{},shake:0,stop:0,target:null,pad:false,sens:1,get free(){return G.state==='play'&&!G.busy},get playing(){return G.state==='play'&&!G.busy}};
/* tamaño y giro para celular */
function size(){const c=matchMedia('(pointer:coarse)').matches,rot=c&&innerHeight>innerWidth,w=rot?innerHeight:innerWidth,h=rot?innerWidth:innerHeight,s=$('stage');BX.stage={w,h,rot};s.style.width=w+'px';s.style.height=h+'px';s.classList.toggle('rot',rot);s.style.setProperty('--u',Math.min(w/900,h/430)+'px');if(c)touch(true);R.size()}
const touch=v=>{BX.Input.touch=v;document.body.classList.toggle('tactil',v)};
addEventListener('resize',size);addEventListener('touchstart',()=>touch(true),{passive:true});
/* fragmentos sueltos: rutas que invitan a explorar */
const LOOSE=[];{const L=(x0,z0,x1,z1,n,y=.7)=>{for(let i=0;i<n;i++)LOOSE.push([lerp(x0,x1,n>1?i/(n-1):0),y,lerp(z0,z1,n>1?i/(n-1):0)])};L(30,-6,14,-3.5,4);L(-44,-3,-120,-3,7);L(-3,-50,3,-118,6);L(56,2.5,116,3.5,6);L(125,12,125,72,6);L(-27.5,-56,-27.5,-70,2,2.2);L(-25.6,-70,-25.6,-56,2,5.4);L(-46,-54,-46,-70,3,13.8);L(12,-150,30,-164,4);L(34,-74,44,-74,3);L(50,-112,64,-100,3);L(-5,54,-5,112,6);L(-86,50,-81,92,4);L(72,80,104,80,4);L(62,110,72,110,2);L(-21,17,-21,17,1,1.7);LOOSE.push([64,6.0,83.4],[0,1.0,-9.1],[52,.7,-12])}
const CAVE=[[6,1],[8,1],[4,3],[6,5],[7,7],[9,7],[10,6],[11,2],[13,3],[15,3],[16,6]];
function populate(){BX.Enemies.clear();BX.Pickups.clear();const Q=BX.Quests.st,E=BX.Enemies.spawn;const f=Q.main.f;
  LOOSE.forEach((p,i)=>{if(!G.got['a'+i])BX.Pickups.add('fr',p[0],p[1],p[2],{n:4,id:'a'+i})});CAVE.forEach((c,i)=>{if(!G.got['c'+i]){const[x,z]=W.tun(...c);BX.Pickups.add('fr',x,.7,z,{n:6,id:'c'+i})}});
  if(!f.includes(0)){E('dron',-26,17);E('dron',-15,26)}if(!f.includes(1)){E('sombra',-43,-61,{fy:14,leash:13});E('dron',-37,-69,{fy:14,leash:13})}if(!f.includes(2)){E('centinela',27,-151);E('dron',22,-146);E('dron',28,-159)}
  if(Q.trans.e==='no'||Q.trans.p===0){E('dron',52,-84);E('dron',63,-97);E('centinela',57,-95)}
  if(Q.mika.e==='no'||Q.mika.p<2){const a=W.tun(4,5),b=W.tun(3,6),c=W.tun(6,5);E('sombra',a[0],a[1],{tag:'mika',leash:16});E('dron',b[0],b[1],{tag:'mika',leash:14});E('sombra',c[0]+1,c[1],{tag:'mika',leash:16})}
  {const a=W.tun(13,3),b=W.tun(16,5),c=W.tun(9,7);E('dron',...a,{leash:18});E('sombra',...b,{leash:18});E('dron',...c,{leash:16})}
  E('dron',-15,-92);E('dron',-10,-100);E('centinela',-98,-2);E('dron',-108,2);E('sombra',125,34);E('dron',125,64);E('dron',-84,72);
  E('centinela',108,84);E('dron',101,71);E('dron',76,82);E('sombra',66,97);E('centinela',112,103);
  if(!Q.boss){const g=E('guardian',...BX.Quests.ARENA);g.st='sleep';g.yaw=1.4}
  big()}
function big(){const Q=BX.Quests.st;BX.Pickups.list=BX.Pickups.list.filter(q=>q.k!=='big'||(q.s.remove(),false));if(Q.main.e==='activa'&&Q.main.p===1)BX.Quests.FR.forEach((f,i)=>{if(!Q.main.f.includes(i))BX.Pickups.add('big',f[0],f[1],f[2],{id:i})});if(Q.trans.e==='activa'&&Q.trans.p===0)BX.Pickups.add('big',57,1.2,-92,{id:'trans'});if(!Q.secret){const[x,z]=W.tun(18,4);BX.Pickups.add('big',x+.6,1.2,z,{id:'secret'})}}
/* interacciones */
const go=(cave,x,z,yaw)=>{G.fade(()=>{R.cave=cave?1:0;BX.Audio.cave=!!cave;P.place(x,0,z,yaw);BX.Camera.yaw=yaw;G.busy=false;if(cave)BX.UI.toast('Túneles bajo la plaza')})};
const IT=[];const it=(x,z,r,label,fn,cond,o={})=>IT.push({x,z,r,label,fn,cond,...o});
function setupIt(){const Q=()=>BX.Quests.st,[ax,az]=W.tun(1,1),[bx,bz]=W.tun(17,7);
  it(-44,45,3,'Bajar a los túneles',()=>go(1,ax,az+.2,1.57));it(66,104,3,'Bajar a los túneles',()=>go(1,bx,bz,3.1));it(ax,az-1.2,1.9,'Subir a la plaza',()=>go(0,-44,48,3.1));it(bx,bz-1.2,1.9,'Subir a la zona industrial',()=>go(0,66,101,2.6));
  [[12,1],[4,7]].forEach((c,i)=>{const[x,z]=W.tun(...c),zz=z-(i?-1.7:1.7);W.valv=W.valv||[];W.valv[i]=[x,zz];it(x,zz,2,'Girar la válvula',()=>{Q().valv[i]=1;BX.Audio.door();const n=Q().valv[0]+Q().valv[1];BX.UI.banner(n===2?'La compuerta se abrió':'Válvula girada',n===2?'Algo sonó al oriente del túnel':'Falta otra');if(n===2)W.secret.on=false;BX.Save.auto()},()=>!Q().valv[i])});
  {const[x,z]=W.tun(2,4);W.beacon=[x-1,z-1.4];it(x-1,z-1.4,2.8,'Activar baliza de rescate',()=>{BX.Quests.next('mika',true);BX.Audio.portal();BX.Combat.ring([x-1,.1,z-1.4],[.4,1,.6],6);G.fade(()=>{BX.NPC.place();G.busy=false;BX.UI.toast('Mika volvió a la plaza. Ve a hablar con ella')},.7)},()=>Q().mika.e==='activa'&&Q().mika.p===2)}
  it(0,33.2,4.2,'Reactivar el portal',()=>finale(),()=>Q().main.e==='activa'&&Q().main.p===5);
  it(53.5,-12.3,4,'Descansar y guardar',()=>G.fade(()=>{P.s.hp=P.max();G.day=(G.day+.33)%2;populate();G.busy=false;BX.Save.write();BX.UI.saved();BX.UI.toast('Boxi descansó: vida completa y partida guardada')}));
  const TX=['Terminal Nexum 01. La plaza se trazó en 1743 con forma de cruz: cuatro calles llegan justo al centro.','Terminal Nexum 02. Informe: Los Muros aparecieron a las 03:14. Origen de la señal: desconocido. Firma: «El Administrador».','Terminal Nexum 03. Aviso a los vecinos: el mirador del edificio cívico está abierto. Sube por el andamio y mira la cordillera.','Terminal Nexum 04. Consejo: mantén presionado el salto en el aire para planear.','Terminal Nexum 05. Planta 7 fuera de servicio. El Guardián abre su núcleo cada tres ataques. No acercarse.'];
  W.terms.forEach((t,i)=>it(t[0],t[1],1.9,'Leer terminal',()=>{BX.UI.dialog([['boxi',TX[i]]],()=>BX.Save.auto())}));
  for(const k in BX.NPC.D){const d=BX.NPC.D[k];IT.push({get x(){return d.x},get z(){return d.z},r:3.2,label:'Hablar con '+d.n,npc:k,fn:()=>{const a=Math.atan2(d.x-P.pos[0],d.z-P.pos[2]);P.ch.yaw=a;P.vel=[0,0,0];BX.NPC.talk(k)},get cave(){return d.cave}})}}
function interact(){let b=null,bd=1e9;for(const i of IT){if(i.cond&&!i.cond())continue;const d=Math.hypot(i.x-P.pos[0],i.z-P.pos[2]);if(d<i.r&&d-(i.npc?.6:0)<bd&&P.pos[1]<2.5){bd=d;b=i}}G.target=G.free&&!P.dead?b:null;if(BX.Input.take('use')&&G.target&&G.free){BX.Audio.ui();const t=G.target;G.target=null;t.fn()}}
/* fundido */
G.fade=(fn,hold=.25)=>{G.busy=true;const f=$('fade');f.classList.add('on');setTimeout(()=>{fn();setTimeout(()=>f.classList.remove('on'),hold*1000)},420)};
G.onDeath=()=>{BX.UI.boss(null);setTimeout(()=>{$('why').textContent=`Te alcanzó ${P.last||'un enemigo'}. Conservas todo lo que juntaste.`;BX.UI.screen('dead')},1500)};
G.revive=()=>G.fade(()=>{P.dead=0;P.ch.mode=null;P.s.hp=P.max();P.inv=2;const near=P.pos[0]>55&&P.pos[2]>50&&!R.cave;R.cave=0;BX.Audio.cave=false;P.place(near?125:43,0,near?78:-12,near?0:-1.57);BX.Camera.yaw=near?0:-1.57;BX.Combat.clear();populate();G.busy=false;BX.UI.screen('play');BX.Save.auto()});
/* final: el portal vuelve a girar */
G.portal=0;
function finale(){G.busy=true;BX.UI.screen('cine');BX.UI.boss(null);P.vel=[0,0,0];P.place(0,.48,33,Math.PI);BX.Audio.portal();let t=0,said=0;const T=[[0,'Los fragmentos encajan uno por uno.'],[3.4,'El anillo gira. Hacía mucho que no sonaba así.'],[7,'En algún lugar, El Administrador ve encenderse una luz en su mapa.'],[10.6,'La ruta al Paseo Independencia quedará abierta en el próximo capítulo.']];
  BX.Camera.cine=dt=>{t+=dt;const a=t/14;G.portal=ss(1.2,6,t);G.day=lerp(G.day,.79,1-Math.exp(-.35*dt));if(said<T.length&&t>T[said][0]){$('cap').textContent=T[said][1];$('cap').classList.remove('go');void $('cap').offsetWidth;$('cap').classList.add('go');said++}if(t>2&&Math.random()<dt*16)BX.Combat.burst([BX.rnd(-3,3),BX.rnd(1,8),27],[.35,.9,1],4,4);if(t>5.5)P.ch.mode='win';if(t>4&&t-dt<=4){G.shake=.6;BX.Audio.boom();BX.Combat.ring([0,.6,27],[.4,.95,1],22)}
    if(t>14){BX.Camera.cine=null;P.ch.mode=null;G.portal=1;const Q=BX.Quests;Q.st.main.p=6;Q.done('main',250,150);G.busy=false;BX.Save.write();BX.UI.win()}
    const an=lerp(-.5,.55,ss(0,1,a)),r=lerp(9,21,ss(.2,1,a)),h=lerp(1.6,5.2,ss(0,1,a));return{e:[Math.sin(an)*r,h+.5,27+Math.cos(an)*r],a:[0,lerp(2.6,5.5,ss(0,1,a)),27],f:lerp(.8,1.0,a)}}}
/* nueva partida / continuar */
function load(d){BX.Quests.st=d?d.q:BX.Quests.fresh();P.s=d?d.s:P.fresh();G.got=d?d.got:{};G.time=d?d.time:0;G.day=d?d.day:.36;R.cave=0;BX.Audio.cave=false;G.portal=BX.Quests.st.main.e==='entregada'?1:0;P.dead=0;P.ch.mode=null;P.atk=0;P.rollT=0;P.inv=1;BX.Combat.clear();BX.UI.boss(null);BX.Quests.gate(BX.Quests.st.main.p>=2||BX.Quests.st.main.e==='entregada',true);W.secret.on=!(BX.Quests.st.valv[0]&&BX.Quests.st.valv[1]);BX.NPC.place();populate();const p=d?d.p:[43,0,-12.3];P.place(p[0],p[1],p[2],d?d.y:-1.57);BX.Camera.yaw=d?d.y:-1.57;BX.Camera.pitch=.16;BX.Camera.cine=null;BX.UI.quest();G.busy=false;G.state='play';BX.UI.screen('play');BX.Input.clear();BX.Audio.start();
  if(!d){BX.UI.banner('Distrito Cian','Plaza de los Héroes, Rancagua');setTimeout(()=>BX.UI.toast(BX.Input.touch?'Palanca a la izquierda para moverte, arrastra a la derecha para mirar':'WASD para moverte, mouse para mirar, Mayús para correr'),2600);BX.Save.write()}
  if(BX.Input.touch&&!document.fullscreenElement&&!window.BoxiApp)try{document.documentElement.requestFullscreen?.()?.then(()=>screen.orientation?.lock?.('landscape').catch(()=>{}))?.catch(()=>{})}catch{}}
function title(){G.state='title';G.busy=false;R.cave=0;BX.Audio.cave=false;BX.Audio.fight=0;const d=BX.Save.get();BX.Quests.st=BX.Quests.fresh();P.s=P.fresh();G.got={};G.portal=0;G.day=.70;P.dead=0;P.ch.mode=null;BX.NPC.place();BX.Enemies.clear();BX.Pickups.clear();BX.Combat.clear();P.place(2.6,0,-19.6,Math.PI-.25);$('cont').hidden=!d;if(d)$('contd').textContent=`Nivel ${d.s.lv} · ${BX.Quests.DEF.main.steps[d.q.main.p]||'Portal reactivado'}`;let t=0;BX.Camera.cine=dt=>{t+=dt;const a=Math.sin(t*.12)*.16;return{e:[4.9+a*3,1.55,-24.2],a:[.4+a,2.35+.1*Math.sin(t*.2),0],f:.82}};BX.UI.screen('title')}
/* botones */
const on=(id,f)=>$(id).addEventListener('click',()=>{BX.Audio.start();BX.Audio.ui();f()});
on('new',()=>{if(BX.Save.get()&&!$('new').dataset.ok){$('new').dataset.ok=1;$('new').textContent='¿Borrar la partida y empezar?';setTimeout(()=>{delete $('new').dataset.ok;$('new').textContent='Nueva partida'},3500);return}delete $('new').dataset.ok;$('new').textContent='Nueva partida';BX.Camera.cine=null;G.fade(()=>load(null))});on('cont',()=>{const d=BX.Save.get();if(d)G.fade(()=>load(d))});
on('op1',()=>BX.UI.opts('title'));on('op2',()=>BX.UI.opts('pause'));on('opb',()=>BX.UI.screen(BX.UI.from));on('res',()=>BX.UI.close());on('sv',()=>{G.busy=false;const ok=BX.Save.write();G.busy=true;$('sv').textContent=ok?'Partida guardada':'No se pudo guardar';setTimeout(()=>$('sv').textContent='Guardar partida',1500)});on('quit',()=>{G.busy=false;BX.Save.write();G.fade(title)});on('sx',()=>{BX.UI.close();BX.Save.auto()});on('bx',()=>BX.UI.close());on('heal2',()=>{P.heal();BX.UI.bag()});on('rev',()=>G.revive());on('wx',()=>{BX.UI.close()});on('wt',()=>{BX.UI.close();G.fade(title)});
$('bagb').addEventListener('click',()=>{if(G.free&&!P.dead){BX.Audio.ui();BX.UI.bag()}});$('pauseb').addEventListener('click',()=>{BX.Audio.ui();BX.UI.pause()});
const op={music:.5,sfx:.8,sens:1,q:'auto',...(BX.Save.opt()||{})};const ap=()=>{BX.Audio.music=op.music;BX.Audio.sfx=op.sfx;BX.Audio.vol();G.sens=op.sens;if(op.q==='alta'){R.q.skip=1;R.q.scale=1;R.q.shadow=2048}if(op.q==='baja'){R.q.skip=3;R.q.scale=.6;R.q.shadow=1024}if(op.q==='auto'&&!G.aq){R.q.scale=BX.Input.touch?.75:1;R.q.shadow=BX.Input.touch?1024:2048;R.q.skip=BX.Input.touch?2:1}R.size?.()};
for(const k of['music','sfx','sens']){$('o-'+k).value=op[k];$('o-'+k).addEventListener('input',e=>{op[k]=+e.target.value;ap();BX.Save.opt(op)})}$('o-q').value=op.q;$('o-q').addEventListener('change',e=>{op.q=e.target.value;G.aq=0;ap();BX.Save.opt(op)});
addEventListener('visibilitychange',()=>{BX.Audio.suspend(document.hidden);if(document.hidden&&G.free&&!P.dead){BX.UI.pause();G.busy=false;BX.Save.write();G.busy=true}});
// botón atrás de Android
window.BoxiBack=()=>{const s=document.body.dataset.s;if(s==='play'){BX.UI.pause();return 1}if(['pause','bag','shop','win'].includes(s)){BX.UI.close();return 1}if(s==='opts'){BX.UI.screen(BX.UI.from);return 1}if(s==='talk'){BX.UI.adv();return 1}return 0};
/* banderas */
let fl=[];const flag=dt=>{const g=new Geo(),n=14,m=8,w=2.7,h=1.8;for(const f of W.flags){if(Math.hypot(f.x-R.eye[0],f.z-R.eye[2])>90)continue;const p=(u,v)=>{const a=R.time*2.3-u*5.2+f.x,k=Math.sin(a)*.24*u+Math.sin(a*1.7+v*2)*.08*u;return[f.x+u*w*.96,f.y-v*h-u*u*.25+Math.sin(a*.6)*.06*u,f.z+k+u*.5]};const col=(i,j)=>{const u=i/n,v=j/m;if(f.id===1)return v<.5?(u<.34?[.05,.2,.55]:[.95,.95,.94]):[.83,.12,.14];return u<.34?[.10,.28,.66]:u<.67?[.95,.95,.94]:[.96,.76,.16]};for(let i=0;i<n;i++)for(let j=0;j<m;j++)g.quad(p(i/n,(j+1)/m),p((i+1)/n,(j+1)/m),p((i+1)/n,j/m),p(i/n,j/m),'cloth',col(i,j));
    if(f.id===1){const c=[.167,.25],o=p(...c);for(let k=0;k<5;k++){const a=k*1.2566-1.5708,q=t=>{const r=t%2?.034:.085,b=a+(t-1)*.6283;return V.add(p(c[0]+Math.cos(b)*r*.67,c[1]+Math.sin(b)*r),[0,0,.03])};g.quad(V.add(o,[0,0,.03]),q(2),q(1),q(1),'plain',[1,1,1]);g.quad(V.add(o,[0,0,.03]),q(1),q(0+0),q(0),'plain',[1,1,1])}}}
  if(!g.i.length)return;const b=g.build();if(!W.fm){W.fm=R.mesh(b,true);W.fm.two=1;R.stat.push(W.fm)}else R.upd(W.fm,b)};
/* efectos del mundo: muros, agua, portal, rejas */
function scene(dt){const e=R.eye,c=[.22,.72,1];if(!R.cave){for(const w of W.walls){const L=Math.hypot(w[2]-w[0],w[3]-w[1]),n=Math.ceil(L/12);for(let i=0;i<n;i++){const a=i/n,b=(i+1)/n,x0=lerp(w[0],w[2],a),z0=lerp(w[1],w[3],a),x1=lerp(w[0],w[2],b),z1=lerp(w[1],w[3],b),d=Math.hypot((x0+x1)/2-e[0],(z0+z1)/2-e[2]);if(d>95)continue;R.fxQuad(1,[x0,0,z0],[x1,0,z1],[x1,15,z1],[x0,15,z0],c,.62*clamp((95-d)/40,0,1),[[0,0],[1,0],[1,1],[0,1]])}}
    if(W.gate.on){const p=.75+.25*Math.sin(R.time*5);for(let y=.4;y<5;y+=.5)R.fxQuad(7,[119.1,y,77.9],[119.1,y,86.5],[119.1,y+.3,86.5],[119.1,y+.3,77.9],[1,.25,.15],p,[[.0,0],[0,2],[1,2],[1,0]])}
    for(const w of W.water){if(Math.hypot(w[0]-e[0],w[2]-e[2])>55)continue;R.flat(8,w[0],w[1],w[2],w[3],[.35,.62,.72],.55);for(let i=0;i<3;i++)if(Math.random()<dt*22){const a=Math.random()*6.28;BX.Combat.parts.push({p:[w[0],2.55,w[2]],v:[Math.sin(a)*.8,1.4,Math.cos(a)*.8],t:0,l:.75,s:.13,c:[.7,.85,.95],g:7,a:.55})}}
    if(G.portal>0){const k=G.portal,[x,y,z]=W.portal,r=3.0*k;R.fxQuad(2,[x-r,y-r,z],[x+r,y-r,z],[x+r,y+r,z],[x-r,y+r,z],[.25,.8,1],k);R.sprite(0,[x,y,z],15*k,[.2,.7,1],.5);R.flat(0,x,.55,z,9*k,[.2,.7,1],.6)}else R.sprite(0,W.portal,3,[.12,.35,.5],.25+.12*Math.sin(R.time*1.5));
    for(const l of W.lamps){if(l.day||R.env.night<.05)continue;const d=Math.hypot(l.p[0]-e[0],l.p[2]-e[2]);if(d<70)R.sprite(0,l.p,2.6,[1,.72,.38],.55*R.env.night)}
    for(const t of W.terms)if(Math.hypot(t[0]-e[0],t[1]-e[2])<45)R.sprite(0,[t[0],1.35,t[1]],1.5,[.2,.8,1],.45);
    for(const m of[[-44,45],[66,104]])R.flat(6,m[0],.3,m[1],1.25,[.95,.7,.2],.45+.2*Math.sin(R.time*3))}
  else{const s=W.secretP;if(W.secret.on)for(let y=.2;y<3.8;y+=.45)R.fxQuad(7,[s[0]-.42,y,s[1]-2.1],[s[0]-.42,y,s[1]+2.1],[s[0]-.42,y+.28,s[1]+2.1],[s[0]-.42,y+.28,s[1]-2.1],[.3,.8,1],.8,[[0,0],[0,2],[1,2],[1,0]]);W.valv.forEach((v,i)=>{const on=BX.Quests.st.valv[i];R.sprite(6,[v[0],1.2,v[1]],.9,on?[.3,1,.5]:[1,.6,.15],1,R.time*(on?0:.8));R.sprite(0,[v[0],1.2,v[1]],1.4,on?[.3,1,.5]:[1,.6,.15],.6)});if(BX.Quests.st.mika.p<3){const b=W.beacon;R.sprite(0,[b[0],.8,b[1]],1.6,[.4,1,.6],.5+.3*Math.sin(R.time*5));R.flat(6,b[0],.08,b[1],.9,[.4,1,.6],.8)}}}
/* ciclo */
let last=0,acc=0,fn=0,ft=0;
G.tick=dt=>{R.fxClear();const I=BX.Input;I.poll(dt);R.time+=dt;const s=document.body.dataset.s;
  if(I.take('pause')){if(s==='play'&&!P.dead)BX.UI.pause();else if(['pause','bag','shop','win'].includes(s))BX.UI.close();else if(s==='opts')BX.UI.screen(BX.UI.from)}if(I.take('bag')){if(s==='play'&&!P.dead)BX.UI.bag();else if(s==='bag')BX.UI.close()}
  if(s==='talk'){const a=I.take('use'),b=I.take('jump'),c=I.take('attack');if(a||b||c)BX.UI.adv();BX.UI.dlg(dt)}
  const frozen=['pause','bag','shop','opts','win','dead'].includes(s)&&G.state==='play'&&s!=='dead';let g=dt;if(G.stop>0){G.stop-=dt;g=dt*.06}if(frozen)g=0;
  if(G.state==='play'&&!G.busy){G.time+=dt;G.day+=dt/420;if(G.day>=2)G.day=0;if(P.gr&&!R.cave)G.safe=P.pos.slice()}
  R.day=G.day>1?2-G.day:G.day;
  if(g>0){interact();P.update(g);BX.NPC.update(g);if(G.state==='play'){BX.Enemies.update(g);BX.Pickups.update(g);if(!G.busy)BX.Quests.tick()}BX.Combat.update(g);if(P.dead)P.dead+=g;for(const e of BX.Enemies.list)if(e.tip>0)e.tip-=g/6}
  BX.Camera.update(dt);G.shake*=Math.exp(-5.5*dt);BX.Audio.tick()};
G.draw=dt=>{const C=BX.Camera,k=G.shake*.16,t=R.time,sx=[Math.sin(t*63)*k,Math.sin(t*71+1)*k,Math.cos(t*57)*k];R.eye=C.eye;R.right=R.right||[1,0,0];R.up=R.up||[0,1,0];if(!R.cave)flag(dt);scene(dt);const v=M.look(C.eye,C.at);R.frame(V.add(C.eye,sx),V.add(C.at,sx),C.fov,G.state==='title'?[0,0,-14]:P.pos);if(G.state==='play')BX.UI.hud(dt)};
// al terminar una misión hay que refrescar lo que aparece en el mapa
const bs=BX.Quests.start,bn=BX.Quests.next;BX.Quests.start=k=>{bs(k);big()};BX.Quests.next=(k,q)=>{bn(k,q);big()};
function loop(t){requestAnimationFrame(loop);if(document.hidden||G.manual)return;const raw=(t-last)/1000;last=t;const dt=clamp(raw,.001,.05);G.tick(dt);G.draw(dt);
  // calidad automática según los cuadros por segundo reales
  if(op.q==='auto'&&raw<.4){ft+=raw;if(++fn>=70){const m=ft/fn;fn=ft=0;if(m>.036&&R.q.scale>.46){R.q.scale=Math.max(.45,R.q.scale-.1);G.aq=1;if(R.q.scale<.7){R.q.shadow=1024;R.q.skip=3}R.size()}else if(m<.0175&&R.q.scale<1&&G.aq!==2){R.q.scale=Math.min(1,R.q.scale+.05);R.size()}else if(G.aq===1&&m<.03)G.aq=2}}}
async function boot(){size();const step=t=>{$('load').firstElementChild.textContent=t;return new Promise(r=>setTimeout(r,30))};
  try{await step('Levantando la plaza…');W.build();await step('Pintando fachadas…');await R.init(W.signCanvas);await step('Despertando a los personajes…');P.init();BX.NPC.init();setupIt();BX.UI.initMap();ap();title();requestAnimationFrame(t=>{last=t;loop(t)})}
  catch(e){console.error(e);$('load').firstElementChild.textContent='No se pudo iniciar el juego: '+e.message}}
R.cv.addEventListener('webglcontextlost',e=>{e.preventDefault();$('load').firstElementChild.textContent='El equipo liberó la memoria gráfica. Vuelve a abrir el juego; tu partida está guardada.';document.body.dataset.s='load'});
G.load=load;G.title=title;G.finale=finale;G.populate=populate;G.it=IT;boot();
}
