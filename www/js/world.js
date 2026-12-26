'use strict';
// Distrito Cian: interpretación propia de la Plaza de los Héroes y manzanas vecinas.
// Medidas en metros tomadas del trazado de OpenStreetMap (x = oriente, z = sur, origen = monumento).
{
const {Geo,M,V,hex,clamp,lerp,ss,rand}=BX;
const W=BX.World={boxes:[],cyls:[],ramps:[],grid:new Map(),dyn:[],zones:[],geos:[],inter:[]};
/* ---------- colisiones ---------- */
W.solid=(x0,y0,z0,x1,y1,z1,o={})=>{const b={x0,y0,z0,x1,y1,z1,on:true,...o};W.boxes.push(b);return b};
W.cyl=(x,z,r,y0,y1,o={})=>{const c={x,z,r,y0,y1,on:true,...o,x0:x-r,x1:x+r,z0:z-r,z1:z+r};W.cyls.push(c);return c};
W.ramp=(x0,z0,x1,z1,ya,yb,ax)=>{const r={x0,z0,x1,z1,ya,yb,ax,on:true,ramp:1};W.ramps.push(r);return r};
const CELL=8;const key=(a,b)=>a*4096+b;
W.index=()=>{W.grid.clear();for(const l of[W.boxes,W.cyls,W.ramps])for(const b of l){b.t=l===W.cyls?1:l===W.ramps?2:0;for(let a=Math.floor(b.x0/CELL);a<=Math.floor(b.x1/CELL);a++)for(let c=Math.floor(b.z0/CELL);c<=Math.floor(b.z1/CELL);c++){const k=key(a,c);if(!W.grid.has(k))W.grid.set(k,[]);W.grid.get(k).push(b)}}};
let stamp=0;W.near=(x,z,r)=>{const o=[];stamp++;for(let a=Math.floor((x-r)/CELL);a<=Math.floor((x+r)/CELL);a++)for(let c=Math.floor((z-r)/CELL);c<=Math.floor((z+r)/CELL);c++){const l=W.grid.get(key(a,c));if(l)for(const b of l)if(b.s!==stamp&&b.on){b.s=stamp;o.push(b)}}return o};
const rampY=(r,x,z)=>{const t=clamp(r.ax==='x'?(x-r.x0)/(r.x1-r.x0):(z-r.z0)/(r.z1-r.z0),0,1);return lerp(r.ya,r.yb,t)};
const STEP=.48;
// piso bajo los pies
W.floor=(x,z,y,r=.22)=>{let f=0;for(const b of W.near(x,z,r+.1)){if(b.t===2){if(x>b.x0-r&&x<b.x1+r&&z>b.z0-r&&z<b.z1+r){const q=rampY(b,x,z);if(q<=y+STEP+.15&&q>f)f=q}}else if(b.y1<=y+STEP&&b.y1>f){if(b.t===1?Math.hypot(x-b.x,z-b.z)<b.r+r*.6:(x>b.x0-r*.6&&x<b.x1+r*.6&&z>b.z0-r*.6&&z<b.z1+r*.6))f=b.y1}}return f};
// empuja un cilindro fuera de los obstáculos
W.push=(p,r,h)=>{let hit=false;for(let it=0;it<2;it++)for(const b of W.near(p[0],p[2],r)){if(b.t===2)continue;if(b.y1<=p[1]+STEP||b.y0>=p[1]+h)continue;
    if(b.t===1){const dx=p[0]-b.x,dz=p[2]-b.z,d=Math.hypot(dx,dz),m=b.r+r;if(d<m){const k=d>1e-4?m/d:0;p[0]=b.x+(k?dx*k:m);p[2]=b.z+dz*k;hit=true}}
    else{const nx=clamp(p[0],b.x0,b.x1),nz=clamp(p[2],b.z0,b.z1),dx=p[0]-nx,dz=p[2]-nz,d=Math.hypot(dx,dz);if(d<r){hit=true;if(d>1e-5){p[0]=nx+dx/d*r;p[2]=nz+dz/d*r}else{const q=[p[0]-b.x0,b.x1-p[0],p[2]-b.z0,b.z1-p[2]],m=Math.min(...q),i=q.indexOf(m);if(i===0)p[0]=b.x0-r;else if(i===1)p[0]=b.x1+r;else if(i===2)p[2]=b.z0-r;else p[2]=b.z1+r}}}}return hit};
// rayo contra cajas y cilindros (cámara y visión)
W.ray=(a,d,len,skipLow=0)=>{let t=len;for(let s=0;s<len+CELL;s+=CELL*.75){const x=a[0]+d[0]*Math.min(s,len),z=a[2]+d[2]*Math.min(s,len);for(const b of W.near(x,z,1)){if(b.t===2||b.thin||b.y1<skipLow)continue;let t0=0,t1=t,ok=true;for(const[i,l,h]of[[0,b.x0,b.x1],[1,b.y0,b.y1],[2,b.z0,b.z1]]){if(Math.abs(d[i])<1e-6){if(a[i]<l||a[i]>h){ok=false;break}}else{let p=(l-a[i])/d[i],q=(h-a[i])/d[i];if(p>q)[p,q]=[q,p];t0=Math.max(t0,p);t1=Math.min(t1,q);if(t0>t1){ok=false;break}}}if(ok&&t0>0&&t0<t)t=t0}if(s>t)break}return t};
/* ---------- ayudas de construcción ---------- */
const PINK='#e6a7a2',CREAM='#efe6d2',WHITE='#ece8df',OCHRE='#cf9440';
const C=h=>typeof h==='string'?hex(h):h;
const dirM=(a,b)=>{const L=Math.hypot(b[0]-a[0],b[1]-a[1]);return[M.trs(a[0],0,a[1],Math.atan2(-(b[1]-a[1]),b[0]-a[0])),L]};
// muro con vanos: a->b de izquierda a derecha visto desde afuera
function wall(g,a,b,y0,y1,o){const[m,L]=dirM(a,b);g.push(m);const col=C(o.col),tr=C(o.trim||CREAM),fl=o.floors||1,fh=(y1-y0)/fl,n=Math.max(1,Math.round(L/(o.bay||3.2))),bw=L/n,lay=o.lay||'stucco';
  for(let f=0;f<fl;f++){const y=y0+f*fh,shop=o.shop&&f===0,ww=shop?bw*.8:Math.min(bw*.62,o.ww||1.35),wh=shop?fh*.68:Math.min(fh*.62,o.wh||1.7),sl=shop?.12:(fh-wh)*(o.sill??.46),d=o.deep||.2,A=f===0&&y0<1?.62:1;
    for(let i=0;i<n;i++){const x=i*bw,cx=x+bw/2,wx0=cx-ww/2,wx1=cx+ww/2,wy0=y+sl,wy1=wy0+wh,blind=o.blind&&o.blind(i,f,n);
      if(blind){g.quad([x,y,0],[x+bw,y,0],[x+bw,y+fh,0],[x,y+fh,0],lay,col,{ao:[A,A,1,1],u:x*.3});continue}
      g.quad([x,y,0],[wx0,y,0],[wx0,y+fh,0],[x,y+fh,0],lay,col,{ao:[A,A,1,1],u:x*.3});g.quad([wx1,y,0],[x+bw,y,0],[x+bw,y+fh,0],[wx1,y+fh,0],lay,col,{ao:[A,A,1,1],u:wx1*.3});
      g.quad([wx0,y,0],[wx1,y,0],[wx1,wy0,0],[wx0,wy0,0],lay,col,{ao:[A,A,1,1],u:wx0*.3});g.quad([wx0,wy1,0],[wx1,wy1,0],[wx1,y+fh,0],[wx0,y+fh,0],lay,col,{u:wx0*.3});
      g.quad([wx0,wy0,0],[wx0,wy0,-d],[wx0,wy1,-d],[wx0,wy1,0],lay,col,{ao:[.8,.5,.5,.8]});g.quad([wx1,wy0,-d],[wx1,wy0,0],[wx1,wy1,0],[wx1,wy1,-d],lay,col,{ao:[.5,.8,.8,.5]});g.quad([wx0,wy1,-d],[wx1,wy1,-d],[wx1,wy1,0],[wx0,wy1,0],lay,col,{ao:[.4,.4,.6,.6]});g.quad([wx0,wy0,0],[wx1,wy0,0],[wx1,wy0,-d],[wx0,wy0,-d],lay,tr,{ao:[.9,.9,.6,.6]});
      const nu=shop?Math.max(1,Math.round(ww/1.5)):1;g.quad([wx0,wy0,-d],[wx1,wy0,-d],[wx1,wy1,-d],[wx0,wy1,-d],'window',C(o.frame||'#d8d4c8'),{uv:[[0,1],[nu,1],[nu,0],[0,0]],ao:[.8,.8,.65,.65]});
      if(!shop&&!o.plain){g.box(wx0-.1,wy0-.12,-.02,wx1+.1,wy0,.12,'stucco',tr,{skip:'b'});if(o.lintel)g.box(wx0-.12,wy1,-.02,wx1+.12,wy1+.2,.1,'stucco',tr,{skip:'b'})}
      if(o.bars&&f===0)for(let q=0;q<6;q++){const xx=lerp(wx0+.1,wx1-.1,q/5);g.box(xx-.015,wy0,.02,xx+.015,wy1,.05,'plain',C('#1e2326'),{skip:'tdb'})}
      if(shop&&o.awn){const ac=C(o.awn[i%o.awn.length]);g.quad([wx0-.1,wy1-.28,1.25],[wx1+.1,wy1-.28,1.25],[wx1+.1,wy1+.35,.02],[wx0-.1,wy1+.35,.02],'cloth',ac);g.quad([wx1+.1,wy1-.3,1.25],[wx0-.1,wy1-.3,1.25],[wx0-.1,wy1+.33,.02],[wx1+.1,wy1+.33,.02],'cloth',ac.map(v=>v*.6),{ao:[.6,.6,.5,.5]});g.quad([wx0-.1,wy1-.5,1.25],[wx1+.1,wy1-.5,1.25],[wx1+.1,wy1-.28,1.25],[wx0-.1,wy1-.28,1.25],'cloth',ac.map(v=>v*.85))}}
    if(o.belt&&f<fl-1)g.box(-.04,y+fh-.12,0,L+.04,y+fh+.12,.14,'stucco',tr,{skip:'b'})}
  if(o.plinth){g.box(0,y0,0,L,y0+(o.ph||.7),.07,'stucco',C(o.plinth),{skip:'bd',ab:.6})}
  if(o.corn!==0)g.box(-.12,y1-.3,-.1,L+.12,y1+.1,.26,'stucco',tr,{skip:'b'});
  if(o.sign!==undefined)signs(g,L,y0+fh*(o.shop?.86:.8),o.sign);
  g.pop()}
const SG=[];const signId=(t,c='#0f1c2c',f='#eaf6ff',st=0)=>{const i=SG.findIndex(s=>s.t===t);if(i>=0)return i;SG.push({t,c,f,st});return SG.length-1};
const signUV=i=>{const k=i%16,x=(k%2)/2,y=(k>>1)/8;return{lay:'sign'+(i>>4),uv:[[x+.002,y+.123],[x+.498,y+.123],[x+.498,y+.002],[x+.002,y+.002]]}};
const signQ=(g,i,x,y,z,w,h)=>{const q=signUV(i);g.quad([x-w/2,y-h/2,z],[x+w/2,y-h/2,z],[x+w/2,y+h/2,z],[x-w/2,y+h/2,z],q.lay,[1,1,1],{uv:q.uv})};
function signs(g,L,y,list){const n=list.length;list.forEach((t,i)=>{if(!t)return;const w=Math.min(4.6,L/n*.72),h=w*.25,x=L*(i+.5)/n;g.box(x-w/2-.06,y-h/2-.06,.02,x+w/2+.06,y+h/2+.06,.12,'plain',[.12,.13,.15],{skip:'b'});signQ(g,signId(...t),x,y,.13,w,h)})}
W.sign=(g,t,x,y,z,w)=>signQ(g,signId(...t),x,y,z,w,w*.25);
function block(g,x0,z0,x1,z1,h,o={}){const s=o.sides||{},w=(k,a,b)=>{const q={...o,...(s[k]||{})};if(s[k]===0){const[m,L]=dirM(a,b);g.push(m);g.quad([0,0,0],[L,0,0],[L,h,0],[0,h,0],q.lay||'stucco',C(q.col),{ao:[.55,.55,1,1]});g.pop()}else wall(g,a,b,0,h,q)};
  w('s',[x0,z1],[x1,z1]);w('n',[x1,z0],[x0,z0]);w('e',[x1,z1],[x1,z0]);w('w',[x0,z0],[x0,z1]);
  if(o.gable)g.gable(x0,z0,x1,z1,h,o.gable,.5,'roof',[1,1,1],'stucco',C(o.col),o.axis||(x1-x0>z1-z0?'x':'z'));
  else{const p=o.par??.7,t=.25;g.box(x0,h,z0,x1,h+.02,z1,'concrete',C(o.rc||'#8d8a84'),{skip:'d'});for(const q of[[x0,z0,x1,z0+t],[x0,z1-t,x1,z1],[x0,z0,x0+t,z1],[x1-t,z0,x1,z1]])g.box(q[0],h,q[1],q[2],h+p,q[3],'stucco',C(o.pc||o.col),{skip:'d'});
    if(o.roofbits!==0){const n=2+((x1-x0)*(z1-z0)/160|0);for(let i=0;i<n;i++){const a=lerp(x0+2,x1-3,rand()),b=lerp(z0+2,z1-3,rand());g.box(a,h,b,a+1.4+rand(),h+1+rand()*.6,b+1.2,'corru',[.75,.77,.78],{skip:'d'})}}}
  W.solid(x0,0,z0,x1,h+(o.gable?o.gable*.5:(o.par??.7)),z1)}
// vano de arco relleno
function arch(g,x,y,w,h,z,lay,col,o={}){const r=w/2,n=12,ys=y+h-r;const c=C(col);g.quad([x-r,y,z],[x+r,y,z],[x+r,ys,z],[x-r,ys,z],lay,c,{ao:o.ao||[.7,.7,.8,.8]});const L=BX.LAY[lay],o0=g.v([x,ys,z],[0,0,1],L,c,.8,0,0);let p=null;for(let i=0;i<=n;i++){const t=i/n*Math.PI,q=g.v([x+Math.cos(t)*r,ys+Math.sin(t)*r,z],[0,0,1],L,c,.7,Math.cos(t)*r*.5,-Math.sin(t)*r*.5);if(p!==null)g.i.push(o0,p,q);p=q}
  if(o.trim){const T=C(o.trim),t=o.tw||.16;g.at(x,ys,z,0,()=>g.torus(r+t*.4,t*.6,14,6,'stucco',T,{a0:0,a1:Math.PI}));g.box(x-r-t,y,z-.05,x-r,ys,z+t*.6,'stucco',T,{skip:'bd'});g.box(x+r,y,z-.05,x+r+t,ys,z+t*.6,'stucco',T,{skip:'bd'})}}
/* ---------- mobiliario ---------- */
const IRON=hex('#20372f'),BLK=hex('#22262b');
function lamp(g,x,z,o={}){g.at(x,0,z,0,()=>{g.lathe([[0,0],[.24,0,.5],[.24,.14],[.17,.2],[.14,.5],[.17,.58],[.09,.75],[.062,1.1],[.052,3.1],[.09,3.16],[.05,3.24],[0,3.26]],8,'plain',IRON);
    if(o.multi){for(let i=0;i<4;i++)g.at(0,0,0,i*Math.PI/2,()=>{g.bar([0,2.95,0],[.42,3.12,0],.022,'plain',IRON);g.at(.42,3.3,0,0,()=>g.sphere(.16,'glow',[1,.93,.78],{m:6,n:8}))})}
    g.lathe([[.10,3.24],[.17,3.62],[.17,3.64]],4,'glow',[1,.94,.8],{smooth:false,ph:.785});g.lathe([[.21,3.62],[.21,3.66],[.06,3.84],[.02,3.98],[0,4]],4,'plain',IRON,{smooth:false,ph:.785});for(let i=0;i<4;i++)g.at(0,0,0,i*Math.PI/2+.785,()=>g.bar([0,3.24,.1],[0,3.64,.175],.012,'plain',IRON,4))});W.cyl(x,z,.2,0,4,{thin:1});BX.R.lights.push({p:[x,3.5,z],r:13,c:[2.6,1.75,.9]})}
function bench(g,x,z,ry){g.at(x,0,z,ry,()=>{for(const s of[-.8,.8]){g.box(s-.03,0,-.24,s+.03,.42,.22,'plain',IRON);g.bar([s,.4,-.2],[s,.86,-.32],.028,'plain',IRON);g.bar([s,.62,-.24],[s,.62,.2],.022,'plain',IRON);g.bar([s,.62,.2],[s,.4,.2],.022,'plain',IRON)}for(let i=0;i<4;i++)g.box(-.95,.42,-.2+i*.115,.95,.455,-.11+i*.115,'wood',[.95,.82,.7]);for(let i=0;i<3;i++)g.at(0,.55+i*.12,-.235-i*.03,0,()=>g.box(-.95,-.045,-.018,.95,.045,.018,'wood',[.95,.82,.7]),-.24)});const c=Math.abs(Math.cos(ry))>.5;W.solid(x-(c?.95:.3),0,z-(c?.3:.95),x+(c?.95:.3),.45,z+(c?.3:.95),{thin:1})}
function tree(tr,lf,x,z,s=1,k=0){const h=(2.3+rand()*.7)*s,a0=rand()*6.28,lean=(rand()-.5)*.25;tr.at(x,0,z,a0,()=>{tr.lathe([[.2*s,0,.5],[.13*s,.35*s],[.105*s,h*.6],[.085*s,h]],7,'bark',[1,1,1]);for(let i=0;i<4;i++){const a=i*1.57+rand();tr.bar([0,h*.85,0],[Math.sin(a)*1.1*s,h+1.0*s+rand()*.5,Math.cos(a)*1.1*s],.06*s,'bark',[.9,.9,.9],5,.025*s)}});
  const cy=h+1.15*s,rx=1.75*s,ryy=1.3*s,tone=k===1?[.62,.42,.36]:[.92+rand()*.2,.98+rand()*.12,.82+rand()*.12];const n=34;for(let i=0;i<n;i++){const u=rand()*2-1,t=rand()*6.28,q=Math.sqrt(1-u*u),r=i<9?.12+.3*rand():.55+.45*Math.cbrt(rand()),d=[q*Math.cos(t),u,q*Math.sin(t)],p=[x+lean+d[0]*rx*r,cy+d[1]*ryy*r,z+d[2]*rx*r],w=(i<9?1.9:1.15+rand()*.6)*s;leaf(lf,p,d,w,tone,clamp(.55+.5*(d[1]*.5+.5)*r,.35,1))}W.cyl(x,z,.22*s,0,h+1,{thin:1})}
function leaf(lf,p,d,w,tone,ao){const n=V.norm([d[0]+(rand()-.5)*1.6,d[1]+.1+(rand()-.5)*1.1,d[2]+(rand()-.5)*1.6]),t=V.norm(V.cross(Math.abs(n[1])>.9?[1,0,0]:[0,1,0],n)),b=V.cross(n,t),a=rand()*6.28,c=Math.cos(a)*w/2,s=Math.sin(a)*w/2,X=[0,1,2].map(i=>t[i]*c+b[i]*s),Y=[0,1,2].map(i=>b[i]*c-t[i]*s),nn=V.norm([d[0]*.8,d[1]*.8+.45,d[2]*.8]);const q=(i,j)=>[0,1,2].map(k=>p[k]+X[k]*i+Y[k]*j);lf.quad(q(-1,-1),q(1,-1),q(1,1),q(-1,1),'leaf',tone,{n:nn,uv:[[0,1],[1,1],[1,0],[0,0]],ao:[ao,ao,ao,ao]})}
function conifer(tr,lf,x,z,H){tr.at(x,0,z,0,()=>tr.lathe([[.62,0,.5],[.42,.8],[.3,H*.4],[.05,H]],9,'bark',[1.05,.75,.6]));for(let y=2.4;y<H;y+=.62){const r=(1-y/H)*3.1+.35,n=Math.round(5+r*3.2);for(let i=0;i<n;i++){const a=i/n*6.28+y*2.1+rand()*.4,q=r*(.55+.4*rand());leaf(lf,[x+Math.cos(a)*q,y+(rand()-.5)*.4-q*.12,z+Math.sin(a)*q],[Math.cos(a),.1,Math.sin(a)],1.25+r*.3,[.56,.66,.5],.55+.4*(q/3.2))}}W.cyl(x,z,.6,0,H,{thin:1})}
function palm(tr,lf,x,z,h){tr.at(x,0,z,rand()*6,()=>{tr.lathe([[.42,0,.5],[.34,.5],[.3,h*.5],[.34,h*.75],[.24,h],[0,h+.3]],10,'bark',[1.05,1,.95])});for(let i=0;i<20;i++){const a=i*2.4,up=.9-i/20*1.5,L=2.5;let p=[x,h+.15,z];const seg=5;for(let j=0;j<seg;j++){const e=up-j*.34,d=[Math.cos(a)*Math.cos(e),Math.sin(e),Math.sin(a)*Math.cos(e)],q=V.add(p,V.mul(d,L/seg)),sd=[-Math.sin(a),0,Math.cos(a)],w=.42*(1-Math.abs(j-1.5)/5);for(const s of[-1,1])lf.quad(p,q,V.add(q,[sd[0]*w*s,-w*.55,sd[2]*w*s]),V.add(p,[sd[0]*w*s,-w*.55,sd[2]*w*s]),'leaf',[.72,.86,.6],{n:[0,1,0],uv:[[.3,.45],[.3,.6],[.62,.6],[.62,.45]],ao:[.6,.7,1,1]});p=q}}W.cyl(x,z,.38,0,h,{thin:1})}
function hedge(lf,g,x0,z0,x1,z1,h=.8){g.box(x0+.06,0,z0+.06,x1-.06,h-.06,z1-.06,'grass',[.5,.62,.42],{ab:.5});const A=(x1-x0)*h*2+(z1-z0)*h*2+(x1-x0)*(z1-z0);for(let i=0;i<A*2.2;i++){const t=rand();let p,d;if(t<.4){p=[lerp(x0,x1,rand()),h,lerp(z0,z1,rand())];d=[0,1,0]}else{const s=rand()<.5?-1:1;if(rand()<(x1-x0)/((x1-x0)+(z1-z0))){p=[lerp(x0,x1,rand()),rand()*h,s>0?z1:z0];d=[0,.2,s]}else{p=[s>0?x1:x0,rand()*h,lerp(z0,z1,rand())];d=[s,.2,0]}}leaf(lf,p,d,.42,[.75,.88,.62],.55+.45*p[1]/h)}W.solid(x0,0,z0,x1,h,z1,{thin:1})}
function fountain(g,x,z){g.at(x,0,z,0,()=>{g.lathe([[2.1,0,.6],[2.1,.5],[1.86,.55],[1.8,.5],[1.78,.22,.6],[0,.22,.6]],20,'stone',hex('#d8cdbb'));g.lathe([[.5,.2],[.34,.5],[.2,.8],[.3,1.15],[.24,1.25],[.9,1.42],[.95,1.5],[.8,1.46],[.16,1.4],[.12,1.95],[.42,2.05],[.44,2.1],[.1,2.08],[.06,2.4],[0,2.5]],14,'plain',hex('#2f4a41'))});W.cyl(x,z,2.1,0,.55);W.cyl(x,z,.5,0,2.4,{thin:1});W.water.push([x,.42,z,1.78])}
W.water=[];
function flagpole(g,x,z,h,id){g.at(x,0,z,0,()=>{g.lathe([[.62,0,.6],[.5,.18],[.2,.42],[.05,.5],[.04,h],[0,h+.02]],10,'stone',hex('#e9e4da'));g.at(0,h+.08,0,0,()=>g.sphere(.08,'plain',hex('#d9b45a'),{m:6,n:8}))});W.cyl(x,z,.4,0,h,{thin:1});W.flags.push({x,y:h-.1,z,id})}
W.flags=[];
/* ---------- suelo pintado ---------- */
const GR=[-150,-185,300,320];
function ground(){const S=2048,mk=()=>{const c=document.createElement('canvas');c.width=c.height=S;const g=c.getContext('2d');g.setTransform(S/GR[2],0,0,S/GR[3],-GR[0]*S/GR[2],-GR[1]*S/GR[3]);return[c,g]};const[mc,m]=mk(),[tc,t]=mk();const F=(g,c,...r)=>{g.fillStyle=c;for(let i=0;i<r.length;i+=4)g.fillRect(r[i],r[i+1],r[i+2]-r[i],r[i+3]-r[i+1])},poly=(g,c,p)=>{g.fillStyle=c;g.beginPath();p.forEach((q,i)=>i?g.lineTo(...q):g.moveTo(...q));g.closePath();g.fill()};
  F(m,'#000',-160,-190,160,140);F(t,'#b9b2a9',-160,-190,160,140);
  // veredas y calzadas
  const AS='#0f0',road='#8b8d92';const R=(...r)=>{F(m,AS,...r);F(t,road,...r)};
  R(-150,-135,150,-124,-137,-140,-129,135,121,-140,130,135,-150,117,150,128,-24,-115,-9,-67,1,-160,9,-62,-9,-72,9,-62,-24,-124,9,-115);
  t.fillStyle='#d9d4c6';for(let x=-146;x<150;x+=6)t.fillRect(x,-129.7,3,.18);for(let z=-120;z<130;z+=6){t.fillRect(125.3,z,.18,3);t.fillRect(-133.2,z,.18,3)}
  for(const x of[-6,-4.8,-3.6,-2.4])0;for(let i=0;i<7;i++){t.fillRect(1.2+i*1.15,-123.4,.6,3)}
  // plaza: baldosa rosada con franjas grises y claras
  F(t,'#b88d7e',-50,-48,45,48);F(t,'#b09385',-128,-6,-50,4,45,-5,121,6);F(t,'#c3b7a6',-7,48,0,117,-6,-62,1,-48);
  t.lineWidth=.9;for(let r=12;r<46;r+=4.2){t.strokeStyle='#a87f74';t.beginPath();t.arc(0,0,r,0,7);t.stroke();t.lineWidth=.35;t.strokeStyle='#ddd0c2';t.beginPath();t.arc(0,0,r+1.1,0,7);t.stroke();t.lineWidth=.9}
  for(const[a,b,c,d]of[[-1.6,-62,1.6,117],[-128,-1.6,121,1.6]]){F(t,'#5c6066',a,b,c,d);const v=c-a<4;F(t,'#cfc3b0',v?-.5:a,v?b:-.5,v?.5:c,v?d:.5)}
  t.lineWidth=2.2;t.strokeStyle='#8f8783';t.beginPath();const o=[[-20,-41],[20,-41],[37,-22],[37,22],[20,41],[-20,41],[-39,22],[-39,-22]];o.forEach((p,i)=>i?t.lineTo(...p):t.moveTo(...p));t.closePath();t.stroke();t.lineWidth=.3;t.strokeStyle='#e0d6c8';t.stroke();
  for(let i=0;i<24;i++){t.save();t.rotate(i*Math.PI/12);t.fillStyle='#d9cbbb';t.fillRect(9.6,-.12,14,.24);t.restore()}
  t.fillStyle='#8d8a86';t.beginPath();t.arc(0,0,9.4,0,7);t.fill();for(let i=0;i<12;i++){t.save();t.rotate(i*Math.PI/6);t.fillStyle='#a9a39b';t.fillRect(3,-.3,6.2,.6);t.restore()}
  // jardineras
  for(const p of W.beds){poly(m,'#f00',p)}
  F(m,'#f00',9,-117,30,-58,-5.6,-113,-2.2,-68,33,-116,122,-68);F(m,'#f00',46,-117,68,-70,82,-117,103,-70);
  // plazuela de La Merced
  F(t,'#c9a893',8,-168,34,-136);F(m,'#000',8,-168,34,-136);F(m,'#f00',11,-158,19,-150,22,-166,32,-161);
  // zona industrial: tierra y hormigón
  F(m,'#00f',58,54,119,117);F(m,'#000',72,76,104,108);F(t,'#77746e',72,76,104,108);t.strokeStyle='#d0a020';t.lineWidth=.35;t.beginPath();t.arc(88,92,13,0,7);t.stroke();F(m,'#0f0',104,79,122,86);F(t,'#77787a',104,79,122,86);
  F(m,'#00f',-95,43,-80,60);F(t,'#9c968c',-79,45,-50,56);
  // desgaste
  t.globalAlpha=.05;for(let i=0;i<900;i++){t.fillStyle=rand()<.5?'#000':'#fff';t.beginPath();t.ellipse(lerp(-150,150,rand()),lerp(-185,135,rand()),1+rand()*3,.4+rand(),rand()*3,0,7);t.fill()}t.globalAlpha=1;
  // sombra suave al pie de los edificios (alfa invertido en máscara)
  const id=m.getImageData(0,0,S,S),ao=document.createElement('canvas');ao.width=ao.height=S/2;const q=ao.getContext('2d',{willReadFrequently:true});q.fillStyle='#fff';q.fillRect(0,0,S/2,S/2);q.setTransform(S/2/GR[2],0,0,S/2/GR[3],-GR[0]*S/2/GR[2],-GR[1]*S/2/GR[3]);q.filter='blur(5px)';q.fillStyle='#555';for(const b of W.boxes)if(b.y1>1.2&&b.y0<.3&&!b.thin&&b.z0<300)q.fillRect(b.x0-.2,b.z0-.2,b.x1-b.x0+.4,b.z1-b.z0+.4);q.fillStyle='#777';for(const b of W.cyls)if(b.y0<.3&&b.z<300){q.beginPath();q.arc(b.x,b.z,b.r+.25,0,7);q.fill()}
  const A=q.getImageData(0,0,S/2,S/2).data;for(let y=0;y<S;y++)for(let x=0;x<S;x++)id.data[(y*S+x)*4+3]=Math.max(70,A[((y>>1)*(S/2)+(x>>1))*4]);
  const gl=BX.R.gl,tx=BX.R.tex2(tc),mt=gl.createTexture();gl.bindTexture(gl.TEXTURE_2D,mt);gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL,false);gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA,S,S,0,gl.RGBA,gl.UNSIGNED_BYTE,id.data);gl.generateMipmap(gl.TEXTURE_2D);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_MIN_FILTER,gl.LINEAR_MIPMAP_LINEAR);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_WRAP_S,gl.CLAMP_TO_EDGE);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_WRAP_T,gl.CLAMP_TO_EDGE);
  const g=new Geo();for(let x=0;x<10;x++)for(let z=0;z<10;z++){const a=GR[0]+x*30-0,b=GR[1]+z*32;g.quad([a,0,b+32],[a+30,0,b+32],[a+30,0,b],[a,0,b],'plain',[1,1,1])}for(const[a,b,c,d]of[[-900,-900,GR[0],900],[GR[0]+300,-900,900,900],[GR[0],-900,GR[0]+300,GR[1]],[GR[0],GR[1]+320,GR[0]+300,900]])g.quad([a,-.02,d],[c,-.02,d],[c,-.02,b],[a,-.02,b],'plain',[1,1,1]);
  BX.R.ground={m:BX.R.mesh(g.build()),mask:mt,tint:tx,r:new Float32Array(GR)}}
