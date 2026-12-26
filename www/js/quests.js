'use strict';
// Misiones con estados claros y guardables: no | activa | completa | entregada
{
const Q=BX.Quests={ARENA:[88,92],st:null,
 fresh:()=>({main:{e:'no',p:0,f:[]},trans:{e:'no',p:0},mika:{e:'no',p:0},valv:[0,0],secret:0,boss:0}),
 DEF:{main:{t:'Reactivar el portal',o:'Principal',steps:['Habla con Nora junto al portal','Consigue tres fragmentos mayores','Entra a la zona industrial por calle Alcázar','Derrota al Guardián Nexum','Vuelve al portal de la plaza','Reactiva el portal'],r:'250 de experiencia y 150 fragmentos'},
  trans:{t:'Recuperar el transmisor',o:'Secundaria',steps:['Encuentra el transmisor en el patio del instituto','Devuélvele el transmisor a Tano'],r:'90 de experiencia y 60 fragmentos'},
  mika:{t:'Mika no responde',o:'Secundaria',steps:['Busca a Mika en los túneles bajo la plaza','Elimina a los enemigos que la rodean','Activa la baliza de rescate','Habla con Mika en la plaza'],r:'110 de experiencia y 70 fragmentos'}},
 FR:[[-21,1.9,21.5,'el orfeón de la plaza'],[-40,14.6,-67,'el mirador del edificio cívico'],[33.2,1.2,-153.5,'la plazuela de La Merced']],
 name:e=>({no:'No iniciada',activa:'Activa',completa:'Completada',entregada:'Recompensa entregada'})[e],
 text(k){const q=Q.st[k],d=Q.DEF[k];if(q.e==='no')return'';if(q.e==='entregada')return'Misión terminada';let s=d.steps[q.p]||'';if(k==='main'&&q.p===1)s+=` (${q.f.length}/3)`;return s},
 track(){const s=Q.st;for(const k of['main','mika','trans'])if(s[k].e==='activa'||s[k].e==='completa')return k;return'main'},
 // puntos del minimapa y flecha de guía
 marks(){const s=Q.st,m=[],N=BX.NPC;const tun=[-44,45],cave=BX.R.cave;if(s.main.e==='no')m.push([N.nora.x,N.nora.z,'main']);else if(s.main.e!=='entregada'){const p=s.main.p;if(p===1)Q.FR.forEach((f,i)=>{if(!s.main.f.includes(i))m.push([f[0],f[2],'main'])});if(p===2)m.push([119,82,'main']);if(p===3)m.push([...Q.ARENA,'main']);if(p>=4)m.push([0,27,'main'])}
   if(s.trans.e==='activa')m.push(s.trans.p===0?[57,-92,'side']:[N.tano.x,N.tano.z,'side']);if(s.mika.e==='activa'){if(s.mika.p===3)m.push([N.mika.x,N.mika.z,'side']);else if(cave)m.push([...BX.World.tun(2,5),'side']);else m.push([...tun,'side'])}return m},
 start(k){Q.st[k]={...Q.st[k],e:'activa',p:0};BX.Audio.quest();BX.UI.banner(Q.DEF[k].t,'Misión '+Q.DEF[k].o.toLowerCase()+' iniciada');BX.UI.quest();BX.Save.auto()},
 next(k,quiet){const q=Q.st[k];q.p++;BX.UI.quest(true);if(!quiet){BX.Audio.quest();BX.UI.toast('Objetivo: '+Q.text(k))}BX.Save.auto()},
 done(k,xp,fr){Q.st[k].e='completa';BX.UI.banner('Misión completada',Q.DEF[k].t);BX.Audio.big();BX.Player.gain(xp);BX.Player.s.fr+=fr;Q.st[k].e='entregada';BX.UI.quest();BX.UI.toast(`Recompensa: ${xp} de experiencia y ${fr} fragmentos`);BX.Save.auto()},
 got(id){const s=Q.st;if(typeof id==='number'){s.main.f.push(id);const n=s.main.f.length;BX.UI.banner('Fragmento mayor',`${n} de 3`);BX.Player.gain(30);if(n===3){Q.next('main',true);Q.gate(true);setTimeout(()=>BX.UI.toast('Los fragmentos resonaron: la reja de la zona industrial se abrió'),2600)}else BX.Save.auto();BX.UI.quest(true)}
   if(id==='trans'){BX.Player.s.items.transmisor=1;Q.next('trans')}if(id==='secret'){Q.st.secret=1;BX.Player.s.gear=1;BX.Player.s.fr+=150;BX.UI.banner('Zona secreta descubierta','Placa Nexum: más daño y más resistencia');BX.Save.auto()}},
 gate(open,quiet){const g=BX.World.gate;g.on=!open;if(open&&!quiet)BX.Audio.door()},
 killed(e){if(e.tag==='mika'&&Q.st.mika.e==='activa'&&Q.st.mika.p===1&&!BX.Enemies.list.some(o=>o.tag==='mika'&&!o.dead))Q.next('mika');
   if(e.k==='guardian'){Q.st.boss=1;BX.UI.boss(null);BX.Game.shake=1;setTimeout(()=>{BX.UI.banner('Guardián Nexum derrotado','El núcleo quedó libre');BX.Player.s.items.nucleo=1;if(Q.st.main.e==='activa'&&Q.st.main.p===3)Q.next('main')},1600)}},
 tick(){const s=Q.st,p=BX.Player.pos;if(s.main.e==='activa'){if(s.main.p===2&&p[0]<117.5&&p[0]>58&&p[2]>54&&p[2]<117){Q.next('main')}
     if(s.main.p===3){const g=BX.Enemies.list.find(e=>e.k==='guardian');if(g&&!g.dead&&g.st==='sleep'&&Math.hypot(p[0]-Q.ARENA[0],p[2]-Q.ARENA[1])<12.5){g.st='wake';g.t0=2.4;BX.Audio.boom();BX.UI.boss(g);BX.UI.banner('Guardián Nexum','Esquiva, espera y golpea el núcleo')}if(g&&!g.dead&&g.st!=='sleep'&&Math.hypot(p[0]-Q.ARENA[0],p[2]-Q.ARENA[1])>34){g.st='sleep';g.hp=g.max;g.x=g.hx;g.z=g.hz;BX.UI.boss(null)}}
     if(s.main.p===4&&Math.hypot(p[0],p[2]-27)<14)Q.next('main')}
   if(s.mika.e==='activa'&&s.mika.p===0&&BX.R.cave){const[x,z]=BX.World.tun(2,5);if(Math.hypot(p[0]-x,p[2]-z)<9){Q.next('mika');if(!BX.Enemies.list.some(o=>o.tag==='mika'&&!o.dead))Q.next('mika',true)}}}
};
}
