# Recorrido completo: juega todas las misiones con entradas reales de combate
import sys;sys.path.insert(0,'tools')
from t import *;import cv2,numpy as np
BOT="""(()=>{const G=BX.Game,P=BX.Player,I=BX.Input,E=BX.Enemies;G.manual=true;window.T={log:[],deaths:0};
T.step=n=>{for(let i=0;i<n;i++)G.tick(1/60)};
T.walk=(x,z,o={})=>{let t=0,sx=0,stuck=0,lp=P.pos.slice();while(t<(o.max||40)){const dx=x-P.pos[0],dz=z-P.pos[2],d=Math.hypot(dx,dz);if(d<(o.r||.9))break;const cy=Math.atan2(dx,dz);BX.Camera.yaw=cy;I.held.up=true;I.held.run=d>2;if(o.jump&&P.gr&&Math.random()<.03)I.down('jump');if(!P.gr&&P.vel[1]<0)I.up('jump');T.step(1);t+=1/60;if((stuck+=1/60)>.7){if(Math.hypot(P.pos[0]-lp[0],P.pos[2]-lp[2])<.5){I.held.left=Math.random()<.5;I.held.right=!I.held.left;I.held.up=Math.random()<.5;T.step(30);I.held.left=I.held.right=false;sx++}lp=P.pos.slice();stuck=0}if(P.dead)return'muerto'}I.held={};T.step(8);return[t.toFixed(1),sx,Math.hypot(x-P.pos[0],z-P.pos[2]).toFixed(1)]};
T.path=l=>l.map(p=>T.walk(...p));
T.fight=(r=24,max=90,smart=1)=>{let t=0,n=0;const h0=P.s.hp;while(t<max){const L=E.list.filter(e=>!e.dead&&e.st!=='sleep'&&Math.hypot(e.x-P.pos[0],e.z-P.pos[2])<r&&Math.abs(e.y-P.pos[1])<3);if(!L.length||P.dead)break;L.sort((a,b)=>Math.hypot(a.x-P.pos[0],a.z-P.pos[2])-Math.hypot(b.x-P.pos[0],b.z-P.pos[2]));const e=L[0],d=Math.hypot(e.x-P.pos[0],e.z-P.pos[2]),bo=e.k==='guardian';BX.Camera.yaw=Math.atan2(e.x-P.pos[0],e.z-P.pos[2]);I.held={};
   const danger=L.some(q=>q.st==='wind'&&q.t0<.28&&q.k!=='dron'&&Math.hypot(q.x-P.pos[0],q.z-P.pos[2])<4)||bo&&(e.st==='slam'&&!e.f&&e.t0<.35&&d<6||e.st==='beam'&&e.t0<1.9&&d<17&&Math.random()<.08||e.st==='rain'&&Math.random()<.05)||E.shots.some(s=>Math.hypot(s.p[0]-P.pos[0],s.p[2]-P.pos[2])<1.8);
   const wave=BX.Combat.waves.some(w=>!w.hit&&Math.abs(Math.hypot(P.pos[0]-w.x,P.pos[2]-w.z)-w.r)<2.2);
   if(wave&&P.gr)I.down('jump');else if(danger&&smart){I.held.left=true;I.down('dodge');I.up('dodge')}else if(bo&&e.st!=='open'){if(d<7)I.held.down=true;else if(d>11)I.held.up=true;else I.held.left=true;I.held.run=true}else if(d>e.d.r+1.9){I.held.up=true;I.held.run=true}else if(((t*60)|0)%9===0){I.down('attack');I.up('attack')}
   if(P.cdSkill<=0&&d<12&&(!bo||e.st==='open')){I.down('skill');I.up('skill')}if(P.s.hp<P.max()*.35){I.down('heal');I.up('heal')}T.step(1);I.held.jump=false;t+=1/60}
   I.held={};T.step(20);return{t:+t.toFixed(1),hp0:h0,hp:P.s.hp,quedan:E.list.filter(e=>!e.dead&&e.st!=='sleep'&&Math.hypot(e.x-P.pos[0],e.z-P.pos[2])<r).length}};
T.use=()=>{T.step(2);const l=G.target?.label;I.down('use');I.up('use');T.step(2);return l};
T.talk=()=>{const l=T.use();let n=0;while(document.body.dataset.s==='talk'&&n<60){BX.UI.adv();BX.UI.adv();T.step(1);n++}if(document.body.dataset.s==='shop')BX.UI.close();T.step(3);return[l,n]};
T.st=()=>JSON.stringify([BX.Quests.st.main,BX.Quests.st.trans,BX.Quests.st.mika,'nivel '+P.s.lv,'hp '+P.s.hp,'fr '+(P.s.fr|0),P.pos.map(v=>+v.toFixed(1)),document.body.dataset.s]);
const o=setTimeout;window.setTimeout=(f,ms)=>o(f,Math.min(ms,30));})()"""