/* ---------- edificios emblemáticos ---------- */
function catedral(g){const P=C(PINK),K=C(CREAM);const x0=.6,x1=22.6,z0=49.5,z1=102;
  // nave y laterales
  block(g,x0+.4,z0+7,x1-.4,z1,11,{col:PINK,trim:CREAM,bay:5.2,ww:1.5,wh:4.4,floors:1,sill:.55,gable:4.2,axis:'z',lintel:1,plinth:'#b98a80',sides:{n:0}});
  const tower=x=>{const w=3.3,z=z0+3.4;const st=(y0,y1,h,o={})=>{g.box(x-h,y0,z-h,x+h,y1,z+h,'stucco',P,{ab:y0<1?.6:1,skip:'d'});for(const[a,b]of[[-1,-1],[1,-1],[-1,1],[1,1]])g.box(x+a*h-.32,y0,z+b*h-.32,x+a*h+.32,y1,z+b*h+.32,'stucco',K,{skip:'td',ab:y0<1?.6:1});g.box(x-h-.5,y1-.12,z-h-.5,x+h+.5,y1+.3,z+h+.5,'stucco',K);g.box(x-h-.34,y1-.42,z-h-.34,x+h+.34,y1-.12,z+h+.34,'stucco',K,{skip:'t'})};
    st(0,6.6,w);st(6.9,12.6,w-.05);st(12.9,18.4,w-.55);
    // plinto y vanos en cada cara
    for(let k=0;k<4;k++)g.at(x,0,z,k*Math.PI/2,()=>{g.box(-w-.1,0,w-.1,w+.1,1.1,w+.14,'stone',C('#cbbfae'),{skip:'b',ab:.55});if(k===2){arch(g,0,.2,1.9,4.4,w+.03,'wood',[.9,.8,.72],{trim:CREAM,tw:.26});arch(g,0,8,1.6,3.3,w+.0,'window',[.9,.9,.85],{trim:CREAM,tw:.22})}else arch(g,0,8,1.6,3.3,w+.0,'window',[.9,.9,.85],{trim:CREAM,tw:.22});
      arch(g,0,13.7,1.7,3.7,w-.52,'plain',[.06,.06,.08],{trim:CREAM,tw:.24});for(const s of[-1,1])g.lathe([[.2,0],[.2,.0]],4,'plain',K);
      for(let q=0;q<4;q++)g.box(-.8,14+q*.62,w-.5,.8,14.12+q*.62,w-.44,'plain',K,{skip:'b'})});
    // cuerpo octogonal, cúpula rosada, linterna y cruz
    g.at(x,0,z,0,()=>{g.lathe([[2.5,18.7],[2.5,19.1],[2.2,19.2],[2.2,22.6],[2.62,22.7],[2.62,23.05],[2.3,23.15]],8,'stucco',K,{smooth:false,ph:Math.PI/8});for(let k=0;k<8;k++)g.at(0,0,0,k*Math.PI/4,()=>{arch(g,0,19.6,1.0,2.5,2.06,'plain',[.07,.07,.09],{trim:PINK,tw:.14})});
      g.lathe([[2.3,23.1],[2.24,23.9],[1.98,24.8],[1.5,25.7],[.9,26.4],[.55,26.7]],16,'roof',[1.15,.92,.98]);for(let k=0;k<8;k++){const a=k*Math.PI/4+Math.PI/8;let p=null;for(const[r,y]of[[2.32,23.1],[2.26,23.9],[2.0,24.8],[1.53,25.7],[.93,26.4]]){const q=[Math.sin(a)*r,y,Math.cos(a)*r];if(p)g.bar(p,q,.07,'stucco',K,5);p=q}}
      g.lathe([[.62,26.6],[.62,26.8],[.42,26.9],[.42,27.9],[.6,28],[.4,28.4],[.12,28.9],[.05,29.2]],10,'stucco',K);g.box(-.09,29.1,-.09,.09,31.3,.09,'plain',C('#f4f2ec'));g.box(-.7,30.3,-.08,.7,30.5,.08,'plain',C('#f4f2ec'))})};
  tower(x0+3.7);tower(x1-3.7);W.solid(x0,0,z0,x0+7.4,30,z0+7);W.solid(x1-7.4,0,z0,x1,30,z0+7);
  // cuerpo central con puerta, galería de arcos y frontón curvo
  g.at((x0+x1)/2,0,z0+1.2,Math.PI,()=>{const w=3.9;g.box(-w,0,-6,w,11.6,0,'stucco',P,{ab:.6,skip:'b'});arch(g,0,.2,2.7,5.4,.03,'wood',[.8,.68,.6],{trim:CREAM,tw:.34});for(const s of[-1,1])for(const q of[2.35,3.45])g.lathe([[.3,0],[.3,.5],[.22,.56],[.2,6.1],[.3,6.25],[.3,6.5]].map(p=>[p[0],p[1]]),10,'stucco',K);
      for(const q of[-3.3,-2.1,2.1,3.3])g.at(q,0,.28,0,()=>g.lathe([[.34,0,.6],[.34,.6],[.24,.7],[.21,6],[.32,6.2],[.32,6.5]],10,'stucco',K));g.box(-w-.1,6.5,-.2,w+.1,7.1,.62,'stucco',K);for(let i=0;i<5;i++)arch(g,-2.9+i*1.45,7.6,.9,1.9,.04,'window',[.9,.9,.85],{trim:CREAM,tw:.12});g.box(-w-.1,10,-.2,w+.1,10.4,.4,'stucco',K);
      const n=16;for(let i=0;i<n;i++){const a=i/n*Math.PI,b=(i+1)/n*Math.PI,R=3.7;g.quad([Math.cos(b)*R,10.4,.02],[Math.cos(a)*R,10.4,.02],[Math.cos(a)*R,10.4+Math.sin(a)*2.9,.02],[Math.cos(b)*R,10.4+Math.sin(b)*2.9,.02],'stucco',P)}g.push(M.trs(0,10.4,.05));g.top[5]*=.79;g.torus(3.7,.22,22,6,'stucco',K,{a0:0,a1:Math.PI});g.pop();for(let i=0;i<3;i++)arch(g,-1.2+i*1.2,10.9,.7,1.5,.05,'plain',[.08,.08,.1],{trim:CREAM,tw:.1})});
  W.solid(x0+7,0,z0+1.2,x1-7,13,z0+8);g.box(x0-.4,0,z0-2.2,x1+.4,.16,z0+1.4,'stone',C('#cfc4b4'),{ab:.6});g.box(x0+.2,.16,z0-1.5,x1-.2,.32,z0+1.4,'stone',C('#d6ccbd'));W.solid(x0-.4,0,z0-2.2,x1+.4,.16,z0+1.4);W.solid(x0+.2,0,z0-1.5,x1-.2,.32,z0+1.4);
  block(g,23.2,52,43,70,8,{col:'#dfaaa0',trim:CREAM,bay:3.6,floors:2,belt:1,lintel:1,plinth:'#a87a70'})}
