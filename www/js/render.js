'use strict';
// Render 3D propio en WebGL2: sol con sombras, luz de cielo, relieve, niebla, faroles y efectos
{
const {M,V,clamp,lerp,hex}=BX;
const cv=document.getElementById('c');
const gl=cv.getContext('webgl2',{antialias:true,alpha:false,powerPreference:'high-performance'});
const R=BX.R={gl,cv,q:{shadow:2048,scale:1,far:260},time:0,lights:[]};
if(!gl){document.getElementById('load').textContent='Este equipo no permite gráficos WebGL 2, que el juego necesita.';throw Error('webgl2')}
const sh=(t,s)=>{const o=gl.createShader(t);gl.shaderSource(o,'#version 300 es\nprecision highp float;precision highp int;precision highp sampler2DArray;precision highp sampler2DShadow;\n'+s);gl.compileShader(o);if(!gl.getShaderParameter(o,gl.COMPILE_STATUS))console.error(gl.getShaderInfoLog(o)+s.split('\n').map((l,i)=>i+3+': '+l).join('\n').slice(0,3000));return o};
function prog(v,f){const p=gl.createProgram();gl.attachShader(p,sh(gl.VERTEX_SHADER,v));gl.attachShader(p,sh(gl.FRAGMENT_SHADER,f));['aP','aN','aC','aU','aB','aW'].forEach((n,i)=>gl.bindAttribLocation(p,i,n));gl.linkProgram(p);if(!gl.getProgramParameter(p,gl.LINK_STATUS))console.error(gl.getProgramInfoLog(p));
  const u={};for(let i=0;i<gl.getProgramParameter(p,gl.ACTIVE_UNIFORMS);i++){const a=gl.getActiveUniform(p,i);u[a.name.replace('[0]','')]=gl.getUniformLocation(p,a.name)}return{p,u}}
const SKY=`uniform vec3 uSun,uSunC,uZen,uHor,uGnd;uniform float uT,uNight;
float h1(vec2 p){return fract(sin(dot(p,vec2(127.1,311.7)))*43758.5453);}
float vn(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(h1(i),h1(i+vec2(1,0)),f.x),mix(h1(i+vec2(0,1)),h1(i+vec2(1,1)),f.x),f.y);}
vec3 skyBase(vec3 d){float y=max(d.y,0.);vec3 c=mix(uHor,uZen,pow(y,.48));float s=max(dot(d,uSun),0.);c+=uSunC*(pow(s,8.)*.10+pow(s,64.)*.18);return mix(c,uGnd,smoothstep(0.,-.12,d.y));}
vec3 tone(vec3 x){x*=.80;return clamp((x*(2.51*x+.03))/(x*(2.43*x+.59)+.14),0.,1.);}
vec3 fin(vec3 c){c=tone(c);float g=dot(c,vec3(.3,.59,.11));c=max(mix(vec3(g),c,1.16),0.);return pow(c,vec3(1./2.2));}`;
const LIT=`uniform sampler2DShadow uSh;uniform mat4 uShM;uniform vec3 uEye,uAmb;uniform float uFog,uShOn;uniform vec4 uLP[6];uniform vec3 uLC[6];
float shadow(vec3 w,vec3 n){if(uShOn<.5)return 1.;vec4 q=uShM*vec4(w+n*.05,1.);vec3 s=q.xyz*.5+.5;if(s.x<.0||s.x>1.||s.y<0.||s.y>1.||s.z>1.)return 1.;float t=1./float(textureSize(uSh,0).x),r=0.;s.z-=.0007;
 r+=texture(uSh,s+vec3(-.7,-.3,0)*t);r+=texture(uSh,s+vec3(.7,.3,0)*t);r+=texture(uSh,s+vec3(-.3,.8,0)*t);r+=texture(uSh,s+vec3(.3,-.8,0)*t);r*=.25;vec2 e=abs(s.xy-.5)*2.;return mix(r,1.,smoothstep(.85,1.,max(e.x,e.y)));}
vec3 lit(vec3 al,vec3 N,vec3 gN,vec3 w,float ao,float ro,float me,float sss){vec3 E=normalize(uEye-w);float nl=dot(N,uSun),s=nl>-.2?shadow(w,gN):0.;float df=max(nl,0.)*(1.-sss)+sss*(nl*.4+.55);
 vec3 amb=.56*uAmb*mix(uGnd*1.5+.10,mix(uHor,uZen,.32)*1.2+.05,N.y*.5+.5)*ao;
 vec3 H=normalize(uSun+E);float sp=pow(max(dot(N,H),0.),mix(220.,6.,ro))*mix(2.2,.06,ro);float fr=pow(1.-max(dot(N,E),0.),5.)*step(sss,.3);
 vec3 f0=mix(vec3(.04),al,me);vec3 c=al*(1.-me*.8)*(amb+uSunC*df*s*mix(.75,1.,ao));c+=uSunC*sp*s*f0*12.*max(nl,0.);
 vec3 rf=reflect(-E,N);c+=skyBase(rf)*(f0+(1.-f0)*fr*(1.-ro))*mix(1.,.08,ro)*ao;
 for(int i=0;i<6;i++){vec3 L=uLP[i].xyz-w;float d2=dot(L,L),a=max(0.,1.-d2/(uLP[i].w*uLP[i].w));c+=al*uLC[i]*a*a*(max(dot(N,L)/sqrt(d2+.01),0.)*.8+.2)*mix(.6,1.,ao);}return c;}
vec3 fog(vec3 c,vec3 w){vec3 d=w-uEye;float l=length(d);float f=1.-exp(-pow(l*uFog,1.6));return mix(c,skyBase(normalize(vec3(d.x,abs(d.y)*.25+l*.03,d.z))),f);}`;
const NM=`vec3 bump(vec3 N,vec3 w,vec2 uv,vec2 t,float k){vec3 dx=dFdx(w),dy=dFdy(w);vec2 a=dFdx(uv),b=dFdy(uv);vec3 p=cross(dy,N),q=cross(N,dx);vec3 T=p*a.x+q*b.x,B=p*a.y+q*b.y;float m=max(dot(T,T),dot(B,B));if(m<1e-12)return N;m=inversesqrt(m);return normalize(T*m*t.x*k+B*m*t.y*k+N);}`;
const VS=`in vec3 aP;in vec4 aN;in vec4 aC;in vec2 aU;uniform mat4 uVP;uniform float uT;out vec3 w;out vec3 n;out vec4 c;out vec2 u;flat out float l;
void main(){w=aP;n=aN.xyz;c=aC;u=aU;l=aN.w<0.?aN.w*127.+256.:aN.w*127.;l=floor(l+.5);if(l==9.){float s=sin(uT*1.3+aP.x*.35+aP.z*.3)*.05+sin(uT*2.9+aP.x*1.7+aP.y)*.018;w.x+=s*max(0.,aP.y-1.)*.35;w.z+=s*.6*max(0.,aP.y-1.)*.3;}gl_Position=uVP*vec4(w,1.);}`;
const P={
 stat:prog(VS,SKY+LIT+NM+`uniform sampler2DArray uA,uN;in vec3 w;in vec3 n;in vec4 c;in vec2 u;flat in float l;out vec4 o;
void main(){vec4 t=texture(uA,vec3(u,l));bool lf=l==9.;if(lf&&t.a*(1.+max(0.,log2(max(length(dFdx(u)),length(dFdy(u)))*512.))*.22)<.42)discard;if(l==17.&&t.a<.4)discard;vec3 al=pow(t.rgb,vec3(2.2))*pow(c.rgb,vec3(2.2));vec3 N=normalize(n);if(!gl_FrontFacing&&!lf)N=-N;vec3 g=N;vec3 q=texture(uN,vec3(u,l)).rgb;vec2 tx=(q.rg*255.-128.)/127.;float ro=q.b;if(!lf)N=bump(N,w,u,tx,1.);
 float me=(l==6.||l==13.)?.55*(1.-ro)+.1:0.;if(l==14.&&ro<.3)me=.0;vec3 r=lit(al,N,g,w,c.a,ro,me,lf?.45:0.);
 if(l==14.&&ro<.3){float e=h1(floor(w.xz*.31)+floor(w.y*.4));r+=vec3(1.,.72,.36)*uNight*step(.52,e)*1.5*(.6+.4*c.a);}
 if(l>=22.)r+=al*uNight*1.1;o=vec4(fin(fog(r,w)),1.);}`),
 ground:prog(`in vec3 aP;uniform mat4 uVP;out vec3 w;void main(){w=aP;gl_Position=uVP*vec4(aP,1.);}`,SKY+LIT+NM+`uniform sampler2DArray uA,uN;uniform sampler2D uMask,uTint;uniform vec4 uGR;in vec3 w;out vec4 o;
void lay(float l,float s,float k,vec3 tn,inout vec3 al,inout vec2 nn,inout float ro){if(k<.01)return;vec2 u=w.xz*s;vec3 a=pow(texture(uA,vec3(u,l)).rgb,vec3(2.2));vec3 q=texture(uN,vec3(u,l)).rgb;al+=a*tn*k;nn+=(q.rg*255.-128.)/127.*k;ro+=q.b*k;}
void main(){vec2 g=(w.xz-uGR.xy)/uGR.zw;vec4 m=texture(uMask,g);m=smoothstep(.35,.65,m);vec3 ti=pow(texture(uTint,g).rgb,vec3(2.2));float ti0=1.;vec3 al=vec3(0);vec2 nn=vec2(0);float ro=0.;
 float gr=m.r,as=m.g*(1.-gr),di=m.b*(1.-gr)*(1.-as),pa=1.-gr-as-di;float big=vn(w.xz*.09)*.35+vn(w.xz*.6)*.15+.75;
 lay(2.,.42,pa,ti,al,nn,ro);lay(4.,.36,gr,vec3(.74,.70,.62)*big,al,nn,ro);lay(3.,.22,as,ti*2.2,al,nn,ro);lay(21.,.2,di,vec3(.9)*big,al,nn,ro);
 float ed=1.-.35*(1.-smoothstep(0.,.5,abs(texture(uMask,g).r-.5)*2.))*step(.02,texture(uMask,g).r);
 vec3 N=normalize(vec3(-nn.x*0.-0.,1.,0.)+vec3(nn.x,0.,nn.y)*.8);vec3 r=lit(al*ed,N,vec3(0,1,0),w,texture(uMask,g).a,ro,0.,0.);o=vec4(fin(fog(r,w)),1.);}`),
 skin:prog(`in vec3 aP;in vec4 aN;in vec4 aC;in vec2 aU;in vec4 aB;in vec4 aW;uniform mat4 uVP;uniform vec4 uBn[96];out vec3 w;out vec3 n;out vec3 b;out vec3 bn;out vec4 c;out vec2 u;flat out float l;
void main(){vec4 r0=vec4(0),r1=vec4(0),r2=vec4(0);for(int i=0;i<4;i++){int k=int(aB[i]+.5)*3;r0+=uBn[k]*aW[i];r1+=uBn[k+1]*aW[i];r2+=uBn[k+2]*aW[i];}vec4 p=vec4(aP,1.);w=vec3(dot(r0,p),dot(r1,p),dot(r2,p));n=vec3(dot(r0.xyz,aN.xyz),dot(r1.xyz,aN.xyz),dot(r2.xyz,aN.xyz));b=aP;bn=aN.xyz;c=aC;u=aU;l=floor(aN.w*127.+.5);gl_Position=uVP*vec4(w,1.);}`,
 SKY+LIT+NM+`uniform sampler2DArray uA,uN;uniform vec4 uFx;uniform vec3 uFxC;uniform float uHard;in vec3 w;in vec3 n;in vec3 b;in vec3 bn;in vec4 c;in vec2 u;flat in float l;out vec4 o;
void main(){vec3 N=normalize(n);if(!gl_FrontFacing)N=-N;vec3 g=N;vec3 al=pow(c.rgb,vec3(2.2));float ro=.55,me=0.,em=0.,ss=0.;float ao=c.a;
 if(uHard>.5){vec4 t=texture(uA,vec3(u,l));vec3 q=texture(uN,vec3(u,l)).rgb;al*=pow(t.rgb,vec3(2.2));ro=q.b;N=bump(N,w,u,(q.rg*255.-128.)/127.,1.);me=(l==6.||l==13.||l==18.)?.6:0.;if(l==0.){em=1.;}}
 else{float ly=0.,sc=5.;if(l==1.){ly=16.;sc=2.6;ro=.85;ss=.18;}else if(l==2.){ly=15.;sc=5.2;ro=.9;}else if(l==4.){ly=1.;sc=3.;ro=.42;}else if(l==6.){ly=7.;sc=2.;ro=.32;me=.75;}else if(l==5.)em=1.;else if(l==8.){ro=.06;if(u.x>.01){vec2 e=(u-.5)/.47;float d=length(e),an=atan(e.y,e.x),aw=fwidth(d)+.004;vec3 ir=al*(.62+.6*smoothstep(.15,-.45,e.y)+.16*sin(an*23.+sin(an*7.)*2.)*smoothstep(.28,.4,d));ir=mix(ir,al*.22,smoothstep(.49,.565,d));vec3 k=mix(ir,vec3(.93,.92,.90)*(1.-.18*smoothstep(.6,1.,d)),smoothstep(.565-aw,.565+aw,d));k=mix(vec3(.012),k,smoothstep(.285-aw,.285+aw,d));k=mix(k,vec3(1.),1.-smoothstep(.085,.085+aw*2.,length(e-vec2(.17,.24))));k=mix(k,vec3(.8,.9,1.),.5*(1.-smoothstep(.04,.04+aw*2.,length(e+vec2(.17,.2)))));al=k;}}else if(l==3.)ro=.45;
  if(l==7.){float a=texture(uA,vec3(u,17.)).a;if(a<.4)discard;em=.55;}
  else if(ly>0.){vec3 z=pow(abs(bn),vec3(4.));z/=z.x+z.y+z.z;vec3 a=texture(uA,vec3(b.zy*sc,ly)).rgb*z.x+texture(uA,vec3(b.xz*sc,ly)).rgb*z.y+texture(uA,vec3(b.xy*sc,ly)).rgb*z.z;al*=pow(a,vec3(2.2))*1.12;
   float h=a.g*(l==2.?.005:.012);vec3 dx=dFdx(w),dy=dFdy(w);vec3 r1=cross(dy,N),r2=cross(N,dx);float dt=dot(dx,r1);N=normalize(abs(dt)*N-sign(dt)*(dFdx(h)*r1+dFdy(h)*r2)*.8);}
  if(l==1.){float f=pow(1.-max(dot(N,normalize(uEye-w)),0.),2.5);al*=1.+f*.9;}}
 vec3 r=lit(al,N,g,w,ao,ro,me,ss);r+=al*em*uHard*2.4+al*em*(1.-uHard)*1.8;
 float f=pow(1.-max(dot(g,normalize(uEye-w)),0.),3.);r+=uFxC*(uFx.x*f*1.6+uFx.y);
 float dz=1.;if(uFx.z<1.){float k=h1(floor(b.xy*46.)+floor(b.z*37.)+floor(uT*7.)*.0);if(k>uFx.z)discard;r+=uFxC*smoothstep(uFx.z-.14,uFx.z,k)*2.;}
 o=vec4(fin(fog(r,w)),uFx.w);}`),
 shad:prog(`in vec3 aP;in vec4 aN;in vec2 aU;uniform mat4 uVP;out vec2 u;flat out float l;void main(){u=aU;l=floor(aN.w*127.+.5);gl_Position=uVP*vec4(aP,1.);}`,`uniform sampler2DArray uA;in vec2 u;flat in float l;void main(){if(l==9.&&texture(uA,vec3(u,9.)).a<.42)discard;}`),
 shsk:prog(`in vec3 aP;in vec4 aB;in vec4 aW;uniform mat4 uVP;uniform vec4 uBn[96];void main(){vec4 p=vec4(aP,1.);vec3 w=vec3(0);for(int i=0;i<4;i++){int k=int(aB[i]+.5)*3;w+=vec3(dot(uBn[k],p),dot(uBn[k+1],p),dot(uBn[k+2],p))*aW[i];}gl_Position=uVP*vec4(w,1.);}`,`void main(){}`),
 sky:prog(`in vec3 aP;out vec2 q;void main(){q=aP.xy;gl_Position=vec4(aP.xy,.99999,1.);}`,SKY+`uniform mat4 uIV;in vec2 q;out vec4 o;
float ridge(float a,float s){float h=0.,k=.5;vec2 p=vec2(a*s,s*3.7);for(int i=0;i<5;i++){h+=k*(1.-abs(vn(p)*2.-1.));p*=2.03;k*=.5;}return h;}
void main(){vec4 f=uIV*vec4(q,1.,1.);vec4 e=uIV*vec4(q,-1.,1.);vec3 d=normalize(f.xyz/f.w-e.xyz/e.w);vec3 c=skyBase(d);
 float s=dot(d,uSun);c+=uSunC*smoothstep(.99955,.9998,s)*6.;
 if(d.y>0.){vec2 p=d.xz/(d.y+.12)*1.1+uT*.004;float a=vn(p)*.5+vn(p*2.1+3.)*.28+vn(p*4.3)*.14+vn(p*9.)*.08;float k=smoothstep(.50,.82,a)*smoothstep(.02,.22,d.y);vec3 cl=mix(uHor*1.05,uSunC*.55+uHor*.5,smoothstep(.45,.8,vn(p*1.3+uSun.xz)))+uSunC*pow(max(s,0.),20.)*.4;c=mix(c,cl,k*.72);
  float st=step(.9975,h1(floor(d.xz/(d.y+.3)*170.)));c+=st*uNight*.8*(1.-k);}
 // cordillera de los Andes al oriente (+x) y cerros de la costa al poniente
 float az=atan(d.z,d.x);float ea=smoothstep(1.9,.5,abs(az));float m1=.035+ea*(.055+.13*ridge(az+4.,3.1));float m2=.02+.05*ridge(az+9.,4.3)*(.5+.5*ea);
 float px=fwidth(d.y);float a1=smoothstep(px,-px,d.y-m1),a2=smoothstep(px,-px,d.y-m2);float rk=ridge(az*2.7+d.y*3.,9.);vec3 mt=mix(uHor*.62,uZen*.5+uHor*.2,.45)*(.75+.5*rk);float sn=smoothstep(.085,.135,d.y+rk*.03-.012)*ea;mt=mix(mt,(uSunC*.42+uHor*.55)*(.62+.5*rk),sn);mt=mix(mt,uHor,.34);c=mix(c,mt,a1*step(-.02,d.y));
 vec3 mb=mix(uHor*.55,vec3(.10,.16,.11)*(uSunC*.4+.3),.5);c=mix(c,mix(mb,uHor,.3),a2*step(-.05,d.y));
 o=vec4(fin(c),1.);}`),
 // transparencias: muros digitales, portal, avisos en el suelo, destellos
 fx:prog(`in vec3 aP;in vec4 aC;in vec2 aU;uniform mat4 uVP;out vec4 c;out vec2 u;out vec3 w;void main(){c=aC;u=aU;w=aP;gl_Position=uVP*vec4(aP,1.);}`,SKY+`uniform float uK;uniform sampler2DArray uA;in vec4 c;in vec2 u;in vec3 w;out vec4 o;
void main(){float a=c.a;vec3 k=c.rgb;int m=int(uK+.5);
 if(m==0){float r=length(u*2.-1.);a*=pow(max(0.,1.-r),2.2);}                                  // brillo
 else if(m==1){vec2 g=abs(fract(w.xy*vec2(.5)+w.zx*vec2(.5,0.))-.5);float ln=smoothstep(.455,.5,max(g.x,g.y));float sc=.5+.5*sin(w.y*9.-uT*3.);float nn=vn(vec2(w.x+w.z,w.y)*1.4+uT*.4);a*=(ln*.95+.14*sc+.38*smoothstep(.55,.8,nn))*smoothstep(1.,.25,u.y)*(.75+.25*sin(uT*1.7+w.x));} // muro
 else if(m==2){vec2 p=u*2.-1.;float r=length(p);if(r>1.)discard;float t=atan(p.y,p.x);float s=vn(vec2(t*1.6+r*5.-uT*1.6,r*3.-uT*.8))*.6+vn(vec2(t*3.-r*8.+uT,r*6.))*.4;k=mix(k*.35,k*1.6+.25,smoothstep(.35,.75,s))+smoothstep(.25,0.,r)*vec3(.8,1.,1.);a*=smoothstep(1.,.9,r);} // vórtice
 else if(m==3){float r=length(u*2.-1.);if(r>1.)discard;a*=.28+.75*smoothstep(.93,.97,r)+.25*sin(r*26.-uT*9.);}   // círculo de aviso
 else if(m==4){vec2 p=u*2.-1.;float r=length(p),t=atan(p.y,p.x);float v=0.;for(int i=0;i<3;i++){float q=.35+float(i)*.28;v+=smoothstep(.075,.03,abs(r-q));}a*=v*smoothstep(.95,.7,abs(t));}  // ondas wifi
 else if(m==5){a*=texture(uA,vec3(u,17.)).a;}
 else if(m==6){float r=length(u*2.-1.);a*=smoothstep(.08,.0,abs(r-.9));}                         // anillo
 else if(m==7){a*=smoothstep(0.,.3,u.x)*smoothstep(1.,.7,u.x)*(.7+.3*sin(u.y*40.-uT*20.));}       // rayo
 else if(m==8){float r=length(u*2.-1.);a*=smoothstep(1.,.0,r)*(.6+.4*vn(w.xz*3.+uT));}
 o=vec4(k*a,m==8?a:a*.0);}`)};
/* texturas */
const texArr=gl.createTexture(),nrmArr=gl.createTexture();
function loadArr(t,src,ex){return new Promise((ok,no)=>{const im=new Image();im.onload=()=>{const S=TEX.S,n=TEX.n+4,c=document.createElement('canvas');c.width=c.height=S;const g=c.getContext('2d',{willReadFrequently:true});gl.bindTexture(gl.TEXTURE_2D_ARRAY,t);gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL,false);gl.texStorage3D(gl.TEXTURE_2D_ARRAY,10,gl.RGBA8,S,S,n);
  for(let k=0;k<TEX.n;k++){g.clearRect(0,0,S,S);g.drawImage(im,k%TEX.cols*S,(k/TEX.cols|0)*S,S,S,0,0,S,S);gl.texSubImage3D(gl.TEXTURE_2D_ARRAY,0,0,0,k,S,S,1,gl.RGBA,gl.UNSIGNED_BYTE,c)}
  for(let k=0;k<4;k++)gl.texSubImage3D(gl.TEXTURE_2D_ARRAY,0,0,0,TEX.n+k,S,S,1,gl.RGBA,gl.UNSIGNED_BYTE,ex(k,S));gl.generateMipmap(gl.TEXTURE_2D_ARRAY);
  gl.texParameteri(gl.TEXTURE_2D_ARRAY,gl.TEXTURE_MIN_FILTER,gl.LINEAR_MIPMAP_LINEAR);const e=gl.getExtension('EXT_texture_filter_anisotropic');if(e)gl.texParameterf(gl.TEXTURE_2D_ARRAY,e.TEXTURE_MAX_ANISOTROPY_EXT,4);ok()};im.onerror=()=>no(Error('textura'));im.src=src})}
