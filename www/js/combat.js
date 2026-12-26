'use strict';
// Combate: daño, golpes, pulso Nexum, partículas y ondas
{
const {V,clamp,lerp,ss,rnd}=BX;const S=Math.sin,Cc=Math.cos;
const C=BX.Combat={parts:[],waves:[],pulses:[],rings:[],slashes:[]};
C.clear=()=>{C.parts=[];C.waves=[];C.pulses=[];C.rings=[];C.slashes=[]};
C.spark=(p,c)=>{if(C.parts.length<240)C.parts.push({p:p.slice(),v:[rnd(-.6,.6),rnd(-.2,.9),rnd(-.6,.6)],t:0,l:rnd(.25,.5),s:rnd(.12,.28),c,g:0})};
C.burst=(p,c,n=10,sp=5)=>{for(let i=0;i<n&&C.parts.length<240;i++){const a=rnd(0,6.28),u=rnd(-.3,1),k=rnd(.3,1)*sp;C.parts.push({p:p.slice(),v:[S(a)*k,u*k,Cc(a)*k],t:0,l:rnd(.3,.7),s:rnd(.12,.34),c,g:9})}};
C.dust=(x,y,z,n=5)=>{for(let i=0;i<n&&C.parts.length<240;i++){const a=rnd(0,6.28),k=rnd(.5,2);C.parts.push({p:[x+S(a)*.3,y+.12,z+Cc(a)*.3],v:[S(a)*k,rnd(.3,1),Cc(a)*k],t:0,l:rnd(.4,.8),s:rnd(.4,.8),c:[.55,.5,.44],g:-.2,k:8,a:.35})}};
C.ring=(p,c,r)=>C.rings.push({p,c,r,t:0});
C.slash=(p,yaw,c,k=1)=>C.slashes.push({p,yaw,c,t:0,k});
C.hurt=(n,d,who)=>{const p=BX.Player;if(p.inv>0||p.dead||BX.Game.busy||BX.Game.state!=='play')return false;n=Math.round(n*(p.s.gear?.85:1));p.s.hp-=n;p.inv=.9;p.last=who;const l=Math.hypot(d[0],d[2])||1;p.kb=[d[0]/l*6.5,d[2]/l*6.5];p.ch.do('hurt',.4);p.atk=0;p.fl=1;BX.Game.shake=Math.max(BX.Game.shake,.3);BX.Audio.hurt();BX.UI.float([p.pos[0],p.pos[1]+2,p.pos[2]],'-'+n,'bad');BX.UI.flash();if(p.s.hp<=0)p.die();return true};
C.hit=(e,n,dir,kind)=>{if(e.dead)return;if(e.k==='guardian'){if(e.st==='sleep'||e.st==='wake')return;if(e.st!=='open'){n=Math.max(1,n*.16);BX.Audio.clank();if(!(e.tip>0)){BX.UI.toast('Su armadura resiste. Espera a que abra el núcleo');e.tip=1}}}if(e.k==='sombra'&&e.ghost){return}
  const crit=Math.random()<.12;n=Math.round(n*(crit?1.7:1)*rnd(.92,1.08));e.hp-=n;e.fl=1;e.seen=6;const w=e.k==='guardian'?0:e.k==='centinela'?2.2:6;e.kv=[dir[0]*w,dir[2]*w];if(e.k!=='guardian'&&e.k!=='centinela'&&e.st!=='wind')e.stun=.22;if(e.k==='dron'&&kind==='melee'){e.stun=.3;if(e.st==='wind'){e.st='chase';e.cd=1;e.glow=0}}if(e.st==='idle')e.st='chase';e.cd=e.cd??1;
  const y=e.y+(e.k==='dron'?(e.ay||1.4):e.d.h*.55);BX.UI.float([e.x,y+.7,e.z],n+(crit?'!':''),crit?'crit':'');C.burst([e.x-dir[0]*.3,y,e.z-dir[2]*.3],crit?[1,.85,.3]:[.4,.9,1],crit?12:7);BX.Audio.hit();BX.Game.stop=Math.max(BX.Game.stop,kind==='melee'?.05:.03);if(e.hp<=0)C.kill(e)};
C.kill=e=>{e.dead=.001;e.st='dead';BX.Audio.boom();const y=e.y+e.d.h*.5;C.burst([e.x,y,e.z],[.35,.9,1],24,7);C.ring([e.x,e.y+.1,e.z],[.35,.9,1],e.d.r*4);BX.Player.gain(e.d.xp);BX.Pickups.drop(e.x,e.y,e.z,e.d.fr);if(Math.random()<.16&&e.k!=='guardian')BX.Pickups.drop(e.x,e.y,e.z,0,'heal');BX.Quests.killed(e)};
// golpe cuerpo a cuerpo con el Bastón Conector
C.melee=k=>{const p=BX.Player,y=p.ch.yaw,R=k===3?2.9:2.4,arc=k===3?1.2:1.35;let any=false;for(const e of BX.Enemies.list){if(e.dead)continue;const dx=e.x-p.pos[0],dz=e.z-p.pos[2],d=Math.hypot(dx,dz)-e.d.r;if(d>R||Math.abs(e.y-p.pos[1])>2.2)continue;if(d>.35&&Math.abs(BX.angDif(y,Math.atan2(dx,dz)))>arc)continue;const l=Math.hypot(dx,dz)||1;C.hit(e,p.dmg()*(k===3?1.75:1),[dx/l,0,dz/l],'melee');any=true}
  for(const b of BX.World.breaks||[])if(b.on&&Math.hypot(b.x-p.pos[0],b.z-p.pos[2])<R+.6){b.hit()}return any};
C.pulse=()=>{const p=BX.Player,y=p.ch.yaw,o=[p.pos[0]+S(y)*.8,p.pos[1]+1.05,p.pos[2]+Cc(y)*.8];const t=p.aim();let d=[S(y),0,Cc(y)];if(t){const q=[t.x,t.y+(t.k==='dron'?(t.ay||1.4):t.d.h*.5),t.z];d=V.norm(V.sub(q,o))}C.pulses.push({p:o,d,t:0,yaw:Math.atan2(d[0],d[2]),h:new Set});BX.Audio.cast();C.ring([o[0],p.pos[1]+.1,o[2]],[.3,.85,1],1.6)};
C.update=dt=>{const P=BX.Player,R=BX.R;
  C.parts=C.parts.filter(p=>(p.t+=dt)<p.l);for(const p of C.parts){p.v[1]-=p.g*dt;const k=Math.exp(-1.8*dt);for(let i=0;i<3;i++){p.v[i]*=i===1?1:k;p.p[i]+=p.v[i]*dt}if(p.p[1]<.03&&p.g>0){p.p[1]=.03;p.v[1]*=-.4}const q=p.t/p.l;R.sprite(p.k||0,p.p,p.s*(p.k?1+q*1.4:1-q*.6),p.c,(p.a||1)*(1-q))}
  C.rings=C.rings.filter(r=>(r.t+=dt)<.5);for(const r of C.rings)R.flat(6,r.p[0],r.p[1],r.p[2],r.r*ss(0,1,r.t/.5)+.2,r.c,1-r.t/.5);
  C.slashes=C.slashes.filter(s=>(s.t+=dt)<.2);for(const s of C.slashes){const q=s.t/.2,n=9,r0=.7,r1=1.75;for(let i=0;i<n;i++){const a=u=>s.yaw+(s.k%2?1:-1)*(1.25-u*2.5),u0=i/n,u1=(i+1)/n;if(u0>q*1.6)continue;const f=(u,r)=>{const t=a(u);return[s.p[0]+S(t)*r-S(s.yaw)*.6,s.p[1]+(s.k===3?(.5-u)*1.6:(.5-u)*.5*(s.k%2?1:-1)),s.p[2]+Cc(t)*r-Cc(s.yaw)*.6]};R.fxQuad(7,f(u0,r0),f(u1,r0),f(u1,r1),f(u0,r1),s.c,(1-q)*(.3+u0*.7),[[.25,0],[.25,.2],[.9,.2],[.9,0]])}}
  C.pulses=C.pulses.filter(s=>{s.t+=dt;const v=17*dt,hit=BX.World.ray(s.p,s.d,v+.2);s.p=V.add(s.p,V.mul(s.d,v));const z=.9+s.t*1.6,X=[Cc(s.yaw),0,-S(s.yaw)],U=[0,1,0];for(let k=0;k<3;k++){const w=z*(1-k*.18),o=V.sub(s.p,V.mul(s.d,k*.28)),f=(a,b)=>[o[0]+X[0]*a*w+s.d[0]*b*0,o[1]+U[1]*b*w,o[2]+X[2]*a*w];R.fxQuad(4,f(-1,-1),f(1,-1),f(1,1),f(-1,1),[.35,.9,1],(1-s.t/.85)*(1-k*.28),[[1,1],[1,0],[0,0],[0,1]].map(q=>[1-q[1],q[0]]))}R.sprite(0,s.p,z*2.2,[.2,.7,1],.6*(1-s.t/.85));if(Math.random()<dt*40)C.spark(s.p,[.4,.9,1]);
    for(const e of BX.Enemies.list){if(e.dead||s.h.has(e))continue;const y=e.y+(e.k==='dron'?(e.ay||1.4):e.d.h*.5);if(Math.hypot(e.x-s.p[0],e.z-s.p[2])<e.d.r+z*.75&&Math.abs(y-s.p[1])<e.d.h*.6+1){s.h.add(e);C.hit(e,P.dmg()*1.9,s.d,'pulse');if(e.k==='sombra')e.dis=1}}
    if(hit<v+.15){C.burst(s.p,[.4,.9,1],10);return false}return s.t<.85});
  C.waves=C.waves.filter(w=>{w.r+=w.v*dt;R.flat(6,w.x,w.y+.12,w.z,w.r/.9,[.4,.9,1],1);R.flat(6,w.x,w.y+.5,w.z,w.r/.9,[.3,.7,1],.5);const p=P.pos,d=Math.hypot(p[0]-w.x,p[2]-w.z);if(!w.hit&&Math.abs(d-w.r)<.55&&p[1]-w.y<.65&&Math.abs(p[1]-w.y)<2){w.hit=true;C.hurt(w.dmg,[p[0]-w.x,0,p[2]-w.z],w.n)}return w.r<w.max})};
}