function merced(g){const w=C('#f1eee6');const x0=38,x1=82,z0=-160,z1=-148;block(g,x0,z0,x1,z1,8.4,{col:'#f1eee6',trim:'#f1eee6',bay:7,ww:1.1,wh:1.7,sill:.75,gable:4.4,axis:'x',plinth:OCHRE,ph:1.1,corn:0,sides:{w:0}});
  for(let i=0;i<5;i++){const x=45+i*8;g.box(x-.6,0,z1,x+.6,5.6,z1+1.3,'stucco',w,{ab:.6,skip:'b'});W.solid(x-.6,0,z1,x+.6,5.6,z1+1.3)}
  // fachada al poniente
  g.at(x0-.02,0,(z0+z1)/2,-Math.PI/2,()=>{g.box(-6.3,0,-.6,6.3,1.1,.12,'stucco',C(OCHRE),{ab:.55,skip:'b'});arch(g,0,0,2.7,4.4,.16,'wood',[.78,.76,.74],{trim:OCHRE,tw:.36});g.box(-1.5,5.6,.02,1.5,7.6,.14,'stucco',C(OCHRE),{skip:'b'});g.box(-.8,5.8,.1,.8,7.4,.2,'window',[.92,.92,.88],{s:.62});g.box(-6.5,8.1,-.2,6.5,8.4,.3,'stucco',w)});
  // torre lateral con tambor octogonal y chapitel oscuro
  const tx=41.6,tz=z0-3;g.box(tx-3,0,tz-3,tx+3,11.4,tz+3,'stucco',w,{ab:.6});g.box(tx-3.1,0,tz-3.1,tx+3.1,1.1,tz+3.1,'stucco',C(OCHRE),{ab:.55});g.box(tx-3.3,11.3,tz-3.3,tx+3.3,11.7,tz+3.3,'stucco',w);W.solid(tx-3,0,tz-3,tx+3,20,tz+3);for(let k=0;k<4;k++)g.at(tx,0,tz,k*Math.PI/2,()=>arch(g,0,7.4,1.3,2.6,3.02,'plain',[.08,.08,.1],{trim:'#f1eee6'}));
  g.at(tx,0,tz,0,()=>{g.lathe([[2.5,11.7],[2.5,15.2],[2.9,15.35],[2.9,15.6]],8,'wood',[1.7,1.75,1.75],{smooth:false,ph:Math.PI/8});for(let k=0;k<8;k++)g.at(0,0,0,k*Math.PI/4,()=>arch(g,0,12.3,1,2.3,2.33,'plain',[.05,.05,.07]));g.lathe([[2.9,15.6],[2.75,16.6],[2.2,17.7],[1.2,18.6],[.55,19.1],[.35,19.9],[.12,21.2],[0,21.6]],16,'plain',C('#3d4750'));g.box(-.06,21.4,-.06,.06,23,.06,'plain',C('#23282c'));g.box(-.5,22.3,-.05,.5,22.42,.05,'plain',C('#23282c'))})}
