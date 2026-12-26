'use strict';
// Constructor de geometría: cajas, cilindros, techos, etc. con capa de textura, color y sombra por vértice
{
const {M,V,hex}=BX;
const LAY={plain:0,stucco:1,tile:2,asphalt:3,grass:4,roof:5,rust:6,concrete:7,bark:8,leaf:9,stone:10,wood:11,cobble:12,corru:13,window:14,cloth:15,fur:16,wifi:17,tech:18,hazard:19,flower:20,dirt:21,sign0:22,sign1:23,sign2:24,glow:25};
const SC={stucco:.3,tile:.42,asphalt:.3,grass:.4,roof:.38,rust:.35,concrete:.33,bark:.6,leaf:.6,stone:.45,wood:.5,cobble:.42,corru:.55,tech:.5,hazard:.6,flower:.5,dirt:.25,cloth:1.2,plain:1};
class Geo{
  constructor(){this.p=[];this.n=[];this.l=[];this.c=[];this.a=[];this.u=[];this.b=[];this.i=[];this.m=[M.id()];this.bone=0;this.wind=0}
  get top(){return this.m[this.m.length-1]}
  push(m){this.m.push(M.mul(this.top,m));return this}
  pop(){this.m.pop();return this}
  at(x,y,z,ry,f,rx=0,rz=0,s=1){this.push(M.trs(x,y,z,ry,rx,rz,s));f(this);this.pop();return this}
  v(p,n,lay,c,ao,u,v){const q=M.pt(this.top,p),k=V.norm(M.dir(this.top,n));this.p.push(q[0],q[1],q[2]);this.n.push(k[0],k[1],k[2]);this.l.push(lay);this.c.push(c[0],c[1],c[2]);this.a.push(ao);this.u.push(u,v);this.b.push(this.bone);return this.p.length/3-1}
  // cuadrilátero a,b,c,d en sentido antihorario visto de frente; uv en metros salvo que se indiquen
  quad(a,b,c,d,lay,col,o={}){const L=LAY[lay],s=o.s||SC[lay]||1,n=o.n||V.norm(V.cross(V.sub(b,a),V.sub(d,a)));let uv=o.uv;
    if(!uv){const w=V.len(V.sub(b,a))*s,h=V.len(V.sub(d,a))*s,u0=o.u||0,v0=o.v||0;uv=[[u0,v0+h],[u0+w,v0+h],[u0+w,v0],[u0,v0]]}
    const ao=o.ao||[1,1,1,1],i=[a,b,c,d].map((p,k)=>this.v(p,o.ns?o.ns[k]:n,L,col,ao[k],uv[k][0],uv[k][1]));this.i.push(i[0],i[1],i[2],i[0],i[2],i[3]);return this}
  box(x0,y0,z0,x1,y1,z1,lay,col,o={}){const A=o.ab??1,T=o.at??1,skip=o.skip||'',s=o.s||SC[lay]||1,q=(a,b,c,d,ao,u,v)=>this.quad(a,b,c,d,lay,col,{ao,s,u:u*s,v:v*s});
    if(!skip.includes('f'))q([x0,y0,z1],[x1,y0,z1],[x1,y1,z1],[x0,y1,z1],[A,A,T,T],x0,-y1);
    if(!skip.includes('b'))q([x1,y0,z0],[x0,y0,z0],[x0,y1,z0],[x1,y1,z0],[A,A,T,T],-x1,-y1);
    if(!skip.includes('r'))q([x1,y0,z1],[x1,y0,z0],[x1,y1,z0],[x1,y1,z1],[A,A,T,T],-z1,-y1);
    if(!skip.includes('l'))q([x0,y0,z0],[x0,y0,z1],[x0,y1,z1],[x0,y1,z0],[A,A,T,T],z0,-y1);
    if(!skip.includes('t'))q([x0,y1,z1],[x1,y1,z1],[x1,y1,z0],[x0,y1,z0],[T,T,T,T],x0,z0);
    if(!skip.includes('d'))q([x0,y0,z0],[x1,y0,z0],[x1,y0,z1],[x0,y0,z1],[.45,.45,.45,.45],x0,z0);return this}
  // perfil de revolución: [[r,y,ao?],...]
  lathe(pr,n,lay,col,o={}){const L=LAY[lay],s=SC[lay]||1,sm=o.smooth!==false,ph=o.ph||0;let len=0;
    for(let j=0;j<pr.length-1;j++){const[r0,y0,a0=1]=pr[j],[r1,y1,a1=1]=pr[j+1],dl=Math.hypot(r1-r0,y1-y0);if(dl<1e-6)continue;const ny=(r0-r1)/dl,nr=(y1-y0)/dl;
      const row=k=>{const o2=[];for(let i=0;i<=n;i++){const t=ph+i/n*Math.PI*2,c=Math.sin(t),d=Math.cos(t),r=k?r1:r0,y=k?y1:y0;o2.push([[c*r,y,d*r],[c*nr,ny,d*nr],i/n*Math.max(1,Math.round(Math.max(r0,r1)*6.28*s)),-(len+(k?dl:0))*s])}return o2};
      const A=row(0),B=row(1);len+=dl;for(let i=0;i<n;i++){let ns;if(!sm){const t=ph+(i+.5)/n*Math.PI*2;ns=[Math.sin(t)*nr,ny,Math.cos(t)*nr]}const f=(q,a)=>this.v(q[0],ns||q[1],L,col,a,q[2],q[3]);const a=f(A[i],a0),b=f(A[i+1],a0),c=f(B[i+1],a1),d=f(B[i],a1);this.i.push(a,b,c,a,c,d)}}return this}
  cyl(r0,r1,y0,y1,n,lay,col,o={}){return this.lathe([...(o.cap===false?[]:[[0,y0]]),[r0,y0,o.ab??1],[r1,y1],...(o.cap===false?[]:[[0,y1]])],n,lay,col,o)}
  sphere(r,lay,col,o={}){const m=o.m||8,n=o.n||12,pr=[];for(let j=0;j<=m;j++){const t=lerp(o.a??-Math.PI/2,o.b??Math.PI/2,j/m);pr.push([Math.cos(t)*r,Math.sin(t)*r*(o.sy||1)])}return this.lathe(pr,n,lay,col,o)}
  torus(R,r,n,m,lay,col,o={}){const L=LAY[lay],a0=o.a0||0,a1=o.a1??Math.PI*2,b=this.p.length/3;for(let i=0;i<=n;i++){const t=lerp(a0,a1,i/n);for(let j=0;j<=m;j++){const f=j/m*Math.PI*2,q=R+r*Math.cos(f);this.v([Math.cos(t)*q,Math.sin(t)*q,r*Math.sin(f)],[Math.cos(t)*Math.cos(f),Math.sin(t)*Math.cos(f),Math.sin(f)],L,col,1,i/n*R*6*(SC[lay]||1),j/m)}}
    for(let i=0;i<n;i++)for(let j=0;j<m;j++){const a=b+i*(m+1)+j;this.i.push(a,a+m+1,a+1,a+1,a+m+1,a+m+2)}return this}
  // barra entre dos puntos
  bar(a,b,r,lay,col,n=6,r1=r){const d=V.sub(b,a),l=V.len(d),y=V.norm(d),t=Math.abs(y[1])>.95?[1,0,0]:[0,1,0],x=V.norm(V.cross(t,y)),z=V.cross(x,y);this.push(new Float32Array([x[0],x[1],x[2],0,y[0],y[1],y[2],0,z[0],z[1],z[2],0,a[0],a[1],a[2],1]));this.cyl(r,r1,0,l,n,lay,col);this.pop();return this}
  // techo a dos aguas a lo largo de X (axis 'x') o Z
  gable(x0,z0,x1,z1,y,h,ov,lay,col,wall,wc,axis='x'){
    if(axis==='z'){const cx=(x0+x1)/2,cz=(z0+z1)/2;return this.at(cx,0,cz,Math.PI/2,()=>this.gable(-(z1-z0)/2,-(x1-x0)/2,(z1-z0)/2,(x1-x0)/2,y,h,ov,lay,col,wall,wc,'x'))}
    const m=(z0+z1)/2,k=h/((z1-z0)/2),e=ov*k,a=x0-ov*.6,b=x1+ov*.6;
    this.quad([a,y-e,z1+ov],[b,y-e,z1+ov],[b,y+h,m],[a,y+h,m],lay,col);this.quad([b,y-e,z0-ov],[a,y-e,z0-ov],[a,y+h,m],[b,y+h,m],lay,col);
    this.quad([a,y-e-.16,z1+ov],[b,y-e-.16,z1+ov],[b,y-e,z1+ov],[a,y-e,z1+ov],'wood',[.6,.5,.42]);this.quad([b,y-e-.16,z0-ov],[a,y-e-.16,z0-ov],[a,y-e,z0-ov],[b,y-e,z0-ov],'wood',[.6,.5,.42]);
    this.quad([b,y-e-.05,z1+ov],[a,y-e-.05,z1+ov],[a,y+h-.1,m],[b,y+h-.1,m],'wood',[.35,.3,.26],{ao:[.5,.5,.5,.5]});this.quad([a,y-e-.05,z0-ov],[b,y-e-.05,z0-ov],[b,y+h-.1,m],[a,y+h-.1,m],'wood',[.35,.3,.26],{ao:[.5,.5,.5,.5]});
    for(const[x,s]of[[x0,-1],[x1,1]]){const L=LAY[wall],n=[s,0,0],i=[[x,y,s>0?z1:z0],[x,y,s>0?z0:z1],[x,y+h,m]].map(p=>this.v(p,n,L,wc,1,p[2]*.3,-p[1]*.3));this.i.push(...i)}return this}
  merge(models,name,mat,col){} // reservado
  build(){const n=this.p.length/3,buf=new ArrayBuffer(n*36),f=new Float32Array(buf),b=new Uint8Array(buf),s=new Int8Array(buf);
    let lo=[1e9,1e9,1e9],hi=[-1e9,-1e9,-1e9];for(let k=0;k<n;k++){for(let j=0;j<3;j++){const q=this.p[k*3+j];f[k*9+j]=q;if(q<lo[j])lo[j]=q;if(q>hi[j])hi[j]=q;s[k*36+12+j]=Math.round(this.n[k*3+j]*127);b[k*36+16+j]=Math.round(Math.min(1,Math.max(0,this.c[k*3+j]))*255)}
      b[k*36+15]=this.l[k];b[k*36+19]=Math.round(Math.min(1,this.a[k])*255);f[k*9+5]=this.u[k*2];f[k*9+6]=this.u[k*2+1];b[k*36+28]=this.b[k];b[k*36+32]=255}
    return{v:buf,i:new Uint32Array(this.i),n,lo,hi}}
}
const lerp=BX.lerp;
// modelo esculpido -> mismo formato de vértice (uv.y negativo = textura por proyección)
const SK=['plain','fur','cloth','plain','cloth','plain','rust','wifi','plain'];
function decode(m){const q=new DataView(BX.b64(m.v)),n=m.n,buf=new ArrayBuffer(n*36),f=new Float32Array(buf),b=new Uint8Array(buf),s=new Int8Array(buf),t=new Uint8Array(n);
  for(let k=0;k<n;k++){const o=k*28;for(let j=0;j<3;j++){f[k*9+j]=q.getInt16(o+j*2,true)/16000;s[k*36+12+j]=q.getInt8(o+8+j)}t[k]=q.getUint8(o+6);b[k*36+15]=t[k];for(let j=0;j<4;j++){b[k*36+16+j]=q.getUint8(o+12+j);b[k*36+28+j]=q.getUint8(o+16+j);b[k*36+32+j]=q.getUint8(o+20+j)}f[k*9+5]=q.getUint16(o+24,true)/65535;f[k*9+6]=q.getUint16(o+26,true)/65535}
  const ib=BX.b64(m.i);return{v:buf,i:m.i32?new Uint32Array(ib):Uint32Array.from(new Uint16Array(ib)),n}}
Object.assign(BX,{Geo,LAY,decode});
}
