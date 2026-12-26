'use strict';
// Matemática mínima: matrices 4x4 por columnas
window.BX={};
{
const M={
  id:()=>new Float32Array([1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1]),
  mul(a,b,o=new Float32Array(16)){for(let c=0;c<4;c++){const x=b[c*4],y=b[c*4+1],z=b[c*4+2],w=b[c*4+3];for(let r=0;r<4;r++)o[c*4+r]=a[r]*x+a[r+4]*y+a[r+8]*z+a[r+12]*w}return o},
  persp(f,a,n,r){const t=1/Math.tan(f/2),o=new Float32Array(16);o[0]=t/a;o[5]=t;o[10]=(r+n)/(n-r);o[11]=-1;o[14]=2*r*n/(n-r);return o},
  ortho(l,r,b,t,n,f){const o=M.id();o[0]=2/(r-l);o[5]=2/(t-b);o[10]=-2/(f-n);o[12]=-(r+l)/(r-l);o[13]=-(t+b)/(t-b);o[14]=-(f+n)/(f-n);return o},
  look(e,c,u=[0,1,0]){const z=V.norm(V.sub(e,c)),x=V.norm(V.cross(u,z)),y=V.cross(z,x);return new Float32Array([x[0],y[0],z[0],0,x[1],y[1],z[1],0,x[2],y[2],z[2],0,-V.dot(x,e),-V.dot(y,e),-V.dot(z,e),1])},
  inv(m){const o=new Float32Array(16),[a,b,c,d,e,f,g,h,i,j,k,l,n,p,q,r]=m;const A=a*f-b*e,B=a*g-c*e,C=a*h-d*e,D=b*g-c*f,E=b*h-d*f,F=c*h-d*g,G=i*p-j*n,H=i*q-k*n,I=i*r-l*n,J=j*q-k*p,K=j*r-l*p,L=k*r-l*q,t=1/(A*L-B*K+C*J+D*I-E*H+F*G);
    o[0]=(f*L-g*K+h*J)*t;o[1]=(c*K-b*L-d*J)*t;o[2]=(p*F-q*E+r*D)*t;o[3]=(k*E-j*F-l*D)*t;o[4]=(g*I-e*L-h*H)*t;o[5]=(a*L-c*I+d*H)*t;o[6]=(q*C-n*F-r*B)*t;o[7]=(i*F-k*C+l*B)*t;o[8]=(e*K-f*I+h*G)*t;o[9]=(b*I-a*K-d*G)*t;o[10]=(n*E-p*C+r*A)*t;o[11]=(j*C-i*E-l*A)*t;o[12]=(f*H-e*J-g*G)*t;o[13]=(a*J-b*H+c*G)*t;o[14]=(p*B-n*D-q*A)*t;o[15]=(i*D-j*B+k*A)*t;return o},
  // traslación * giro Y * X * Z * escala
  trs(x,y,z,ry=0,rx=0,rz=0,s=1){const a=Math.cos(ry),b=Math.sin(ry),c=Math.cos(rx),d=Math.sin(rx),e=Math.cos(rz),f=Math.sin(rz);
    return new Float32Array([(a*e+b*d*f)*s,c*f*s,(a*d*f-b*e)*s,0,(b*d*e-a*f)*s,c*e*s,(b*f+a*d*e)*s,0,b*c*s,-d*s,a*c*s,0,x,y,z,1])},
  // giro alrededor de una articulación
  joint(p,ry,rx,rz,s=1){const m=M.trs(p[0],p[1],p[2],ry,rx,rz,s);const x=p[0],y=p[1],z=p[2];m[12]-=m[0]*x+m[4]*y+m[8]*z;m[13]-=m[1]*x+m[5]*y+m[9]*z;m[14]-=m[2]*x+m[6]*y+m[10]*z;return m},
  pt:(m,p)=>[m[0]*p[0]+m[4]*p[1]+m[8]*p[2]+m[12],m[1]*p[0]+m[5]*p[1]+m[9]*p[2]+m[13],m[2]*p[0]+m[6]*p[1]+m[10]*p[2]+m[14]],
  dir:(m,p)=>[m[0]*p[0]+m[4]*p[1]+m[8]*p[2],m[1]*p[0]+m[5]*p[1]+m[9]*p[2],m[2]*p[0]+m[6]*p[1]+m[10]*p[2]]};
const V={sub:(a,b)=>[a[0]-b[0],a[1]-b[1],a[2]-b[2]],add:(a,b)=>[a[0]+b[0],a[1]+b[1],a[2]+b[2]],mul:(a,s)=>[a[0]*s,a[1]*s,a[2]*s],dot:(a,b)=>a[0]*b[0]+a[1]*b[1]+a[2]*b[2],cross:(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],len:a=>Math.hypot(a[0],a[1],a[2]),norm(a){const l=Math.hypot(a[0],a[1],a[2])||1;return[a[0]/l,a[1]/l,a[2]/l]}};
const clamp=(v,a,b)=>v<a?a:v>b?b:v,lerp=(a,b,t)=>a+(b-a)*t,ss=(a,b,x)=>{x=clamp((x-a)/(b-a),0,1);return x*x*(3-2*x)};
const angTo=(a,b,m)=>{let d=(b-a+Math.PI*3)%(Math.PI*2)-Math.PI;if(d<-Math.PI)d+=Math.PI*2;return a+clamp(d,-m,m)};
const angDif=(a,b)=>{let d=(b-a+Math.PI*3)%(Math.PI*2)-Math.PI;return d<-Math.PI?d+Math.PI*2:d};
let sd=1234567;const rand=()=>{sd=(sd*16807)%2147483647;return sd/2147483647};
class Spring{constructor(k,c,x=0){this.k=k;this.c=c;this.x=x;this.v=0}step(t,dt){const n=Math.max(1,Math.ceil(dt/.008)),h=dt/n;for(let i=0;i<n;i++){this.v+=(this.k*(t-this.x)-this.c*this.v)*h;this.x+=this.v*h}return this.x}}
const hex=h=>[1,3,5].map(i=>parseInt(h.slice(i,i+2),16)/255);
const b64=s=>{const b=atob(s),u=new Uint8Array(b.length);for(let i=0;i<b.length;i++)u[i]=b.charCodeAt(i);return u.buffer};
Object.assign(BX,{M,V,clamp,lerp,ss,angTo,angDif,rand,srand:s=>sd=s,Spring,hex,b64,rnd:(a,b)=>a+Math.random()*(b-a),D:Math.PI/180});
}