function gore(g){ // edificio cívico moderno: base café, bandas blancas y parasoles; mirador en la azotea
  const x0=-50,x1=-30,z0=-74,z1=-51,w=C('#dcdad5'),b=C('#8b6a55');const o={col:'#8b6a55',trim:'#dcdad5',bay:3,ww:2.3,wh:1.5,floors:1,corn:0,plain:1};
  const F=[[ [x0,z1],[x1,z1] ],[ [x1,z0],[x0,z0] ],[ [x1,z1],[x1,z0] ],[ [x0,z0],[x0,z1] ]];for(const[p,q]of F){wall(g,p,q,0,3.6,o);wall(g,p,q,4.8,8,{...o,ww:2.6,wh:1.9});const[m,L]=dirM(p,q);g.push(m);g.box(-.9,3.5,-.5,L+.9,4.9,.9,'stucco',w,{ab:.8});g.box(-1.3,8,-.5,L+1.3,9.4,1.3,'stucco',w,{ab:.8});g.quad([0,9.4,.1],[L,9.4,.1],[L,11.9,.1],[0,11.9,.1],'window',[.55,.6,.62],{uv:[[0,1],[L/1.6,1],[L/1.6,0],[0,0]],ao:[.6,.6,.4,.4]});for(let x=-1;x<=L+1;x+=1.45)g.box(x-.11,9.4,.1,x+.11,11.9,1.25,'stucco',w,{skip:'td'});g.box(-1.3,11.8,-.5,L+1.3,14,1.3,'stucco',w,{ab:.85,skip:'t'});g.pop()}
  g.box(x0-1.3,13.0,z0-1.3,x1+1.3,13.1,z1+1.3,'concrete',C('#9b978f'),{skip:'d'});W.solid(x0,0,z0,x1,13.1,z1);W.solid(x0-1.3,8,z0-1.3,x1+1.3,13.1,z1+1.3);
  for(const[a,c,d,e]of[[x0-1.3,z0-1.3,x1+1.3,z0-1.1],[x0-1.3,z1+1.1,x1+1.3,z1+1.3],[x0-1.3,z0-1.3,x0-1.1,z1+1.3],[x1+1.1,z0-1.3,x1+1.3,z1-3.3]]){g.box(a,13.1,c,d,14,e,'stucco',w);W.solid(a,13.1,c,d,14,e)}
  // escalera de andamio por el oriente
  const S=C('#7d858c'),Y=C('#c9a22e');const X=[[-28.4,-26.6],[-26.5,-24.7]];let y=0;for(let i=0;i<4;i++){const l=i%2,[a,c]=X[l],zA=l?-72:-54,zB=l?-54:-72,y1=y+3.275;W.ramp(a,Math.min(zA,zB),c,Math.max(zA,zB),l?y:y1,l?y1:y,'z');const n=18;for(let k=0;k<n;k++){const za=lerp(zA,zB,k/n),zb=lerp(zA,zB,(k+1)/n),yy=lerp(y,y1,(k+1)/n);g.box(a,yy-.06,Math.min(za,zb),c,yy,Math.max(za,zb),'corru',S)}for(const xx of[a+.03,c-.03])g.bar([xx,y+1,zA],[xx,y1+1,zB],.03,'plain',Y,5);
    const lz=l?[-54,-51.6]:[-74.4,-72];g.box(-28.4,y1-.08,lz[0],-24.7,y1,lz[1],'corru',S);W.solid(-28.4,y1-.2,lz[0],-24.7,y1,lz[1],{thin:1});y=y1}
  for(const xx of[-28.5,-24.6])for(const zz of[-74.3,-66,-60,-51.7]){g.box(xx-.05,0,zz-.05,xx+.05,14,zz+.05,'rust',[.9,.9,.95]);W.cyl(xx,zz,.08,0,14,{thin:1})}g.box(-30.5,13.02,-54,-24.7,13.1,-51.6,'corru',S);W.solid(-30.5,12.9,-54,-24.7,13.1,-51.6,{thin:1});
  g.box(-41,13.1,-64,-39,13.5,-62,'tech',[1,1,1]);W.solid(-41,13.1,-64,-39,13.5,-62);
  for(let i=0;i<3;i++)bench(g,-45+i*5,-56,0)}
