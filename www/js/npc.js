'use strict';
// Personajes que conversan: Nora, Tano y Mika
{
const {angTo}=BX;
const D={nora:{x:3.4,z:18.6,yaw:.35,n:'Nora',r:'Ingeniera del portal'},tano:{x:42.2,z:-30.6,yaw:-1.57,n:'Tano',r:'Comerciante de fragmentos'},mika:{x:-5.8,z:15.6,yaw:-.4,n:'Mika',r:'Exploradora'}};
const N=BX.NPC={nora:D.nora,tano:D.tano,mika:D.mika,
 init(){for(const k in D){const d=D[k];d.k=k;d.home=[d.x,d.z];d.ch=new BX.Char(k,k==='tano'?1.22:k==='mika'?1.02:1.08);d.y=0;d.ch.yaw=d.ch.pyaw=d.yaw;d.col=BX.World.cyl(d.x,d.z,.38,0,1.6,{thin:1})}BX.World.index()},
 place(){const s=BX.Quests.st.mika,free=s.e==='entregada'||s.p>=3;const d=D.mika;if(free){[d.x,d.z]=d.home;d.cave=false}else{[d.x,d.z]=BX.World.tun(1,5);d.cave=true;d.yaw=1.4}d.ch.yaw=d.yaw;d.col.x=d.x;d.col.z=d.z;Object.assign(d.col,{x0:d.x-.38,x1:d.x+.38,z0:d.z-.38,z1:d.z+.38});BX.World.index()},
 update(dt){const p=BX.Player.pos;for(const k in D){const d=D[k],dist=Math.hypot(p[0]-d.x,p[2]-d.z);const on=dist<58&&!!d.cave===!!BX.R.cave;d.ch.sk.hide=!on;if(!on)continue;d.ch.pos=[d.x,d.y,d.z];d.ch.lookT=dist<7?[p[0],p[1]+1.45,p[2]]:null;const ty=dist<4&&!d.ch.sit?Math.atan2(p[0]-d.x,p[2]-d.z):d.yaw;const o=d.ch.yaw;d.ch.yaw=angTo(o,ty,2.6*dt);d.ch.update(dt);
     const s=BX.Quests.st;let m=null;if(k==='nora'&&(s.main.e==='no'||s.main.e==='activa'&&s.main.p>=1&&s.mika.e==='no'))m='!';if(k==='tano'&&(s.trans.e==='no'||s.trans.p===1&&s.trans.e==='activa'))m=s.trans.e==='no'?'!':'?';if(k==='mika'&&s.mika.e==='activa'&&s.mika.p===3)m='?';d.mark=m;if(m)BX.R.sprite(0,[d.x,d.y+2.45+Math.sin(BX.R.time*3)*.06,d.z],.8,[1,.8,.2],.7)}},
 talk(k){const s=BX.Quests.st,Q=BX.Quests,P=BX.Player,U=BX.UI,L=[],say=(w,t)=>L.push([w,t]);let end=null;
  if(k==='nora'){const m=s.main;
   if(m.e==='no'){say('nora','¡Boxi! Menos mal que apareciste. Anoche Los Muros se cerraron alrededor del centro y el portal se apagó de golpe.');say('boxi','Me di cuenta. Fui a comprar pan y me topé con una pared de luz. ¿Qué pasó?');say('nora','Alguien está cortando las conexiones de Nexoria, ciudad por ciudad. Este portal es el Núcleo de Conexión: si vuelve a girar, se abre la primera ruta.');say('nora','Necesito tres fragmentos mayores. Mis lecturas marcan el orfeón de la plaza, el mirador del edificio cívico y la plazuela de La Merced.');say('boxi','Orfeón, mirador y La Merced. Voy y vuelvo.');say('nora','Lleva tu Bastón Conector. Hay drones sueltos y no andan de buen genio.');end=()=>{Q.start('main');Q.next('main',true)}}
   else if(m.e==='activa'&&s.mika.e==='no'){say('nora','Antes de que sigas: Mika bajó a los túneles a revisar los cables y no responde la radio.');say('nora','La entrada está en la esquina de la plaza, junto a la fuente, frente al liceo. ¿Puedes ir a verla?');say('boxi','Obvio. Mika me debe una sopaipilla.');end=()=>Q.start('mika')}
   else if(m.p===1)say('nora',`Llevas ${m.f.length} de 3 fragmentos mayores. Sigue las columnas de luz: se ven desde lejos.`);
   else if(m.p===2){say('nora','¡Los tres fragmentos resonaron juntos! La reja de la zona industrial se abrió, por calle Alcázar.');say('nora','Ahí está la fuente del bloqueo. Compra algo donde Tano antes de entrar.')}
   else if(m.p===3){say('nora','Ese gigante se llama Guardián Nexum. Su armadura aguanta casi todo.');say('nora','Pero cada tres ataques tiene que abrir el núcleo para enfriarse. Ese es tu momento.')}
   else if(m.p>=4&&m.e!=='entregada')say('nora','¡Traes el núcleo! Párate frente al portal y actívalo. Te toca a ti hacerlo.');
   else{say('nora','El portal está girando de nuevo y ya se siente la primera ruta. Falta calibrarla, eso sí.');say('nora','Mientras tanto, disfruta la plaza. Te la ganaste.')}}
  if(k==='tano'){const t=s.trans;
   if(t.e==='no'){say('tano','¡Pasa, pasa! Fragmentos, repuestos y sopaipillas recién hechas. Tano tiene de todo, menos señal.');say('tano','Me robaron el transmisor. Lo dejaron tirado en el patio del instituto, lleno de drones y con un centinela oxidado.');say('boxi','Y tú quieres que lo vaya a buscar.');say('tano','¡Qué rata más perspicaz! Te pago bien.');end=()=>{Q.start('trans');U.shop()}}
   else if(t.e==='activa'&&t.p===1){say('tano','¡Mi transmisor! Está abollado, pero suena. Ahora sí me llegan los pedidos.');say('tano','Trato es trato. Toma, y vuelve cuando quieras.');end=()=>{delete P.s.items.transmisor;Q.done('trans',90,60)}}
   else{say('tano',t.e==='activa'?'El patio del instituto está al norte, pasando calle Estado. Mira lo que tengo mientras tanto.':'Para ti, precio de amigo. Bueno, casi.');end=()=>U.shop()}}
  if(k==='mika'){const m=s.mika;
   if(D.mika.cave){if(m.e==='no'){say('mika','¡Boxi! Sabía que alguien iba a bajar. Se me cayó la radio y esas sombras no me dejan salir.');end=()=>{Q.start('mika');m.p=0}}else if(m.p<2)say('mika','¡Cuidado! Las sombras se esconden y aparecen detrás de ti. Rueda cuando veas el círculo.');else say('mika','Despejado. Activa la baliza que está a mi lado y nos vemos arriba.')}
   else if(m.e==='activa'){say('mika','¡Aire fresco! Gracias, Boxi. Te debo como diez sopaipillas.');say('mika','Ah, y ojo: abajo hay una compuerta antigua. Se abre con dos válvulas, una al norte y otra al sur. No alcancé a ver qué guarda.');end=()=>Q.done('mika',110,70)}
   else say('mika',s.secret?'¿Abriste la compuerta? ¡Yo sabía que había algo bueno!':'Dos válvulas, una compuerta. Yo que tú, bajo de nuevo.')}
  U.dialog(L,end)}};
N.D=D;
}