R.init=async signs=>{await loadArr(texArr,TEX.color,signs);await loadArr(nrmArr,TEX.normal,(k,S)=>{const c=document.createElement('canvas');c.width=c.height=S;const g=c.getContext('2d');g.fillStyle='rgb(128,128,110)';g.fillRect(0,0,S,S);return c})};
R.tex2=(cnv,mip=true)=>{const t=gl.createTexture();gl.bindTexture(gl.TEXTURE_2D,t);gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA,gl.RGBA,gl.UNSIGNED_BYTE,cnv);if(mip)gl.generateMipmap(gl.TEXTURE_2D);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_MIN_FILTER,mip?gl.LINEAR_MIPMAP_LINEAR:gl.LINEAR);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_WRAP_S,gl.CLAMP_TO_EDGE);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_WRAP_T,gl.CLAMP_TO_EDGE);return t};
/* mallas */
R.mesh=(g,dyn)=>{const a=gl.createVertexArray(),b=gl.createBuffer(),e=gl.createBuffer();gl.bindVertexArray(a);gl.bindBuffer(gl.ARRAY_BUFFER,b);gl.bufferData(gl.ARRAY_BUFFER,g.v,dyn?gl.DYNAMIC_DRAW:gl.STATIC_DRAW);gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER,e);gl.bufferData(gl.ELEMENT_ARRAY_BUFFER,g.i,dyn?gl.DYNAMIC_DRAW:gl.STATIC_DRAW);
  [[3,gl.FLOAT,false,0],[4,gl.BYTE,true,12],[4,gl.UNSIGNED_BYTE,true,16],[2,gl.FLOAT,false,20],[4,gl.UNSIGNED_BYTE,false,28],[4,gl.UNSIGNED_BYTE,true,32]].forEach((q,i)=>{gl.enableVertexAttribArray(i);gl.vertexAttribPointer(i,q[0],q[1],q[2],36,q[3])});gl.bindVertexArray(null);return{a,b,e,n:g.i.length,lo:g.lo,hi:g.hi}};
