'use strict';
// Personajes con huesos: poses por estado, pies con cinemática inversa, orejas y cola con física
{
const {M,V,D,clamp,lerp,ss,Spring,angTo}=BX;const sin=Math.sin,cos=Math.cos,abs=Math.abs,PI=Math.PI;
const N=MODELS.bones.length,I={};MODELS.bones.forEach((b,i)=>I[b]=i);const J=MODELS.joints,PA=MODELS.parent;
const cache={};BX.model=k=>cache[k]||(cache[k]=BX.R.mesh(BX.decode(MODELS.m[k])));
class Skin{constructor(mesh,n,r=1.2){this.m=mesh;this.bn=new Float32Array(n*12);this.fx=[0,0,1,1];this.fxc=[.3,.9,1];this.r=r;this.x=this.y=this.z=0;BX.R.skins.push(this)}
  set(i,m){const b=this.bn,o=i*12;b[o]=m[0];b[o+1]=m[4];b[o+2]=m[8];b[o+3]=m[12];b[o+4]=m[1];b[o+5]=m[5];b[o+6]=m[9];b[o+7]=m[13];b[o+8]=m[2];b[o+9]=m[6];b[o+10]=m[10];b[o+11]=m[14]}
  remove(){const i=BX.R.skins.indexOf(this);if(i>=0)BX.R.skins.splice(i,1)}}
BX.Skin=Skin;
// largos de pierna en el plano sagital
const hip=J[I.legL],kn=J[I.shinL],an=J[I.footL],L1=Math.hypot(kn[1]-hip[1],kn[2]-hip[2]),L2=Math.hypot(an[1]-kn[1],an[2]-kn[2]),A1=Math.atan2(kn[2]-hip[2],hip[1]-kn[1]),A2=Math.atan2(an[2]-kn[2],kn[1]-an[1]);
const P0={hy:0,hz:0,hx:0,rx:0,ry:0,rz:0,cx:0,cy:0,cz:0,nx:0,ny:0,nz:0, laf:.0,lao:.42,lab:.25,lat:0, raf:0,rao:.42,rab:.25,rat:0, lz:0,ly:0,lr:0,lx:0, rz_:0,ry_:0,rr:0,rx_:0, jaw:0,lid:0,brow:0};
class Char{
  constructor(kind,s=1.15){this.kind=kind;this.s=s;this.sk=new Skin(BX.model(kind),N);this.p={...P0};this.ph=0;this.t=Math.random()*9;this.pos=[0,0,0];this.yaw=0;this.mats=Array.from({length:N},()=>M.id());this.w=Array.from({length:N},()=>M.id());
    this.eL=new Spring(170,8);this.eR=new Spring(160,7.5);this.tail=Array.from({length:6},(_,i)=>[new Spring(120-i*10,9),new Spring(110-i*9,8)]);this.sq=new Spring(330,17);this.lean=new Spring(120,14);this.bl=2;this.look=[0,0];this.lookT=null;this.v=0;this.vy=0;this.gr=true;this.act=null;this.at=0;this.talk=0;this.air=0;this.land=0;this.pyaw=0;this.idle=0;this.g=0;this.gT=4;this.flip=0;this.hands=null}
  do(a,d){this.act=a;this.at=0;this.ad=d}
  pose(dt){const o={...P0},t=this.t+=dt,v=this.v,br=sin(t*2.2);let rate=14;this.at+=dt;if(this.act&&this.at>this.ad)this.act=null;const q=this.act?this.at/this.ad:0;
    if(this.mode==='dead'){o.rx=-1.45;o.hy=-.36;o.laf=1.6;o.raf=1.4;o.lao=1;o.rao=1;o.lid=1;rate=7}
    else if(this.act==='roll'){const c=sin(q*PI);o.hy=-.17*c;o.cx=.95*c;o.nx=.7*c;o.laf=1.2*c;o.raf=1.2*c;o.lab=1.7*c;o.rab=1.7*c;o.ly=o.ry_=.16*c;o.lz=.10*c;o.rz_=.12*c;rate=40;this.flip=ss(0,1,q)*2*PI}
    else if(this.mode==='win'){const c=t*6.5,u=abs(sin(c));o.hy=.02-.05*(1-u);o.laf=2.7+.2*sin(c*2);o.raf=2.7-.2*sin(c*2);o.lao=.55;o.rao=.55;o.lab=.35;o.rab=.35;o.nx=-.15;o.cz=.06*sin(c);o.jaw=.5;rate=18}
    else if(this.act==='hurt'){o.cx=-.32;o.nx=-.25;o.laf=.9;o.raf=.8;o.lao=1;o.rao=1;o.lab=.9;o.rab=.9;o.hz=-.05;o.lid=.8;rate=32}
    else if(!this.gr){const k=clamp(this.vy/6,-1,1);rate=13;if(this.glide){const w=sin(t*13)*.07;o.laf=1.5+w;o.raf=1.5-w;o.lao=1.35;o.rao=1.35;o.lab=.25;o.rab=.25;o.cx=.12;o.ly=.05;o.ry_=.09;o.lz=.05;o.rz_=-.09;o.lr=.4;o.rr=.6;o.nx=.1}
      else if(k>0){o.cx=.12*k;o.laf=lerp(.4,-.5,k);o.raf=lerp(.8,2.5,k);o.rab=lerp(1.0,.35,k);o.lab=.7;o.lz=.14;o.ly=.15;o.lr=-.1;o.rz_=-.12;o.ry_=.05;o.rr=.8;o.nx=-.18*k}
      else{const w=sin(t*20)*.18*-k;o.laf=lerp(.4,1.0,-k)+w;o.raf=lerp(.8,1.0,-k)-w;o.lao=lerp(.6,1.35,-k);o.rao=lerp(.6,1.35,-k);o.lab=.7;o.rab=.7;o.lz=.08;o.ly=.07;o.rz_=-.05;o.ry_=.10;o.cx=.05;o.nx=.2*-k;o.lr=-.25;o.rr=.15}}
    else if(v>.25){const k=clamp((v-1.2)/5,0,1),S=lerp(.10,.245,k),lift=lerp(.05,.15,k),du=lerp(.62,.42,k),cyc=v/this.s/(2*S/du);const old=this.ph;this.ph+=cyc*dt;if((old*2|0)!==(this.ph*2|0))this.onStep?.(k);
      const ft=p=>{p=((p%1)+1)%1;if(p<du){const a=p/du;return[S*(1-2*a),0,a<.2?-.3*(1-a/.2):a>.62?.75*ss(.62,1,a):0]}const a=(p-du)/(1-du);return[-S+2*S*ss(0,1,a),lift*Math.pow(sin(a*PI),.8),lerp(.95,-.3,ss(0,1,a*1.05))]};
      const a=ft(this.ph),b=ft(this.ph+.5),c=cos(this.ph*2*PI+.35);[o.lz,o.ly,o.lr]=a;[o.rz_,o.ry_,o.rr]=b;o.lx=-.03*k;o.rx_=.03*k;o.hy=-lerp(.012,.035,k)+lerp(.006,.022,k)*cos(this.ph*4*PI-.9+PI);o.hx=.012*sin(this.ph*2*PI);
      o.cx=lerp(.05,.24,k);o.ry=-.10*c*lerp(.5,1,k);o.cy=.26*c*lerp(.4,1,k);o.nx=-lerp(.03,.18,k)+.03*sin(this.ph*4*PI);o.ny=-.12*c*k;o.rz=.03*sin(this.ph*2*PI);
      const sw=lerp(.38,1.0,k),be=lerp(.3,1.45,k);o.laf=-c*sw+.05;o.raf=c*sw+.05;o.lab=be-.25*c*k;o.rab=be+.25*c*k;o.lao=o.rao=lerp(.12,.2,k);o.lat=o.rat=.25*k;rate=lerp(18,34,k)}
    else{o.hy=-.008+.005*br;o.cx=.02*br;o.laf=.05+.03*br;o.raf=.05+.03*br;o.lao=o.rao=.14;o.lab=o.rab=.28+.03*br;o.hx=.014*sin(t*.8);o.rz=.02*sin(t*.8);o.cz=-.025*sin(t*.8+.3);o.nx=.02*sin(t*2.2-.5);o.ny=.10*sin(t*.37);rate=9;
      if((this.gT-=dt)<0){this.g=this.g?0:1+(Math.random()*3|0);this.gT=this.g?2.2:3+Math.random()*4;this.g0=t}const u=t-(this.g0||0);
      if(this.pp==='talk'||this.talk>0){const w=t*3.1;o.raf=.75+.3*sin(w);o.rab=1.25+.3*sin(w*1.3+1);o.rao=.25;o.rat=-.3;o.laf=.35+.18*sin(w*.8+2);o.lab=.9;o.ny=.10*sin(w*.7);o.nx=.06*sin(w*1.4)}
      else if(this.g===1){o.raf=2.5;o.rab=.4;o.rao=.35+.28*sin(u*10);o.cz=-.05}else if(this.g===2){o.ny=u<1.1?-.75:.75;o.cy=o.ny*.25}else if(this.g===3){const c=sin(min1(u/2)*PI);o.laf=o.raf=2.9*c;o.lao=o.rao=.35;o.hy+=.012*c;o.nx=-.2*c;o.cx=-.12*c;o.lid=.7*c}}
    if(this.land>0){this.land-=dt;o.hy-=this.land*.55;o.cx+=this.land*1.1;rate=Math.max(rate,26)}
    if(this.act&&this.act.startsWith('atk')){const k=+this.act[3];rate=36;const w=ss(0,.28,q),s=ss(.28,.5,q),r=1-ss(.7,1,q);
      if(k===1){o.raf=lerp(o.raf,lerp(2.2,1.15,s),w*r);o.rao=lerp(o.rao,lerp(1.3,-.5,s),w*r);o.rab=lerp(o.rab,lerp(1.1,.15,s),w*r);o.cy=lerp(o.cy,lerp(-.75,.75,s),w*r);o.cx+=.12*s*r}
      if(k===2){o.raf=lerp(o.raf,lerp(1.2,1.3,s),w*r);o.rao=lerp(o.rao,lerp(-.7,1.5,s),w*r);o.rab=lerp(o.rab,lerp(.9,.15,s),w*r);o.cy=lerp(o.cy,lerp(.8,-.7,s),w*r)}
      if(k===3){o.raf=lerp(o.raf,lerp(3.3,.75,s),w*r);o.rao=.1;o.rab=lerp(o.rab,lerp(.9,.1,s),w*r);o.laf=lerp(o.laf,lerp(2.9,.8,s),w*r);o.lab=lerp(o.lab,lerp(1.0,.35,s),w*r);o.cx=lerp(o.cx,lerp(-.35,.6,s),w*r);o.hy-=.07*s*r}
      o.nx-=o.cx*.5}
    if(this.act==='cast'){const w=ss(0,.25,q),s=ss(.25,.42,q),r=1-ss(.75,1,q);rate=34;o.laf=lerp(o.laf,lerp(.6,1.62,s),w*r);o.lab=lerp(o.lab,lerp(1.9,.05,s),w*r);o.lao=lerp(o.lao,.0,w*r);o.cy=lerp(o.cy,lerp(.45,-.45,s),w*r);o.cx+=.1*s*r}
    if(this.sit){o.hy=-.27;o.lz=.27;o.rz_=.25;o.ly=o.ry_=-.0;o.laf=.6;o.raf=.6;o.lab=.9;o.rab=.9}
    const k=1-Math.exp(-rate*dt);for(const n in o)this.p[n]+=(o[n]-this.p[n])*k;if(this.act!=='roll')this.flip=0;
    // mirada
    let ly=0,lx=0;if(this.lookT){const d=V.sub(this.lookT,[this.pos[0],this.pos[1]+1.35*this.s,this.pos[2]]),h=Math.hypot(d[0],d[2]);ly=clamp(BX.angDif(this.yaw,Math.atan2(d[0],d[2])),-1.15,1.15);lx=clamp(-Math.atan2(d[1],h),-.5,.6);if(abs(BX.angDif(this.yaw,Math.atan2(d[0],d[2])))>2)ly=0}const lk=1-Math.exp(-6*dt);this.look[0]+=(ly-this.look[0])*lk;this.look[1]+=(lx-this.look[1])*lk;
    // física de orejas y cola
    const dy=BX.angDif(this.pyaw,this.yaw)/Math.max(dt,.004);this.pyaw=this.yaw;const vy=this.gr?0:this.vy,lag=clamp(-v*.035,-.3,0);
    this.eL.step(clamp(lag+vy*.05-dy*.03,-.55,.5),dt);this.eR.step(clamp(lag+vy*.05+dy*.03,-.55,.5),dt);if(Math.random()<dt*.25)this.eL.v+=5;if(Math.random()<dt*.25)this.eR.v+=5;
    this.tail.forEach(([a,b],i)=>{const u=i/5,run=min1(v/5);a.step(clamp(-dy*.05*(.4+u),-.5,.5)+sin(t*(run>.2?8:1.9)-i*.7)*(.09+.07*u),dt);b.step(lerp(.20-.02*i,.02,run)+clamp(vy*.03,-.2,.2)+sin(t*1.4-i*.5)*.03,dt)});
    this.sq.step(0,dt);this.lean.step(clamp(dy*v*.006,-.22,.22),dt);
    this.bl-=dt;if(this.bl<0){if(this.bl<-.12)this.bl=Math.random()<.2?.18:1.5+Math.random()*3}
    const tk=this.talk>0?abs(sin(t*11))*.32*(.5+.5*sin(t*3.7)):0;if(this.talk>0)this.talk-=dt;this.p.jaw=lerp(this.p.jaw,o.jaw+tk,1-Math.exp(-25*dt))}
  update(dt){this.pose(dt);const p=this.p,m=this.mats,w=this.w,jo=(b,ry,rx,rz)=>{m[I[b]]=M.joint(J[I[b]],ry,rx,rz)};
    const sq=clamp(this.sq.x,-.3,.32),sy=this.s*(1+sq),sx=this.s*(1-sq*.5);
    const root=M.trs(this.pos[0],this.pos[1],this.pos[2],this.yaw,0,-this.lean.x);for(let k=0;k<3;k++){root[k]*=sx;root[4+k]*=sy;root[8+k]*=sx}
    if(this.flip){const c=.55;const f=M.joint([0,c,0],0,this.flip,0);BX.M.mul(root.slice(),f,root)}
    const hp=M.joint(J[I.hips],p.ry,p.rx,p.rz);hp[12]+=p.hx;hp[13]+=p.hy;hp[14]+=p.hz;m[0]=hp;jo('chest',p.cy,p.cx,p.cz);jo('head',p.ny+this.look[0]*.75-p.cy*.5,p.nx+this.look[1]*.8-p.cx*.55,p.nz-p.cz*.5);
    const e=this.eL.x,f=this.eR.x;jo('earL',-e*.5,e,-e*.35);jo('earR',f*.5,f,f*.35);
    const lid=clamp(p.lid+(this.bl<0?1:0),0,1)*1.45;jo('lidL',0,lid,0);jo('lidR',0,lid,0);const ex=clamp(this.look[0]*.35,-.3,.3),ey=clamp(this.look[1]*.35,-.2,.2);jo('eyeL',ex,ey,0);jo('eyeR',ex,ey,0);jo('jaw',0,p.jaw,0);
    // brazos: aducción desde la postura en A y luego balanceo
    const arm=(s,af,ao,ab,at)=>{const a=s>0?'L':'R',r0=-.68*s+ao*s;m[I['arm'+a]]=(()=>{const A=M.trs(0,0,0,at*-s,-af,0),B=M.trs(0,0,0,0,0,r0),q=M.mul(A,B),j=J[I['arm'+a]],o=M.pt(q,j);q[12]=j[0]-o[0];q[13]=j[1]-o[1];q[14]=j[2]-o[2];return q})();
      // el codo flexiona hacia adelante en el marco del brazo
      const j=J[I['fore'+a]],ax=V.norm([cos(r0*0),0,0]),dA=.68*s;const Q=M.mul(M.mul(M.trs(0,0,0,0,0,dA),M.trs(0,0,0,0,-ab,0)),M.trs(0,0,0,0,0,-dA)),o=M.pt(Q,j);Q[12]=j[0]-o[0];Q[13]=j[1]-o[1];Q[14]=j[2]-o[2];m[I['fore'+a]]=Q;jo('hand'+a,0,0,0)};
    arm(1,p.laf,p.lao,p.lab,p.lat);arm(-1,p.raf,p.rao,p.rab,p.rat);
    // piernas: tobillo objetivo -> ángulos de cadera y rodilla
    const leg=(a,z,y,r,x)=>{const tx=z-p.hz+an[2]-hip[2]+(r>0?sin(r)*.05:0),ty=(hip[1]+p.hy)-(an[1]+Math.max(-.02,y)+(r>0?sin(r)*.16:-sin(r)*.05));let d=Math.hypot(tx,ty);const mx=(L1+L2)*.999;d=clamp(d,.07,mx);const b=Math.atan2(tx,ty),c=Math.acos(clamp((L1*L1+d*d-L2*L2)/(2*L1*d),-1,1)),th=b+c,kx=sin(th)*L1,ky=cos(th)*L1,sh=Math.atan2(sin(b)*d-kx,cos(b)*d-ky);
      const u=-(th-A1),k=-(sh-A2)-u;jo('leg'+a,0,u-p.rx,x*(a==='L'?1:1)*3);jo('shin'+a,0,k,0);jo('foot'+a,0,r-u-k,0)};
    leg('L',p.lz,p.ly,p.lr,p.lx);leg('R',p.rz_,p.ry_,p.rr,p.rx_);
    this.tail.forEach(([a,b],i)=>jo('t'+(i+1),a.x,b.x,0));
    for(let i=0;i<N;i++){w[i]=M.mul(PA[i]<0?root:w[PA[i]],m[i]);this.sk.set(i,w[i])}this.sk.x=this.pos[0];this.sk.y=this.pos[1];this.sk.z=this.pos[2]}
  bone(b,p){return M.pt(this.w[I[b]],p)}
}
const min1=x=>Math.min(1,Math.max(0,x));
BX.Char=Char;BX.J=J;BX.BI=I;
}