function monumento(g){const st=C('#e4dfd5');g.lathe([[9.6,0,.6],[9.6,.12],[9.3,.14]],40,'stone',C('#9b3f36'));
  g.lathe([[9.3,0],[9.3,.42],[9.42,.46],[9.42,.56],[8.75,.56],[8.75,.3,.6],[8.7,.1]],40,'stone',st);for(let i=0;i<36;i++){const a=i/36*6.283;if([0,9,18,27].some(q=>Math.abs(((i-q+54)%36)-18)<1))continue;W.cyl(Math.sin(a)*9.05,Math.cos(a)*9.05,.42,0,.5)}
  const T=[[2.4,0,.28],[2.05,.28,.56],[1.75,.56,.9],[1.42,.9,1.5],[1.24,1.5,1.62]];for(const[r,a,b]of T){g.box(-r*.82,a,-r,r*.82,b,r,'stone',st,{ab:.7});W.solid(-r*.82,a,-r,r*.82,b,r)}
  g.box(-.92,1.62,-1.12,.92,4.05,1.12,'stone',C('#eeeae2'),{ab:.75});W.solid(-.92,0,-1.12,.92,4.6,1.12);for(const k of[0,1,2,3])g.at(0,0,0,k*Math.PI/2,()=>{const d=k%2?.94:1.14,w=k%2?.7:.55;g.box(-w,2.2,d-.02,w,3.5,d+.05,'plain',C('#3d4a40'),{skip:'b'})});g.box(-1.1,4.05,-1.3,1.1,4.25,1.3,'stone',st);g.box(-1.0,4.25,-1.2,1.0,4.5,1.2,'stone',st);
  for(const s of[-1,1]){flagpole(g,s*5.2,1.2,8.4,s<0?1:0)}}
function orfeon(g,x,z){const n=8;g.at(x,0,z,Math.PI/8,()=>{g.lathe([[3.6,0,.55],[3.6,.75],[3.75,.8],[3.75,.92],[0,.92]],n,'stone',C('#cdbfa9'),{smooth:false});for(let i=0;i<n;i++){const a=i/n*6.283,p=[Math.sin(a)*3.4,Math.cos(a)*3.4],b=(i+1)/n*6.283,q=[Math.sin(b)*3.4,Math.cos(b)*3.4];g.at(p[0],0,p[1],0,()=>g.lathe([[.12,.9],[.07,1.1],[.06,3.5],[.14,3.7],[.14,3.8]],8,'plain',IRON));if(i!==3){for(const y of[1.25,1.85])g.bar([p[0],y,p[1]],[q[0],y,q[1]],.03,'plain',IRON,5);for(let k=1;k<8;k++){const u=k/8;g.bar([lerp(p[0],q[0],u),1.25,lerp(p[1],q[1],u)],[lerp(p[0],q[0],u),1.85,lerp(p[1],q[1],u)],.014,'plain',IRON,4)}}g.bar([p[0],3.75,p[1]],[q[0],3.75,q[1]],.09,'plain',IRON,5)}
    g.lathe([[4.3,3.7],[4.3,3.8],[2.6,4.7],[1.1,5.5],[.9,5.6],[.9,6.1],[1.1,6.2],[.3,6.9],[0,7.5]],n,'corru',C('#8d3b34'),{smooth:false});g.lathe([[0,3.78],[4.25,3.7]],n,'wood',[.8,.8,.8],{smooth:false})});W.cyl(x,z,3.7,0,.92);for(let i=0;i<8;i++){const a=i/8*6.283+Math.PI/8;W.cyl(x+Math.sin(a)*3.4,z+Math.cos(a)*3.4,.13,0,4,{thin:1})}g.box(x+2.6,0,z-1.2,x+4.4,.46,z+1.2,'stone',C('#cdbfa9'),{ab:.6});W.solid(x+2.6,0,z-1.2,x+4.4,.46,z+1.2)}
/* ---------- zona industrial ---------- */
function industrial(g,I){const wl=(x0,z0,x1,z1,h=4.2)=>{g.box(x0,0,z0,x1,h,z1,'concrete',[.82,.8,.77],{ab:.5});g.box(x0-.06,h,z0-.06,x1+.06,h+.12,z1+.06,'concrete',[.6,.6,.6]);W.solid(x0,0,z0,x1,h,z1)};
  wl(58,53.4,119.4,54);wl(58,116.4,119.4,117);wl(57.4,53.4,58,117);wl(118.8,53.4,119.4,78);wl(118.8,87,119.4,117);
  for(const z of[77.4,87]){g.box(118.4,0,z-.6,119.8,5.4,z+.6,'hazard',[1,1,1],{ab:.6});W.solid(118.4,0,z-.6,119.8,5.4,z+.6)}g.box(118.6,5,77,119.6,5.8,87.4,'rust',[1,1,1]);
  // nave
  const H=9;block(g,60,57,82,73,H,{col:'#a7a39b',trim:'#6d6a66',lay:'corru',bay:4.4,ww:2.8,wh:1.6,sill:.8,gable:3,axis:'x',corn:0,plain:1,frame:'#6a6d70'});g.at(71,0,73.02,0,()=>{g.box(-3,0,0,3,4.6,.14,'corru',C('#6b4a35'));g.box(-3.3,4.6,0,3.3,4.9,.3,'rust',[1,1,1]);W.sign&&signQ(g,signId('PLANTA NEXUM 7','#2b2f33','#e8b23a'),0,6.1,.1,6,1.5)});
  const cont=(x,z,ry,y,c)=>{g.at(x,y,z,ry,()=>{g.box(-3.05,.05,-1.22,3.05,2.6,1.22,'corru',C(c),{ab:y?1:.6});for(const s of[-3.05,3.05])for(const t of[-1.22,1.22])g.box(s-.07,0,t-.07,s+.07,2.66,t+.07,'rust',[.8,.8,.8]);g.box(3.05,.2,-1.0,3.09,2.45,1.0,'rust',C(c),{skip:'l'})});const v=Math.abs(Math.sin(ry))>.5;W.solid(x-(v?1.25:3.1),y,z-(v?3.1:1.25),x+(v?1.25:3.1),y+2.62,z+(v?3.1:1.25))};
  for(const q of[[64,82,0,0,'#2f6d8c'],[64,85,0,0,'#9a4030'],[64,83.4,0,2.62,'#c08a2c'],[62,95,1.57,0,'#3f6b4c'],[107,96,1.57,0,'#2f6d8c'],[110,96,1.57,0,'#8c8f92'],[108.5,96,1.57,2.62,'#9a4030'],[112,110,0,0,'#3f6b4c'],[96,113,0,0,'#c08a2c'],[89.5,113,0,0,'#9a4030'],[84,58,0,0,'#8c8f92'],[76,113.5,0,0,'#2f6d8c']])cont(...q);
  // silos, chimenea y tuberías
  for(const[x,z]of[[108,61],[114,61],[111,67]]){g.at(x,0,z,0,()=>{g.cyl(2.6,2.6,.0,10,20,'corru',[.85,.86,.86],{ab:.6});g.lathe([[2.7,10],[1,11.6],[.4,11.7],[0,11.7]],20,'rust',[1,1,1]);for(const y of[2.5,5,7.5])g.lathe([[2.6,y],[2.72,y],[2.72,y+.16],[2.6,y+.16]],20,'rust',[.8,.8,.8]);g.bar([2.75,0,0],[2.75,10.4,0],.04,'rust',[1,1,1],5)});W.cyl(x,z,2.7,0,11)}
  g.at(94,0,60,0,()=>{g.lathe([[1.5,0,.5],[1.4,1],[1.0,17],[1.15,17.2],[1.15,17.8],[.85,17.8]],16,'stone',C('#a65f48'));for(const y of[13,15])g.lathe([[1.14,y],[1.14,y+1]],16,'plain',[.85,.2,.17])});W.cyl(94,60,1.5,0,18);
  const pipe=(...p)=>{for(let i=0;i<p.length-1;i++)g.bar(p[i],p[i+1],.32,'rust',[1,1,1],10);for(const q of p)g.at(q[0],q[1],q[2],0,()=>g.sphere(.4,'rust',[.9,.9,.9],{m:6,n:10}))};pipe([82,4.4,62],[94,4.4,62],[94,4.4,66],[105.4,4.4,66]);pipe([82,3.4,64],[100,3.4,64],[100,.3,64]);for(const x of[86,90,97,101])g.box(x-.1,0,61.9,x+.1,4.2,62.1,'rust',[1,1,1]);
  // grúa puente
  for(const x of[73,103]){for(const z of[88,96]){g.box(x-.25,0,z-.25,x+.25,11,z+.25,'rust',C('#d9a63a'),{ab:.6});W.solid(x-.25,0,z-.25,x+.25,11,z+.25)}g.box(x-.3,10.6,87.5,x+.3,11.2,96.5,'rust',C('#d9a63a'))}g.box(72,11.2,91.4,104,12.2,92.6,'rust',C('#d9a63a'));g.box(86,10.4,91.2,88.4,11.4,92.8,'corru',[.5,.5,.52]);g.bar([87.2,10.4,92],[87.2,7.2,92],.04,'plain',BLK,4);
  for(let i=0;i<26;i++){const a=lerp(60,117,rand()),b=lerp(56,115,rand());if(Math.hypot(a-88,b-92)<15.5||(a>102&&b>76&&b<89)||a<84&&b<76||W.boxes.some(q=>a>q.x0-1&&a<q.x1+1&&b>q.z0-1&&b<q.z1+1))continue;if(i%3){g.at(a,0,b,rand()*6,()=>g.lathe([[0,0],[.3,0,.5],[.32,.3],[.3,.32],[.32,.62],[.3,.64],[.3,.92],[0,.92]],12,'rust',C(['#3a6f8e','#a4552e','#7a7d80'][i%3])));W.cyl(a,b,.32,0,.92)}else{const s=.5+rand()*.4;g.at(a,0,b,rand()*.5,()=>g.box(-s,0,-s,s,s*1.7,s,'wood',[1,.95,.85],{ab:.6}));W.solid(a-s,0,b-s,a+s,s*1.7,b+s)}}
  W.gate=W.solid(118.8,0,78,119.4,6,86.4,{gate:1})}