const tri=R.mesh({v:new Float32Array(27).map((_,i)=>[-1,-1,0,3,-1,0,-1,3,0][[0,1,2,9,10,11,18,19,20].indexOf(i)]||0).buffer,i:new Uint32Array([0,1,2])});
/* sombras */
let shT,shF,shN=0;function shInit(n){if(n===shN)return;shN=n;if(shT){gl.deleteTexture(shT);gl.deleteFramebuffer(shF)}shT=gl.createTexture();gl.bindTexture(gl.TEXTURE_2D,shT);gl.texStorage2D(gl.TEXTURE_2D,1,gl.DEPTH_COMPONENT24,n,n);for(const[a,b]of[[gl.TEXTURE_MIN_FILTER,gl.LINEAR],[gl.TEXTURE_MAG_FILTER,gl.LINEAR],[gl.TEXTURE_WRAP_S,gl.CLAMP_TO_EDGE],[gl.TEXTURE_WRAP_T,gl.CLAMP_TO_EDGE],[gl.TEXTURE_COMPARE_MODE,gl.COMPARE_REF_TO_TEXTURE],[gl.TEXTURE_COMPARE_FUNC,gl.LEQUAL]])gl.texParameteri(gl.TEXTURE_2D,a,b);
  shF=gl.createFramebuffer();gl.bindFramebuffer(gl.FRAMEBUFFER,shF);gl.framebufferTexture2D(gl.FRAMEBUFFER,gl.DEPTH_ATTACHMENT,gl.TEXTURE_2D,shT,0);gl.drawBuffers([gl.NONE]);gl.readBuffer(gl.NONE);gl.bindFramebuffer(gl.FRAMEBUFFER,null)}
