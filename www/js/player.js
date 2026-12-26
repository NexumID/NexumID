'use strict';
// Boxi: movimiento, ataques, esquiva, planeo, experiencia. Y objetos que se recogen.
{
const {M,V,clamp,lerp,angTo,angDif,Geo,hex}=BX;const S=Math.sin,Cc=Math.cos;
const LV=[0,100,260,480,780,1160];
const P=BX.Player={pos:[43,0,-12],vel:[0,0,0],gr:true,inv:0,kb:[0,0],atk:0,cdSkill:0,cdRoll:0,s:null,dead:0,
  fresh:()=>({hp:110,lv:1,xp:0,fr:0,up:{dmg:0,vida:0,cd:0},bag:{sopaipilla:2,mote:0},items:{},gear:0}),
  max(){return 110+(P.s.lv-1)*18+P.s.up.vida*25},dmg(){return(13+(P.s.lv-1)*3.4+P.s.up.dmg*4)*(P.s.gear?1.25:1)},cdMax(){return 5-(P.s.up.cd*.9)},next(){return LV[P.s.lv]??Infinity},prev(){return LV[P.s.lv-1]},
  init(){P.ch=new BX.Char('boxi',1.15);P.ch.onStep=k=>{BX.Audio.step(k);if(k>.8&&Math.random()<.5)BX.Combat.dust(P.pos[0],P.pos[1],P.pos[2],1)};
    const g=new Geo();g.bar([0,-.42,0],[0,.62,0],.026,'rust',[.55,.6,.68],8);for(const y of[-.1,.0,.1])g.at(0,y,0,0,()=>g.lathe([[.026,-.02],[.04,-.02],[.04,.02],[.026,.02]],10,'plain',[.12,.14,.18]));g.at(0,.62,0,0,()=>{g.lathe([[0,0],[.06,0],[.085,.08],[.085,.2],[.06,.24],[0,.24]],12,'tech',[2,2.2,2.6]);g.lathe([[.088,.1],[.095,.1],[.095,.15],[.088,.15]],12,'plain',[.2,.8,1]);for(const s of[-1,1])g.box(s*.035-.012,.24,-.006,s*.035+.012,.36,.006,'plain',[.45,.95,1])});g.at(0,-.44,0,0,()=>g.sphere(.04,'plain',[.2,.8,1],{m:6,n:8}));
    P.staff=new BX.Skin(BX.R.mesh(g.build()),1,1);P.staff.hard=true},
  place(x,y,z,yaw){P.pos=[x,y,z];P.vel=[0,0,0];P.gr=true;P.kb=[0,0];if(yaw!==undefined){P.ch.yaw=yaw;P.ch.pyaw=yaw}P.ch.pos=P.pos;BX.Camera.snap()},
  gain(n){P.s.xp+=n;while(P.s.xp>=P.next()&&P.s.lv<LV.length){P.s.lv++;P.s.hp=P.max();BX.UI.banner('Nivel '+P.s.lv,'Más vida y más daño');BX.Audio.level();BX.Combat.ring([P.pos[0],P.pos[1]+.1,P.pos[2]],[1,.85,.3],4);BX.Combat.burst([P.pos[0],P.pos[1]+1,P.pos[2]],[1,.85,.35],30,6)}},
  heal(){const b=P.s.bag;if(P.s.hp>=P.max()){BX.UI.toast('Tu vida está completa');return}if(b.sopaipilla>0){b.sopaipilla--;P.s.hp=Math.min(P.max(),P.s.hp+45);BX.UI.toast('Sopaipilla con pebre: +45 de vida')}else if(b.mote>0){b.mote--;P.s.hp=P.max();P.cdSkill=0;BX.UI.toast('Mote con huesillo: vida completa')}else{BX.UI.toast('No te quedan alimentos. Tano vende');return}BX.Audio.heal();BX.Combat.ring([P.pos[0],P.pos[1]+.1,P.pos[2]],[.4,1,.5],2.4)},
  aim(){let b=null,bd=1e9;const cy=BX.Camera.yaw;for(const e of BX.Enemies.list){if(e.dead||e.ghost)continue;const dx=e.x-P.pos[0],dz=e.z-P.pos[2],d=Math.hypot(dx,dz);if(d>17)continue;const a=Math.abs(angDif(cy,Math.atan2(dx,dz)));if(a>1.1&&d>4)continue;const s=d+a*7;if(s<bd){bd=s;b=e}}return b},
  die(){P.s.hp=0;P.dead=.001;P.ch.mode='dead';BX.Audio.die();BX.Game.onDeath()},
  update(dt){const I=BX.Input,c=P.ch,p=P.pos;P.inv-=dt;P.cdSkill-=dt;P.cdRoll-=dt;P.fl=Math.max(0,(P.fl||0)-dt*4);const free=BX.Game.free&&!P.dead,acting=P.atk>0||P.rollT>0||c.act==='hurt'||c.act==='cast';
    const cy=BX.Camera.yaw;let mx=free?I.mx:0,mz=free?I.mz:0;const l=Math.hypot(mx,mz);let dir=null;if(l>.12)dir=Math.atan2(-mx*Cc(cy)-mz*S(cy),mx*S(cy)-mz*Cc(cy));
    let sp=l>.12?(I.run?6.4:lerp(1.4,3.2,l)):0;
    if(free){if(I.take('dodge')&&P.cdRoll<=0&&P.gr&&!(P.rollT>0)){P.rollT=.46;P.cdRoll=.72;P.inv=Math.max(P.inv,.40);P.rd=dir??c.yaw;c.do('roll',.5);P.atk=0;P.q=0;BX.Audio.dodge();BX.Combat.dust(p[0],p[1],p[2],4)}
      if(I.take('jump')&&(P.gr||P.coy>0)&&!(P.rollT>0)&&c.act!=='hurt'){P.vel[1]=7.6;P.gr=false;P.coy=0;P.jt=0;c.sq.v+=4;BX.Audio.jump();BX.Combat.dust(p[0],p[1],p[2],3)}
      if(I.take('skill')){if(P.cdSkill<=0&&!(P.rollT>0)){P.cdSkill=P.cdMax();const t=P.aim();if(t)c.yaw=Math.atan2(t.x-p[0],t.z-p[2]);else c.yaw=cy;c.do('cast',.5);P.castT=.17}else if(P.cdSkill>0)BX.UI.toast(`Pulso Nexum listo en ${P.cdSkill.toFixed(0)} s`)}
      if(I.take('attack')){if(P.rollT>0||c.act==='hurt'){}else if(P.atk>0)P.q=1;else P.swing(1)}
      if(I.take('heal'))P.heal()}else{I.take('jump');I.take('attack');I.take('dodge');I.take('skill');I.take('heal')}
    if(P.castT>0&&(P.castT-=dt)<=0)BX.Combat.pulse();
    // combo de tres golpes
    if(P.atk>0){P.at+=dt;const D=P.atk===3?.56:.42,h=P.atk===3?.24:.15;if(!P.did&&P.at>h){P.did=true;BX.Combat.slash([p[0]+S(c.yaw)*.55,p[1]+1.0,p[2]+Cc(c.yaw)*.55],c.yaw,[.35,.9,1],P.atk);if(P.atk===3){BX.Combat.ring([p[0]+S(c.yaw)*1.3,p[1]+.1,p[2]+Cc(c.yaw)*1.3],[.4,.9,1],2);BX.Game.shake=Math.max(BX.Game.shake,.12)}BX.Combat.melee(P.atk)}if(P.at>D){if(P.q&&P.atk<3)P.swing(P.atk+1);else{P.atk=0}}}
    // velocidad
    if(P.rollT>0){P.rollT-=dt;const k=9.2*clamp(P.rollT/.3,.35,1);P.vel[0]=S(P.rd)*k;P.vel[2]=Cc(P.rd)*k;c.yaw=angTo(c.yaw,P.rd,20*dt)}
    else{if(P.atk>0||c.act==='cast'){sp=0}if(c.act==='hurt')sp*=.2;const ac=P.gr?(sp?38:46):14,tx=dir!==null?S(dir)*sp:0,tz=dir!==null?Cc(dir)*sp:0;let dx=tx-P.vel[0],dz=tz-P.vel[2];const d=Math.hypot(dx,dz),m=ac*dt;if(d>m){dx*=m/d;dz*=m/d}P.vel[0]+=dx;P.vel[2]+=dz;if(P.atk>0&&P.at<.16&&P.lunge){P.vel[0]=S(c.yaw)*P.lunge;P.vel[2]=Cc(c.yaw)*P.lunge}if(dir!==null&&!acting)c.yaw=angTo(c.yaw,dir,(P.gr?13:7)*dt)}
    const kk=Math.exp(-7*dt);P.kb[0]*=kk;P.kb[1]*=kk;
    p[0]+=(P.vel[0]+P.kb[0])*dt;p[2]+=(P.vel[2]+P.kb[1])*dt;BX.World.push(p,.33,1.45);
    // vertical: salto variable y planeo al mantener el salto
    const f=BX.World.floor(p[0],p[2],p[1]);P.glide=false;
    if(P.gr){if(f<p[1]-.5){P.gr=false;P.coy=.12;P.vel[1]=0}else{p[1]=Math.abs(f-p[1])>.02?lerp(p[1],f,1-Math.exp(-22*dt)):f}}
    if(!P.gr){P.coy-=dt;P.jt=(P.jt||0)+dt;const hold=I.held.jump&&free;P.vel[1]-=(P.vel[1]>0?(hold?18:32):22)*dt;if(hold&&P.vel[1]<-1.5&&P.jt>.28){P.vel[1]=lerp(P.vel[1],-1.9,1-Math.exp(-9*dt));P.glide=true;if(Math.random()<dt*26)BX.Combat.spark([p[0]-S(c.yaw)*.25,p[1]+.8,p[2]-Cc(c.yaw)*.25],[.35,.85,1])}P.vel[1]=Math.max(P.vel[1],-22);P.air=(P.air||0)+dt;p[1]+=P.vel[1]*dt;
      if(p[1]<=f&&P.vel[1]<=0){const v=-P.vel[1];p[1]=f;P.gr=true;P.vel[1]=0;if(v>4){c.sq.v-=clamp(v*.45,1.5,6);c.land=clamp(v*.012,.05,.2);BX.Audio.land(clamp(v/14,.2,1));BX.Combat.dust(p[0],p[1],p[2],clamp(v|0,2,8))}if(v>19.5)BX.Combat.hurt(12,[S(c.yaw),0,Cc(c.yaw)],'una caída muy alta');P.air=0;P.jt=0}}
    if(p[1]<-8)P.place(43,0,-12);
    c.v=P.gr?Math.hypot(P.vel[0],P.vel[2])*(P.rollT>0?0:1):0;c.vy=P.vel[1];c.gr=P.gr||P.rollT>0;c.glide=P.glide;c.pos=p;
    const t=BX.Game.lookAt||(()=>{let b=null,bd=9;for(const e of BX.Enemies.list){if(e.dead)continue;const d=Math.hypot(e.x-p[0],e.z-p[2]);if(d<bd){bd=d;b=[e.x,e.y+e.d.h*.6,e.z]}}return b})();c.lookT=t;c.update(dt);
    c.sk.fx[0]=P.inv>0&&P.rollT>0?.5:0;c.sk.fx[1]=P.fl*.5;c.sk.fxc=P.fl>0?[1,.3,.25]:[.3,.85,1];P.rend()},
  // bastón: a la espalda en reposo, en la mano al atacar
  rend(){const c=P.ch,out=P.atk>0||(P.outT=Math.max(0,(P.outT||0)-1/60))>0;if(P.atk>0)P.outT=1.6;let m;if(out){const a=BX.J[BX.BI.handR],b=c.w[BX.BI.handR],r=M.trs(a[0]-.03,a[1]-.05,a[2]+.03,0,1.25,.25);m=M.mul(b,r)}else m=M.mul(c.w[BX.BI.chest],M.trs(.0,.70,-.215,0,.0,.95,.86));P.staff.set(0,m);P.staff.x=P.pos[0];P.staff.y=P.pos[1];P.staff.z=P.pos[2]},
  swing(k){const c=P.ch,p=P.pos;P.atk=k;P.at=0;P.did=false;P.q=0;c.do('atk'+k,k===3?.62:.46);BX.Audio.swing(k);let b=null,bd=3.9;const want=Math.hypot(BX.Input.mx,BX.Input.mz)>.2?null:c.yaw;for(const e of BX.Enemies.list){if(e.dead||e.ghost)continue;const d=Math.hypot(e.x-p[0],e.z-p[2])-e.d.r;if(d<bd&&Math.abs(e.y-p[1])<2.4){bd=d;b=e}}if(b){c.yaw=Math.atan2(b.x-p[0],b.z-p[2]);P.lunge=clamp((bd-.7)*7,0,9)}else{if(want===null){const I=BX.Input,cy=BX.Camera.yaw;c.yaw=Math.atan2(-I.mx*Cc(cy)-I.mz*S(cy),I.mx*S(cy)-I.mz*Cc(cy))}P.lunge=3}}
};
/* ---------- fragmentos y objetos ---------- */
const K=BX.Pickups={list:[]};
let gem;const gm=()=>gem||(gem=BX.R.mesh((()=>{const g=new Geo();g.lathe([[0,-.2],[.12,.02],[.05,.22],[0,.26]],6,'plain',[.15,.62,.85],{smooth:false});return g.build()})()));let big;const bg=()=>big||(big=BX.R.mesh((()=>{const g=new Geo();g.lathe([[0,-.5],[.27,.02],[.12,.5],[0,.62]],6,'plain',[.25,.8,1],{smooth:false});for(let i=0;i<3;i++)g.at(0,0,0,i*1.05,()=>g.torus(.45,.022,26,5,'plain',[.8,.7,.3]),.5+i*.4);return g.build()})()));let fd;const fm=()=>fd||(fd=BX.R.mesh((()=>{const g=new Geo();g.at(0,0,0,0,()=>g.sphere(.17,'stucco',hex('#d98a35'),{sy:.35,m:8,n:14}));g.at(0,.045,0,0,()=>g.sphere(.09,'plain',hex('#a8321f'),{sy:.4,m:5,n:9}));return g.build()})()));
K.add=(k,x,y,z,o={})=>{const s=new BX.Skin(k==='big'?bg():k==='heal'?fm():gm(),1,.7);s.hard=true;s.nosh=k==='fr';const q={k,x,y,z,s,t:Math.random()*6,...o};K.list.push(q);return q};
K.drop=(x,y,z,n,k='fr')=>{if(k==='heal'){K.add('heal',x,y+1,z,{v:[BX.rnd(-1,1),4,BX.rnd(-1,1)],fy:y});return}const c=Math.min(8,Math.ceil(n/5)||1);for(let i=0;i<c;i++){const a=Math.random()*6.28,r=BX.rnd(1,2.6);K.add('fr',x,y+1,z,{n:n/c,v:[S(a)*r,BX.rnd(3.5,5.5),Cc(a)*r],fy:y})}};
K.clear=()=>{for(const q of K.list)q.s.remove();K.list=[]};
K.update=dt=>{const p=P.pos;K.list=K.list.filter(q=>{q.t+=dt;if(q.v){q.v[1]-=12*dt;q.x+=q.v[0]*dt;q.y+=q.v[1]*dt;q.z+=q.v[2]*dt;const f=(q.fy||0)+.5;if(q.y<f&&q.v[1]<0){q.y=f;if(Math.abs(q.v[1])<1.6)q.v=null;else{q.v[1]*=-.45;q.v[0]*=.6;q.v[2]*=.6}}}
  const dx=p[0]-q.x,dy=p[1]+.9-q.y,dz=p[2]-q.z,d=Math.hypot(dx,dy,dz);if(d>70){q.s.x=q.x;q.s.y=q.y;q.s.z=q.z;q.s.set(0,M.trs(q.x,q.y,q.z));return true}
  if(q.k!=='big'&&d<2.7&&q.t>.4&&!P.dead){const k=Math.min(1,dt*(5+(2.7-d)*5));q.x+=dx*k;q.y+=dy*k;q.z+=dz*k;q.v=null}
  if(d<(q.k==='big'?1.5:.75)&&!P.dead&&q.t>.25){q.s.remove();if(q.k==='fr'){P.s.fr+=q.n;if(q.id!==undefined)BX.Game.got[q.id]=1;BX.Audio.coin();BX.UI.coin()}else if(q.k==='heal'){P.s.bag.sopaipilla++;BX.UI.toast('Recogiste una sopaipilla');BX.Audio.heal()}else{BX.Audio.big();BX.Combat.burst([q.x,q.y,q.z],[.4,.9,1],34,8);BX.Quests.got(q.id)}return false}
  const b=q.k==='big'?Math.sin(q.t*1.7)*.14:Math.sin(q.t*2.4)*.07;q.s.set(0,M.trs(q.x,q.y+b,q.z,q.t*1.6));q.s.x=q.x;q.s.y=q.y;q.s.z=q.z;if(q.k==='big'){BX.R.sprite(0,[q.x,q.y+b,q.z],3.4+Math.sin(q.t*3)*.3,[.25,.8,1],.6);BX.R.flat(6,q.x,q.y-.75,q.z,1.1,[.3,.85,1],.7);const X=BX.R.right,h=22;BX.R.fxQuad(7,[q.x-X[0]*.35,q.y,q.z-X[2]*.35],[q.x+X[0]*.35,q.y,q.z+X[2]*.35],[q.x+X[0]*.35,q.y+h,q.z+X[2]*.35],[q.x-X[0]*.35,q.y+h,q.z-X[2]*.35],[.2,.7,1],.45,[[0,1],[1,1],[1,0],[0,0]])}else if(q.k==='fr')BX.R.sprite(0,[q.x,q.y+b,q.z],.9,[.2,.75,1],.5);return true})};
/* ---------- cámara ---------- */
const C=BX.Camera={yaw:-1.57,pitch:.2,d:4.4,dist:4.4,f:[0,0,0],eye:[0,0,0],at:[0,0,0],fov:.98,cine:null,
  snap(){C.f=[P.pos[0],P.pos[1]+1.45,P.pos[2]];C.d=C.dist},
  update(dt){const I=BX.Input;if(BX.Game.free||P.dead){C.yaw-=I.lx*(BX.Game.sens||1);C.pitch=clamp(C.pitch+I.ly*(BX.Game.sens||1),-.55,1.25)}I.lx=I.ly=0;
    // ayuda suave: la cámara acompaña al correr con palanca táctil o mando
    if(I.mx&&(I.touch||BX.Game.pad)&&BX.Game.free)C.yaw-=I.mx*dt*.75;
    const T=[P.pos[0],P.pos[1]+1.45,P.pos[2]],k=1-Math.exp(-14*dt),ky=1-Math.exp(-(P.gr?9:6)*dt);C.f[0]+=(T[0]-C.f[0])*k;C.f[2]+=(T[2]-C.f[2])*k;C.f[1]+=(T[1]-C.f[1])*ky;
    if(C.cine){const c=C.cine(dt);C.eye=c.e;C.at=c.a;C.fov=lerp(C.fov,c.f||.85,1-Math.exp(-3*dt));return}
    const boss=BX.Enemies.list.some(e=>e.k==='guardian'&&!e.dead&&e.st!=='sleep'&&Math.hypot(e.x-P.pos[0],e.z-P.pos[2])<30);C.dist=lerp(C.dist,boss?7.4:BX.R.cave?3.4:4.5,1-Math.exp(-2*dt));
    const cp=Cc(C.pitch),d=[-S(C.yaw)*cp,S(C.pitch),-Cc(C.yaw)*cp],sh=[-Cc(C.yaw)*.32,0,S(C.yaw)*.32],a=[C.f[0]+sh[0],C.f[1],C.f[2]+sh[2]];let L=Math.min(C.dist,BX.World.ray(a,d,C.dist+.3)-.28);if(d[1]<0)L=Math.min(L,(a[1]-(BX.R.cave?.25:Math.max(0,0)+.25))/-d[1]);if(BX.R.cave&&d[1]>0)L=Math.min(L,(3.6-a[1])/d[1]);L=Math.max(.7,L);C.d=L<C.d?lerp(C.d,L,1-Math.exp(-30*dt)):lerp(C.d,L,1-Math.exp(-4*dt));
    C.eye=V.add(a,V.mul(d,C.d));C.at=V.add(a,V.mul(d,-3));C.fov=lerp(C.fov,.98+(P.rollT>0?.07:0)+(P.glide?.08:0),1-Math.exp(-6*dt));P.ch.sk.fx[3]=1;const near=C.d<1.0;P.ch.sk.hide=near;P.staff.hide=near}};
}