/* ---------- túneles ---------- */
const TM=['####################','#EE..#......V#######','####.#.####.########','####.#.####......#SS','#MM..#.####.####.GSS','#MM......#..####.#SS','#MM.####.#.#####.###','####V......#####.XX#','####################'],TS=4.2,TX=0,TZ=400;
W.tun=(c,r)=>[TX+c*TS+TS/2,TZ+r*TS+TS/2];
function tunnels(g){const at=(r,c)=>(TM[r]||'')[c]||'#',H=3.9,br=[.62,.55,.5];
  for(let r=0;r<9;r++)for(let c=0;c<20;c++){const x=TX+c*TS,z=TZ+r*TS;if(at(r,c)==='#'){if([[0,1],[0,-1],[1,0],[-1,0],[1,1],[-1,-1],[1,-1],[-1,1]].some(([a,b])=>at(r+a,c+b)!=='#'))W.solid(x,0,z,x+TS,H,z+TS);continue}
    g.quad([x,0,z+TS],[x+TS,0,z+TS],[x+TS,0,z],[x,0,z],'cobble',[.8,.82,.85],{ao:[.8,.8,.8,.8]});g.quad([x,H,z],[x+TS,H,z],[x+TS,H,z+TS],[x,H,z+TS],'stone',br,{ao:[.5,.5,.5,.5]});
    const w=(a,b)=>{const[m,L]=dirM(a,b);g.push(m);g.quad([0,0,0],[L,0,0],[L,H,0],[0,H,0],'stone',br.map(v=>v*1.35),{ao:[.5,.5,.6,.6]});g.box(0,0,0,L,.5,.12,'concrete',[.6,.62,.65],{skip:'bd',ab:.5});g.box(0,H-.5,0,L,H,.16,'concrete',[.55,.56,.58],{skip:'bt'});if((r*3+c)%2)g.bar([0,2.7,.2],[L,2.7,.2],.09,'rust',[1,1,1],7);g.pop()};
    if(at(r-1,c)==='#')w([x,z],[x+TS,z]);if(at(r+1,c)==='#')w([x+TS,z+TS],[x,z+TS]);if(at(r,c-1)==='#')w([x,z+TS],[x,z]);if(at(r,c+1)==='#')w([x+TS,z],[x+TS,z+TS]);
    if((r*5+c*3)%4===0||'EXSM'.includes(at(r,c))&&(c+r)%2){const col='SX'.includes(at(r,c))?[.25,1.5,2.2]:at(r,c)==='M'?[2.4,1.5,.7]:[.3,1.1,1.6];g.box(x+TS/2-.5,H-.14,z+TS/2-.12,x+TS/2+.5,H-.04,z+TS/2+.12,'glow',[.6,.95,1],{s:.01});BX.R.lights.push({p:[x+TS/2,H-.5,z+TS/2],r:10,c:col,day:1})}}
  for(let i=0;i<14;i++){const cs=[];for(let r=0;r<9;r++)for(let c=0;c<20;c++)if(at(r,c)==='.')cs.push([c,r]);const[c,r]=cs[rand()*cs.length|0],[x,z]=W.tun(c,r),dx=(rand()<.5?-1:1)*1.55,dz=(rand()<.5?-1:1)*1.55;g.at(x+dx,0,z+dz,rand()*6,()=>g.lathe([[0,0],[.3,0,.5],[.32,.3],[.3,.32],[.32,.62],[.3,.9],[0,.9]],10,'rust',[1,1,1]));W.cyl(x+dx,z+dz,.32,0,.9)}
  const[sx,sz]=W.tun(17,4);W.secret=W.solid(sx-.4,0,sz-TS/2,sx+.4,H,sz+TS/2,{gate:1});W.secretP=[sx,sz];
  const[lx,lz]=W.tun(1,1),[ex,ez]=W.tun(17,7);for(const[a,b]of[[lx,lz],[ex,ez]])g.at(a,0,b-1.7,0,()=>{for(const s of[-.3,.3])g.bar([s,0,0],[s,H,0],.035,'rust',[1,1,1],6);for(let y=.3;y<H;y+=.35)g.bar([-.3,y,0],[.3,y,0],.022,'rust',[1,1,1],5)})}