/* efectos por lotes: un búfer dinámico por tipo */
const FXN=9,FXB=[];for(let i=0;i<FXN;i++)FXB.push({p:[],i:[]});
const fxm=R.mesh({v:new ArrayBuffer(36*4),i:new Uint32Array(6)},true);let fxCap=0;
R.fxQuad=(k,a,b,c,d,col,al,uv=[[0,1],[1,1],[1,0],[0,0]])=>{const B=FXB[k],n=B.p.length;[a,b,c,d].forEach((p,j)=>B.p.push([p,col,al,uv[j]]));B.i.push(n,n+1,n+2,n,n+2,n+3)};
R.right=[1,0,0];R.up=[0,1,0];R.eye=[0,2,0];R.fxClear=()=>{for(const b of FXB){b.p.length=0;b.i.length=0}};
R.sprite=(k,p,s,col,al=1,r=0,sy=s)=>{const X=R.right,Y=R.up,c=Math.cos(r),d=Math.sin(r),ax=[],ay=[];for(let j=0;j<3;j++){ax[j]=(X[j]*c+Y[j]*d)*s*.5;ay[j]=(Y[j]*c-X[j]*d)*sy*.5}R.fxQuad(k,[p[0]-ax[0]-ay[0],p[1]-ax[1]-ay[1],p[2]-ax[2]-ay[2]],[p[0]+ax[0]-ay[0],p[1]+ax[1]-ay[1],p[2]+ax[2]-ay[2]],[p[0]+ax[0]+ay[0],p[1]+ax[1]+ay[1],p[2]+ax[2]+ay[2]],[p[0]-ax[0]+ay[0],p[1]-ax[1]+ay[1],p[2]-ax[2]+ay[2]],col,al)};
R.flat=(k,x,y,z,r,col,al,rot=0)=>{const c=Math.cos(rot)*r,s=Math.sin(rot)*r;R.fxQuad(k,[x-c+s,y,z+c+s],[x+c+s,y,z+c-s],[x+c-s,y,z-c-s],[x-c-s,y,z-c+s],col,al)};
function fxDraw(){gl.useProgram(P.fx.p);env(P.fx);gl.uniformMatrix4fv(P.fx.u.uVP,false,R.vp);gl.enable(gl.BLEND);gl.blendFunc(gl.ONE,gl.ONE_MINUS_SRC_ALPHA);gl.depthMask(false);gl.disable(gl.CULL_FACE);gl.enable(gl.POLYGON_OFFSET_FILL);gl.polygonOffset(-2,-4);
  for(let k=0;k<FXN;k++){const B=FXB[k];if(!B.i.length)continue;const n=B.p.length,buf=new ArrayBuffer(n*36),f=new Float32Array(buf),b=new Uint8Array(buf);for(let q=0;q<n;q++){const[p,c,a,u]=B.p[q];f[q*9]=p[0];f[q*9+1]=p[1];f[q*9+2]=p[2];for(let j=0;j<3;j++)b[q*36+16+j]=clamp(c[j],0,1)*255;b[q*36+19]=clamp(a,0,1)*255;f[q*9+5]=u[0];f[q*9+6]=u[1]}
    gl.bindVertexArray(fxm.a);gl.bindBuffer(gl.ARRAY_BUFFER,fxm.b);gl.bufferData(gl.ARRAY_BUFFER,buf,gl.DYNAMIC_DRAW);gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER,fxm.e);gl.bufferData(gl.ELEMENT_ARRAY_BUFFER,new Uint32Array(B.i),gl.DYNAMIC_DRAW);gl.uniform1f(P.fx.u.uK,k);gl.drawElements(gl.TRIANGLES,B.i.length,gl.UNSIGNED_INT,0);B.p.length=0;B.i.length=0}
  gl.depthMask(true);gl.disable(gl.BLEND);gl.disable(gl.POLYGON_OFFSET_FILL);gl.enable(gl.CULL_FACE)}
/* cielo y hora del día: t 0..1 (0 mañana, .5 tarde, .8 atardecer, 1 noche) */
const KEY=[[0,[.62,.50,-.45],[2.6,2.1,1.5],[.20,.42,.80],[.78,.84,.88],0,1.0],[.4,[.34,.86,-.36],[2.75,2.5,2.1],[.17,.40,.82],[.66,.80,.93],0,1.0],[.68,[-.70,.42,-.38],[2.7,1.95,1.25],[.21,.38,.72],[.92,.76,.58],.05,1.05],[.82,[-.88,.20,-.34],[2.1,1.25,.78],[.20,.26,.50],[.88,.60,.46],.5,1.15],[1,[-.35,.62,-.5],[.52,.66,1.0],[.045,.075,.18],[.11,.16,.29],1,2.0]];
R.day=.42;R.env={};R.cave=0;
function sky(){const t=R.day;let i=0;while(i<KEY.length-2&&t>KEY[i+1][0])i++;const a=KEY[i],b=KEY[i+1],k=BX.ss(0,1,(t-a[0])/(b[0]-a[0])),mx=(p,q)=>p.map((v,j)=>lerp(v,q[j],k)),E=R.env;E.sun=V.norm(mx(a[1],b[1]));E.sc=mx(a[2],b[2]);E.zen=mx(a[3],b[3]);E.hor=mx(a[4],b[4]);E.night=lerp(a[5],b[5],k);E.amb=lerp(a[6],b[6],k);E.gnd=E.hor.map((v,j)=>v*[.36,.33,.29][j]);E.fog=.0030;
  if(R.cave){E.sc=[0,0,0];E.zen=[.035,.06,.085];E.hor=[.045,.075,.10];E.gnd=[.05,.05,.06];E.amb=2.1;E.night=1;E.fog=.022}}