/* ---------- armado ---------- */
W.beds=[];
W.build=()=>{BX.srand(20261226);const R=BX.R;R.lights.length=0;const list=[];const G=(o={})=>{const g=new Geo();list.push([g,o]);return g};
  // jardineras de la plaza (cuatro cuadrantes)
  for(const[a,b]of[[1,1],[-1,1],[1,-1],[-1,-1]]){const p=[];for(let i=0;i<=8;i++){const t=(20+i/8*50)*Math.PI/180;p.push([a*Math.cos(t)*15,b*Math.sin(t)*15])}p.push([a*9.5,b*31],[a*21,b*31],[a*29,b*21],[a*29,b*9.5]);W.beds.push(p)}
  const mon=G();monumento(mon);
  const sm=BX.decode(MODELS.m.estatua);{const g=new Geo();const f=new Float32Array(sm.v),b=new Uint8Array(sm.v),s=new Int8Array(sm.v),n=sm.n,K=1.25;for(let k=0;k<n;k++){f[k*9]*=-K;f[k*9+2]*=-K;s[k*36+12]*=-1;s[k*36+14]*=-1;f[k*9+1]=f[k*9+1]*K+4.5;b[k*36+15]=BX.LAY.plain;f[k*9+5]=f[k*9]*.5;f[k*9+6]=f[k*9+1]*.5}R.stat.push({...R.mesh(sm),lo:[-2,4,-2],hi:[2,9,2]})}
  // muretes de jardineras, setos y flores
  const pl=G(),lf=G({two:1,far:110}),tr=G({far:140});
  for(const p of W.beds){for(let i=0;i<p.length;i++){const a=p[i],b=p[(i+1)%p.length],flip=0,[m,L]=dirM(a,b);pl.push(m);pl.box(-.1,0,-.17,L+.1,.13,.17,'stone',C('#9b3f36'),{ab:.6});pl.box(-.1,.13,-.15,L+.1,.36,.15,'stone',C('#e6ded0'));pl.box(-.14,.36,-.2,L+.14,.44,.2,'stone',C('#efe9de'));pl.pop();for(let q=0;q<=L;q+=.45)W.cyl(lerp(a[0],b[0],q/L),lerp(a[1],b[1],q/L),.2,0,.44)}}
  for(const[a,b]of[[1,1],[-1,1],[1,-1],[-1,-1]]){const fl=[[12,26],[17,28],[26,13],[21,21]];for(const[x,z]of fl){pl.at(a*x,0,b*z,0,()=>pl.lathe([[1.7,.0,.6],[1.5,.16],[0,.28]],12,'flower',[1,1,1]))}}
  // árboles según el plano
  const T=[-27,-28,-22,-30,-17,-29,-12,-29,-19,-23,-34,-19,-35,-13,-36,-6,-22,-17,-25,-12,-16,-14,13,-29,18,-29,24,-26,28,-21,32,-15,33,-8,16,-22,21,-18,26,-12,12,-17,18,-9,33,9,31,18,30,25,24,30,18,33,13,29,24,13,21,19,16,23,11,24,13,15,17,9,-34,8,-34,13,-33,19,-32,26,-24,31,-15,34,-10,30,-26,13,-14,16,-13,24,-18,9,-44,-24,-45,-15,-45,-8,40,-24,41,-17,41,-9,41,12,40,23,39,31,-43,8,-43,14,-42,22,-28,43,-18,44,-10,44,8,45,26,45,34,44,12,-45,24,-45,-12,-45,-24,-45,16,-62,22,-70,14,-78,21,-86,15,-96,24,-104,13,-110,51,-84,60,-90,56,-104,62,-110,86,-76,95,-88,90,-100,98,-112,-60,-8,-72,-9,-84,-8,-98,-9,-112,-9,60,5,74,6.4,-10,66,-9,78,-9,92,-9,106,27,-141,31,-146,13,-140,-88,50,-86,56,20,-152];
  for(let i=0;i<T.length;i+=2)if(!(Math.abs(T[i]+22)<5&&Math.abs(T[i+1]-22)<5))tree(tr,lf,T[i],T[i+1],.9+rand()*.45,rand()<.09?1:0);
  conifer(tr,lf,-13,-20.5,17);conifer(tr,lf,27,-108,13);for(let i=0;i<6;i++)palm(tr,lf,-3.9,-110+i*7.4,8+rand()*2);palm(tr,lf,33,-33,9);palm(tr,lf,-33,33,10);palm(tr,lf,29,-150,8);
  for(const q of[[-49,-38,-48.2,-20],[46,8.5,46.8,30],[-48.2,14,-47.4,40],[9,-117,9.8,-104],[9,-96,9.8,-74]])hedge(lf,pl,...q);
  // faroles, escaños, fuentes
  for(const[x,z]of[[-10.5,-4],[10.5,-4],[-10.5,4],[10.5,4],[-4,-24],[4,-24],[-4.5,38],[4.5,-36],[-24,-4],[24,-4],[-24,4],[24,4],[-39,-36],[39,-36],[39,36],[-39,36],[-60,-4.6],[-76,-4.6],[-94,-4.6],[-112,-4.6],[58,-1],[74,-1],[92,-1],[110,-1],[-5,60],[-5,78],[-5,96],[-5,112],[-7,-56],[11,-122],[18,-138],[30,-139],[36,-140.6]])lamp(pl,x,z,{multi:Math.abs(x)===39});
  for(const[x,z,r]of[[-6,-12.5,0],[6,-12.5,0],[-6,12.5,Math.PI],[6.6,12.5,Math.PI],[-12.5,-6,1.57],[-12.5,6,1.57],[12.5,-6,-1.57],[12.5,6,-1.57],[-7,-34,0],[7,-34,0],[-34.5,-2.6+5,1.57],[33.5,3.4,-1.57],[-8,40,Math.PI],[14,40,Math.PI],[36,-26,-1.57],[36,26,-1.57],[-37,-28,1.57],[-37,28,1.57],[-66,-5,0],[-88,-5,0]])bench(pl,x,z,r);
  for(const[x,z]of[[-36,-39],[36,-41],[35.5,40],[-36,41.5],[17,-66]])fountain(pl,x,z);
  orfeon(pl,-21,21.5);
  const cat=G();catedral(cat);const mer=G();merced(mer);const go=G();gore(go);
  // edificios secundarios: fachadas y comercios ficticios
  const B=(...a)=>{const g=G();block(g,...a);return g};
  B(-78,11,-52,43,12.6,{col:'#cdb09a',trim:'#d9d4ca',floors:4,bay:3,ww:2.5,wh:1.5,plain:1,belt:1,pc:'#c9d2d6',sides:{e:{sign:[['MUNICIPALIDAD','#cdb09a','#3a2e28']],floors:4}}});
  B(-98,5,-79,41,9,{col:'#dd938b',trim:'#efe3d4',floors:2,bay:3.4,ww:1.4,wh:2.4,lintel:1,belt:1});
  B(-47,49.5,-9,59,9.6,{col:'#e0918a',trim:'#efe3d4',floors:3,bay:2.9,ww:1.9,wh:1.6,belt:1,sides:{n:{sign:[['LICEO DEL ALBA','#e0918a','#4b2a28']]}}});B(-76,56,-47.2,64,9,{col:'#e0918a',floors:3,bay:3,ww:1.8,wh:1.5});B(-23,59.2,-12,91,9,{col:'#e0918a',floors:3,bay:3,ww:1.8,wh:1.5});B(-53,94,-12,115.5,8,{col:'#d9a59c',floors:2,bay:3.2,ww:1.8,wh:1.6});B(-76,64.2,-62,92,9,{col:'#e0918a',floors:3,bay:3});
  // Independencia y Riesco: calle tecnológica
  const N=['#0b1a2b','#5fe0ff'];
  B(-65,-34,-51,-6,8.6,{col:'#d9cdb9',floors:2,shop:1,awn:['#1f5f9a','#e8e4da'],bay:3.5,belt:1,sides:{s:{sign:[['CAFÉ EL CRUCERO','#3b2417','#f3dcae'],['NEXO CELULAR',...N]]},e:{sign:[['HELADOS DON LUCHO','#f4d7de','#8a2a4a']]}}});
  B(-79,-34,-65.2,-7,12,{col:'#b9c2c4',floors:4,shop:1,bay:3.4,ww:2.2,plain:1,sides:{s:{sign:[['FARMACIA TRIANA','#e9f2ea','#1f7a45']]}}});B(-88,-35,-79.2,-8,7.4,{col:'#c9875a',floors:2,shop:1,bay:3,sides:{s:{sign:[['LIBRERÍA ALAMEDA','#23402f','#efe4c4']]}}});
  B(-102,-35,-88.2,-12,9.4,{col:'#e3d7bd',floors:3,shop:1,awn:['#8b2f2f'],bay:3.4,sides:{s:{sign:[['ELECTRO CACHAPOAL',...N]]}}});B(-127,-27,-102.2,-13,7.8,{col:'#cfa27b',floors:2,shop:1,bay:3.6,gable:2.6,axis:'x',sides:{s:{sign:[['ZAPATERÍA EL PASEO','#2a2230','#f0c95a'],['PAN AMASADO','#f3ead3','#7b4a1e']]}}});
  B(-126,-49,-106,-28,8.6,{col:'#b8b2a6',floors:3,bay:3.2});B(-126,-73,-106,-50,9.4,{col:'#c3b9a2',floors:3,bay:3.2,shop:1});B(-88,-68,-66,-37,15,{col:'#b3b9b7',floors:5,bay:3.1,ww:2.2,plain:1});B(-122,-92,-106,-75,10,{col:'#a9a094',floors:3});B(-100,-92,-85,-82,8,{col:'#c9b28f',floors:2});B(-78,-80,-64,-70,9,{col:'#c8c2b4',floors:3});B(-126,-122,-52,-100,11,{col:'#c1b7a4',floors:3,shop:1,bay:3.6,awn:['#2e6b57','#e6dfcf']});
  // delegación: casona blanca colonial
  {const g=G();block(g,-65,-49,-51.5,-37,6.2,{col:'#ece8de',trim:'#f4f1e8',bay:3.2,ww:1.1,wh:2.3,sill:.6,floors:1,gable:2.2,axis:'z',plinth:'#a9a49a',frame:'#6a4630',lintel:1,sides:{e:{blind:(i,f,n)=>i===2}}});g.at(-51.4,0,-43,Math.PI/2,()=>{arch(g,1.2,.1,1.9,3.4,.03,'wood',[.55,.42,.36],{trim:'#f4f1e8',tw:.24})})}
  B(-127,5,-100,60,11,{col:'#c4bcae',floors:4,bay:3.4,ww:2.4,plain:1,shop:1,sides:{n:{sign:[['BANCO DEL VALLE','#12385c','#ffffff'],['TELAS Y LANAS','#5b2340','#f6d7a0']]}}});B(-126,62,-88,84,8,{col:'#b7a991',floors:2});B(-127,85.5,-87,115.5,9,{col:'#b2493d',trim:'#efe6d6',floors:2,bay:4.4,sides:{e:{sign:[['BOMBA RANCAGUA 1','#8d1f1a','#ffe9b8']]}}});
  // oriente
  B(48,-48,62,-36,7.4,{col:'#d6d9d4',floors:2,shop:1,plain:1,ww:2.2,bay:3.2,sides:{w:{sign:[['ATENCIÓN VECINAL','#114a7a','#ffffff']]}}});B(48,-34,93,-20.4,9.6,{col:'#d8b48c',floors:3,shop:1,bay:3.4,belt:1,awn:['#d9a63a','#efe6d6'],sides:{w:{sign:[['FERRETERÍA NÚÑEZ','#c9771f','#1d1a16']]}}});
  B(61.4,-20,83,-5,8,{col:'#a9c0bd',floors:2,shop:1,bay:3.4,sides:{s:{sign:[['CINE NEXORIA',...N],['MOTE Y HUESILLOS','#f5e2b8','#a4541c']]}}});B(83.2,-20,92,-4,11,{col:'#d3ccc0',floors:4,bay:2.8,shop:1});B(92.2,-26,104,-3,8.6,{col:'#c98f7c',floors:2,shop:1,sides:{s:{sign:[['PELUQUERÍA SOLE','#2d1f3a','#ff9fd0']]}}});B(105,-37,121,-2,12.6,{col:'#bfc6c8',floors:4,shop:1,plain:1,ww:2.3,sides:{s:{sign:[['HOTEL CORDILLERA','#1e2a2a','#f2dfae']]}}});B(98,-58,121,-40,8,{col:'#c7b79e',floors:2});
  B(47.4,7.5,81,49,9.4,{col:'#d9d2c4',trim:'#f3efe6',floors:3,bay:3.3,lintel:1,belt:1,plinth:'#9b9488',shop:0,sides:{w:{sign:[['TURISMO CACHAPOAL','#0f5a4a','#f7f2de']]}}});B(81.4,8,119,29,9,{col:'#cbb79f',floors:3,shop:1,bay:3.4,awn:['#1f7a6b'],sides:{n:{sign:[['SABORES DEL VALLE','#5a1f1a','#ffe2ad'],['VIAJES ANDINOS',...N]]}}});B(81.4,31,117,50,8.4,{col:'#bdb6a8',floors:2});B(44,51,57,72,8,{col:'#d1c5b2',floors:2});B(24,74,57,116,8.6,{col:'#cfc0ab',floors:2,bay:3.4});B(1,103,23.6,116,7,{col:'#cbb8a2',floors:2});
  // instituto: casa patronal con corredores y tejas; el patio es la zona protegida
  const ins={col:'#e9dfc9',trim:'#f4eedd',bay:3.8,ww:1.3,wh:2.3,sill:.5,floors:2,plinth:'#8d4b3c',frame:'#5a4030'};B(31,-66,96,-51,8.4,{...ins,gable:3,axis:'x',sides:{s:{sign:[['INSTITUTO NEXORIA','#e9dfc9','#4a2f22']]}}});B(31,-117,45.5,-82,8,{...ins,gable:2.8,axis:'z'});B(68.5,-117,81.5,-66.2,8,{...ins,gable:2.6,axis:'z'});B(103,-117,122,-60,8,{...ins,gable:3,axis:'z'});
  // norte de Cuevas
  B(-127,-168,-60,-137,10,{col:'#c4b8a4',floors:3,shop:1,awn:['#b0422e','#efe6d6'],bay:3.6});B(-58,-168,-3,-137,13,{col:'#cfcac0',floors:4,shop:1,plain:1,ww:2.4,bay:3.4,sides:{s:{sign:[['GALERÍA CENTRO','#262a30','#ffd166'],['MUNDO JUGUETE','#ffcf3f','#b0281c'],['SASTRERÍA GAMA','#1d2330','#d9c9a3']]}}});B(84,-168,122,-137,8,{col:'#d2c3aa',floors:2,shop:1});
  // taller de Boxi: garaje abierto hacia la plaza
  {const g=G(),x0=48,x1=60.8,z0=-19.6,z1=-5,h=7.6,cy=C('#20303f');wall(g,[x0,z1],[x1,z1],0,h,{col:'#2b3a49',trim:'#5fb7d9',floors:2,shop:1,bay:3.2,frame:'#9fc7d6'});const w=(a,b,y0=0,y1=h)=>{const[m,L]=dirM(a,b);g.push(m);g.quad([0,y0,0],[L,y0,0],[L,y1,0],[0,y1,0],'stucco',cy,{ao:[.6,.6,1,1]});g.pop()};w([x1,z0],[x0,z0]);w([x0,z0],[x0,-16.6]);w([x0,-8],[x0,z1]);w([x0,-16.6],[x0,-8],4.2);
    g.box(x0+.1,0,z0+.1,x1-.1,.04,z1-.1,'concrete',[.6,.62,.66]);for(const[a,b]of[[[x1-.2,z1-.2],[x1-.2,z0+.2]].reverse(),[[x0+.2,z0+.2],[x1-.2,z0+.2]],[[x1-.2,z1-.2],[x0+.2,z1-.2]]]){const[m,L]=dirM(a,b);g.push(m);g.quad([0,0,0],[L,0,0],[L,4.2,0],[0,4.2,0],'tech',[1.5,1.6,1.8],{ao:[.6,.6,.8,.8]});g.pop()}
    g.box(x0,4.2,z0,x1,4.4,z1,'concrete',[.5,.5,.52]);g.box(x0-.2,h,z0-.2,x1+.2,h+.6,z1+.2,'stucco',C('#5fb7d9'));g.box(x0-.25,0,-16.9,x0+.25,4.5,-16.5,'hazard',[1,1,1]);g.box(x0-.25,0,-8.1,x0+.25,4.5,-7.7,'hazard',[1,1,1]);
    g.at(x0-.14,0,-12.3,-Math.PI/2,()=>signQ(g,signId('TALLER DE BOXI','#07131f','#4fd8ff'),0,5.7,0,6.4,1.6));
    g.box(59,0,-18,60.4,1,-9,'wood',[.8,.75,.7],{ab:.6});g.box(59.4,1,-16,60.2,1.9,-14.6,'tech',[2,2.2,2.6]);g.box(50.5,0,-19.2,56,.9,-18.2,'rust',[.8,.9,1]);g.at(52,1.2,-18.7,0,()=>g.torus(.4,.12,14,8,'plain',[.1,.1,.12]));for(const q of[[59,-18,60.4,-9,1],[50.5,-19.2,56,-18.2,.9]])W.solid(q[0],0,q[1],q[2],q[4],q[3]);
    for(const q of[[x0,z0,x1,z0+.3],[x0,z1-.3,x1,z1],[x1-.3,z0,x1,z1],[x0-.2,z0,x0+.2,-16.5],[x0-.2,-8,x0+.2,z1]])W.solid(q[0],0,q[1],q[2],h,q[3]);W.solid(x0,4.2,z0,x1,h,z1);R.lights.push({p:[54,3.6,-12],r:12,c:[.5,1.5,2.2],day:1})}
  // feria de Tano y quioscos
  {const g=G();const st=(x,z,ry,c1,c2,fr)=>g.at(x,0,z,ry,()=>{for(const a of[-1.7,1.7])for(const b of[-1.1,1.1])g.bar([a,0,b],[a,2.5+(b<0?.35:0),b],.035,'plain',[.8,.8,.8],6);for(let i=0;i<8;i++){const a=-1.9+i*.475;g.quad([a,2.42,1.45],[a+.475,2.42,1.45],[a+.475,2.92,-1.3],[a,2.92,-1.3],'cloth',C(i%2?c1:c2));g.quad([a+.475,2.4,1.45],[a,2.4,1.45],[a,2.9,-1.3],[a+.475,2.9,-1.3],'cloth',C(i%2?c1:c2).map(v=>v*.6));g.quad([a,2.2,1.45],[a+.475,2.2,1.45],[a+.475,2.42,1.45],[a,2.42,1.45],'cloth',C(i%2?c1:c2))}g.box(-1.75,0,.35,1.75,.95,1.15,'wood',[1,.92,.8],{ab:.6});for(let i=0;i<4;i++)g.at(-1.3+i*.86,.95,.75,0,()=>{g.box(-.36,0,-.3,.36,.16,.3,'wood',[.8,.65,.5]);for(let k=0;k<9;k++)g.at((k%3-1)*.2,.2,((k/3|0)-1)*.17,k,()=>g.sphere(.085,'plain',C(fr[i%fr.length]),{m:5,n:7}))})});
    st(40.5,-33,-Math.PI/2,'#1f8bbf','#efe9dc',['#45d6ff','#9be8ff','#2b7fff']);st(40.5,-28,-Math.PI/2,'#b8392f','#efe9dc',['#d8452f','#e9a13a','#7aa33a']);st(41,17,-Math.PI/2,'#2f7a4c','#efe9dc',['#e9c23a','#d8452f','#8a4f9c']);for(const[x,z]of[[40.5,-33],[40.5,-28],[41,17]])W.solid(x-1.15,0,z-1.8,x+.4,.95,z+1.8);
    const kio=(x,z)=>{g.at(x,0,z,0,()=>{g.lathe([[1.5,0,.6],[1.5,2.5],[1.95,2.55],[1.95,2.7],[1.1,3.2],[.2,3.6],[0,3.9]],8,'plain',C('#1f5a3c'),{smooth:false,ph:.39});signQ(g,signId('DIARIOS · REVISTAS','#143c28','#f6e9c0'),0,2.1,1.44,1.5,.38)});W.cyl(x,z,1.5,0,3)};kio(-24,-50.5);kio(-12,-52);kio(-54,2.2)}
  // señalética, barreras y portal
  {const g=G();const post=(x,z,a,b)=>{g.at(x,0,z,0,()=>{g.cyl(.05,.05,0,3,8,'plain',BLK);signQ(g,signId(a,'#1c5b34','#ffffff',1),0,2.8,.06,1.6,.4);g.at(0,0,0,Math.PI,()=>signQ(g,signId(a,'#1c5b34','#ffffff',1),0,2.8,.06,1.6,.4));g.at(0,0,0,Math.PI/2,()=>signQ(g,signId(b,'#1c5b34','#ffffff',1),0,2.38,.06,1.6,.4));g.at(0,0,0,-Math.PI/2,()=>signQ(g,signId(b,'#1c5b34','#ffffff',1),0,2.38,.06,1.6,.4))});W.cyl(x,z,.1,0,3,{thin:1})};
    post(-7.5,-46.5,'Paseo Independencia','Calle Estado');post(46,-3.4,'Av. Germán Riesco','Plaza de los Héroes');post(-50,4.8,'Paseo Independencia','Plaza de los Héroes');post(10.5,-121.5,'Tte. Cnel. Cuevas','Calle Estado');post(-7.6,116,'Oficial O’Carrol','Calle Estado');post(120.4,6.4,'Av. Germán Riesco','Andrés de Alcázar');
    // tapa hacia los túneles
    for(const[x,z]of[[-44,45],[66,104]]){g.at(x,0,z,0,()=>{g.lathe([[1.15,0,.6],[1.15,.22],[.9,.26],[.86,.05,.3],[0,.05,.3]],20,'stone',[.7,.7,.72]);g.lathe([[0,.06],[.84,.06],[.84,.1],[0,.1]],16,'rust',[.55,.55,.6]);for(const s of[-1,1])g.bar([s*.9,.2,-.9],[s*.9,1.1,-.9],.04,'plain',C('#d9a63a'),6);g.bar([-.9,1.1,-.9],[.9,1.1,-.9],.04,'plain',C('#d9a63a'),6);W&&signQ(g,signId('ACCESO TÚNELES','#d9a63a','#17181b'),0,.8,-.86,1.5,.38)});W.cyl(x,z,1.15,0,.22)}
    // portal de conexión
    const pz=27;g.at(0,0,pz,0,()=>{for(let k=0;k<3;k++)g.lathe([[5.4-k*.5,k*.16,.6],[5.4-k*.5,k*.16+.16],[0,k*.16+.16]],28,k?'tech':'stone',k===1?[1.6,1.7,1.9]:[.8,.82,.86]);g.at(0,4.3,0,0,()=>{g.torus(3.55,.36,40,8,'tech',[2.2,2.3,2.5]);g.torus(3.05,.1,40,6,'plain',C('#46515c'));for(let k=0;k<12;k++)g.at(0,0,0,0,()=>{g.at(0,3.6,0,0,()=>g.box(-.3,-.12,-.5,.3,.5,.5,'rust',C('#8c98a3')))},0,k*Math.PI/6)});for(const s of[-1,1]){g.box(s*3.4-.6,.48,-.8,s*3.4+.6,2.6,.8,'tech',[1.7,1.8,2]);g.box(s*3.4-.7,2.6,-.9,s*3.4+.7,2.8,.9,'rust',[.9,1,1.1])}});
    for(let k=0;k<3;k++)W.cyl(0,pz,5.4-k*.5,0,(k+1)*.16);W.solid(-4.1,0,pz-.9,-2.7,3,pz+.9);W.solid(2.7,0,pz-.9,4.1,3,pz+.9);W.portal=[0,4.3,pz];
    // terminales Nexum
    W.terms=[[12.4,-10.6],[-52.6,-3.8],[-20,-52.5],[46,-22],[112,33.5]];for(const[x,z]of W.terms){g.at(x,0,z,Math.atan2(-x,-z),()=>{g.box(-.32,0,-.2,.32,1.1,.2,'tech',[1.6,1.7,1.9],{ab:.6});g.at(0,1.25,.05,0,()=>g.box(-.42,-.25,-.05,.42,.25,.05,'rust',[.6,.7,.8]),-.5)});W.cyl(x,z,.38,0,1.4,{thin:1})}
    industrial(g)}
  // Los Muros: límites del mapa
  W.walls=[[-128.4,-172,-128.4,120],[121.8,-172,130.4,-172],[-128.4,-171,122,-171],[-128.4,117.6,130.4,117.6],[130.4,-172,130.4,120]];
  W.solid(-131,0,-175,-128.4,40,122);W.solid(130.4,0,-175,133,40,122);W.solid(-131,0,-174,133,40,-171);W.solid(-131,0,117.6,133,40,121);
  const tun=G({cave:1});tunnels(tun);
  ground();
  let v=0;for(const[g,o]of list){const m=g.build();v+=m.i.length/3;R.stat.push(Object.assign(R.mesh(m),o))}W.tris=v;W.index();
  W.lamps=R.lights.slice()};
W.signCanvas=(k,S)=>{const c=document.createElement('canvas');c.width=c.height=S;const g=c.getContext('2d');g.fillStyle='#fff';g.fillRect(0,0,S,S);if(k===3)return c;for(let i=0;i<16;i++){const s=SG[k*16+i];if(!s)continue;const x=(i%2)*S/2,y=(i>>1)*S/8,w=S/2,h=S/8;g.fillStyle=s.c;g.fillRect(x,y,w,h);g.fillStyle=s.f;g.globalAlpha=.8;g.fillRect(x+5,y+4,w-10,1.5);g.fillRect(x+5,y+h-6,w-10,1.5);g.globalAlpha=1;let f=s.st?25:30;do{g.font=`${s.st?600:800} ${f}px "Trebuchet MS",Verdana,sans-serif`;f--}while(g.measureText(s.t).width>w-26);g.textAlign='center';g.textBaseline='middle';g.fillText(s.t,x+w/2,y+h/2+1)}return c};
}