function env(p){const u=p.u,E=R.env;gl.uniform3fv(u.uSun,E.sun);gl.uniform3fv(u.uSunC,E.sc);gl.uniform3fv(u.uZen,E.zen);gl.uniform3fv(u.uHor,E.hor);gl.uniform3fv(u.uGnd,E.gnd);gl.uniform1f(u.uT,R.time);gl.uniform1f(u.uNight,E.night);if(u.uEye){gl.uniform3fv(u.uEye,R.eye);gl.uniform3fv(u.uAmb,[E.amb,E.amb,E.amb]);gl.uniform1f(u.uFog,E.fog);gl.uniformMatrix4fv(u.uShM,false,R.shM);gl.uniform1f(u.uShOn,R.cave?0:1);gl.uniform1i(u.uSh,2);gl.uniform4fv(u.uLP,LP);gl.uniform3fv(u.uLC,LC)}
  if(u.uA)gl.uniform1i(u.uA,0);if(u.uN)gl.uniform1i(u.uN,1)}
const LP=new Float32Array(24),LC=new Float32Array(18);
function lights(c){const E=R.env,a=[];for(const l of R.lights){const k=l.day?1:E.night;if(k<.03)continue;const d=Math.hypot(l.p[0]-c[0],l.p[2]-c[2]);if(d<48)a.push([d-(l.pri||0),l,k])}a.sort((x,y)=>x[0]-y[0]);LP.fill(0);LC.fill(0);for(let i=0;i<6;i++){LP[i*4+3]=.001;if(a[i]){const[d,l,k]=a[i],f=k*clamp((48-d)/10,0,1);LP.set([...l.p,l.r],i*4);LC.set(l.c.map(v=>v*f),i*3)}}}
R.upd=(m,g)=>{gl.bindVertexArray(m.a);gl.bindBuffer(gl.ARRAY_BUFFER,m.b);gl.bufferData(gl.ARRAY_BUFFER,g.v,gl.DYNAMIC_DRAW);gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER,m.e);gl.bufferData(gl.ELEMENT_ARRAY_BUFFER,g.i,gl.DYNAMIC_DRAW);m.n=g.i.length;m.lo=g.lo;m.hi=g.hi;gl.bindVertexArray(null)};
R.stat=[];R.ground=null;R.skins=[];
const planes=vp=>{const r=[];for(const[i,s]of[[0,1],[0,-1],[1,1],[1,-1],[2,1],[2,-1]])r.push([vp[3]+s*vp[i],vp[7]+s*vp[4+i],vp[11]+s*vp[8+i],vp[15]+s*vp[12+i]]);return r};
const inside=(pl,lo,hi)=>{for(const p of pl)if(p[0]*(p[0]>0?hi[0]:lo[0])+p[1]*(p[1]>0?hi[1]:lo[1])+p[2]*(p[2]>0?hi[2]:lo[2])+p[3]<0)return false;return true};
R.size=()=>{const s=BX.stage||{w:innerWidth,h:innerHeight},d=Math.min(devicePixelRatio||1,2)*R.q.scale,w=Math.round(s.w*d),h=Math.round(s.h*d);if(cv.width!==w||cv.height!==h){cv.width=w;cv.height=h}};
let fr=0;R.shM=M.id();R.stats={};
R.frame=(eye,at,fov,focus)=>{sky();R.eye=eye;fr++;const asp=cv.width/cv.height,pr=M.persp(fov,asp,.12,900),vw=M.look(eye,at);R.vp=M.mul(pr,vw);R.right=[vw[0],vw[4],vw[8]];R.up=[vw[1],vw[5],vw[9]];lights(focus);
  gl.activeTexture(gl.TEXTURE0);gl.bindTexture(gl.TEXTURE_2D_ARRAY,texArr);gl.activeTexture(gl.TEXTURE1);gl.bindTexture(gl.TEXTURE_2D_ARRAY,nrmArr);gl.enable(gl.DEPTH_TEST);gl.enable(gl.CULL_FACE);
  let tr=0,dc=0;
  if(!R.cave&&(fr%(R.q.skip||1)===0||shN!==R.q.shadow)){gl.activeTexture(gl.TEXTURE2);shInit(R.q.shadow);const sz=R.q.shadow>1500?34:26,E=R.env,fd=V.norm([at[0]-eye[0],0,at[2]-eye[2]]),c=[focus[0]+fd[0]*sz*.55,0,focus[2]+fd[2]*sz*.55];const base=M.look([0,0,0].map((v,j)=>E.sun[j]*100),[0,0,0],[0,1,.01]);let q=M.pt(base,c);const tx=sz*2/shN;q=[Math.round(q[0]/tx)*tx,Math.round(q[1]/tx)*tx,q[2]];
    const svp=M.mul(M.ortho(q[0]-sz,q[0]+sz,q[1]-sz,q[1]+sz,-q[2]-110,-q[2]+90),base);R.shM=svp;gl.bindFramebuffer(gl.FRAMEBUFFER,shF);gl.viewport(0,0,shN,shN);gl.clear(gl.DEPTH_BUFFER_BIT);gl.enable(gl.POLYGON_OFFSET_FILL);gl.polygonOffset(1.6,3);gl.disable(gl.CULL_FACE);gl.bindTexture(gl.TEXTURE_2D,null);
    const pl=planes(svp);gl.useProgram(P.shad.p);gl.uniform1i(P.shad.u.uA,0);gl.uniformMatrix4fv(P.shad.u.uVP,false,svp);for(const m of R.stat)if(!m.cave&&!m.nosh&&inside(pl,m.lo,m.hi)){gl.bindVertexArray(m.a);gl.drawElements(gl.TRIANGLES,m.n,gl.UNSIGNED_INT,0);tr+=m.n/3;dc++}
    gl.useProgram(P.shsk.p);gl.uniformMatrix4fv(P.shsk.u.uVP,false,svp);for(const s of R.skins)if(!s.nosh&&!s.hide&&s.fx[2]>=1&&Math.hypot(s.x-focus[0],s.z-focus[2])<30){gl.uniform4fv(P.shsk.u.uBn,s.bn);gl.bindVertexArray(s.m.a);gl.drawElements(gl.TRIANGLES,s.m.n,gl.UNSIGNED_INT,0);tr+=s.m.n/3;dc++}
    gl.disable(gl.POLYGON_OFFSET_FILL);gl.bindFramebuffer(gl.FRAMEBUFFER,null);gl.bindTexture(gl.TEXTURE_2D,shT);gl.enable(gl.CULL_FACE)}else{gl.activeTexture(gl.TEXTURE2);shInit(R.q.shadow);gl.bindTexture(gl.TEXTURE_2D,shT)}
  gl.viewport(0,0,cv.width,cv.height);gl.clearColor(0,0,0,1);gl.clear(gl.DEPTH_BUFFER_BIT|gl.COLOR_BUFFER_BIT);
  const pl=planes(R.vp);
  // personajes primero, luego mundo, cielo al final
  gl.useProgram(P.skin.p);env(P.skin);gl.uniformMatrix4fv(P.skin.u.uVP,false,R.vp);const late=[];
  const dr=s=>{if(s.hide||!inside(pl,[s.x-s.r,s.y-1,s.z-s.r],[s.x+s.r,s.y+s.r*2.2,s.z+s.r]))return;gl.uniform4fv(P.skin.u.uBn,s.bn);gl.uniform4fv(P.skin.u.uFx,s.fx);gl.uniform3fv(P.skin.u.uFxC,s.fxc);gl.uniform1f(P.skin.u.uHard,s.hard?1:0);gl.bindVertexArray(s.m.a);gl.drawElements(gl.TRIANGLES,s.m.n,gl.UNSIGNED_INT,0);tr+=s.m.n/3;dc++};
  gl.disable(gl.CULL_FACE);for(const s of R.skins)s.fx[3]<1?late.push(s):dr(s);gl.enable(gl.CULL_FACE);
  gl.useProgram(P.stat.p);env(P.stat);gl.uniformMatrix4fv(P.stat.u.uVP,false,R.vp);let cull=true;
  for(const m of R.stat){if(!!m.cave!==!!R.cave||!inside(pl,m.lo,m.hi))continue;if(m.far){const dx=Math.max(m.lo[0]-eye[0],0,eye[0]-m.hi[0]),dz=Math.max(m.lo[2]-eye[2],0,eye[2]-m.hi[2]);if(dx*dx+dz*dz>m.far*m.far)continue}if(!!m.two===cull){cull=!m.two;cull?gl.enable(gl.CULL_FACE):gl.disable(gl.CULL_FACE)}gl.bindVertexArray(m.a);gl.drawElements(gl.TRIANGLES,m.n,gl.UNSIGNED_INT,0);tr+=m.n/3;dc++}gl.enable(gl.CULL_FACE);
  if(R.ground&&!R.cave){gl.useProgram(P.ground.p);env(P.ground);const u=P.ground.u;gl.uniformMatrix4fv(u.uVP,false,R.vp);gl.activeTexture(gl.TEXTURE3);gl.bindTexture(gl.TEXTURE_2D,R.ground.mask);gl.activeTexture(gl.TEXTURE4);gl.bindTexture(gl.TEXTURE_2D,R.ground.tint);gl.uniform1i(u.uMask,3);gl.uniform1i(u.uTint,4);gl.uniform4fv(u.uGR,R.ground.r);gl.bindVertexArray(R.ground.m.a);gl.drawElements(gl.TRIANGLES,R.ground.m.n,gl.UNSIGNED_INT,0);dc++}
  if(!R.cave){gl.useProgram(P.sky.p);env(P.sky);gl.uniformMatrix4fv(P.sky.u.uIV,false,M.inv(R.vp));gl.depthFunc(gl.LEQUAL);gl.bindVertexArray(tri.a);gl.drawElements(gl.TRIANGLES,3,gl.UNSIGNED_INT,0);gl.depthFunc(gl.LESS)}
  if(late.length){gl.useProgram(P.skin.p);gl.enable(gl.BLEND);gl.blendFunc(gl.SRC_ALPHA,gl.ONE_MINUS_SRC_ALPHA);late.forEach(dr);gl.disable(gl.BLEND)}
  fxDraw();gl.bindVertexArray(null);R.stats={tr:tr|0,dc}};
}
