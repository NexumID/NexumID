# Texturas propias generadas por codigo: color + altura -> normal. Capas de 512 px que se repiten.
import numpy as np,cv2,base64,json
S=512;R=np.random.default_rng(11)
def nz(f,oct=5,seed=0,p=.5,ay=1):
    r=np.random.default_rng(seed);o=np.zeros((S,S),np.float32);a=1;t=0
    for i in range(oct):
        n=int(f*2**i);n=min(n,S);m=int(max(1,min(S,n*ay)));g=r.normal(size=(m,n)).astype(np.float32);g=np.pad(g,2,mode='wrap')
        q=cv2.resize(g,(int(S*(n+4)/n),int(S*(m+4)/m)),interpolation=cv2.INTER_CUBIC);x=int(2*S/n);y=int(2*S/m);o+=a*q[y:y+S,x:x+S];t+=a*a;a*=p
    return o/np.sqrt(t)
Y,X=np.mgrid[0:S,0:S].astype(np.float32)/S
hx=lambda h:np.array([int(h[i:i+2],16) for i in(1,3,5)],np.float32)/255
def mix(a,b,k):k=k[...,None] if np.ndim(k)==2 else k;return a*(1-k)+b*k
sm=lambda a,b,x:np.clip((x-a)/(b-a),0,1)**2*(3-2*np.clip((x-a)/(b-a),0,1))
L=[];NAMES=[]
def add(name,c,h,st,rough,a=None):
    gx=(np.roll(h,-1,1)-np.roll(h,1,1))*st;gy=(np.roll(h,-1,0)-np.roll(h,1,0))*st
    l=np.sqrt(gx*gx+gy*gy+1);n=np.dstack([-gx/l,-gy/l,np.broadcast_to(rough,(S,S))])  # rg normal, b aspereza
    L.append((np.dstack([c.clip(0,1),a if a is not None else np.ones((S,S))]).astype(np.float32),n));NAMES.append(name)
g=np.ones((S,S,3),np.float32)
def bricks(nx,ny,gap,off=.5):
    r=np.floor(Y*ny);x=(X*nx+off*(r%2))%nx;fx=x%1;fy=(Y*ny)%1;id_=(np.floor(x)*7.13+r*3.77)
    e=np.minimum(np.minimum(fx,1-fx)/nx,np.minimum(fy,1-fy)/ny);return sm(gap*.3,gap,e),np.sin(id_*12.9898)*43758.5453%1
# 0 blanco: solo color de vertice
add('plain',g*.96,nz(8,5,1)*.0,1,.6)
# 1 estuco pintado
n=nz(6,6,2);m=nz(60,3,3);add('stucco',g*(.9+.035*n+.03*m)[...,None],m*.5+n*.3,.35,.9)
# 2 baldosa de la plaza (ocre rosado con junta)
k,i=bricks(4,4,.006,0);n=nz(20,5,4);c=mix(g*.55,g*(.86+.10*(i-.5)+.05*n)[...,None],k);add('tile',c,k*2+n*.12,.9,.72)
# 3 asfalto
n=nz(90,3,5);m=nz(4,4,6);add('asphalt',g*(.32+.05*n+.035*m)[...,None]*np.array([1,1,1.03]),n*.6,.8,.95)
# 4 pasto
n=nz(120,2,7,ay=.35);m=nz(5,5,8);b=nz(60,3,9);c=mix(mix(np.ones(3)*hx('#3f5f22'),hx('#7c9440'),sm(-.8,1.5,n+b*.5)),hx('#9a9a55'),sm(.8,2.2,m)*.5);add('grass',c*(1+.1*b)[...,None],n+b,.7,.95)
# 5 teja colonial
u=(X*10)%1;r=np.floor(Y*8);v=(Y*8)%1;id_=np.sin((np.floor(X*10)*5.1+r*9.7)*78.233)*43758.5%1;h=np.sqrt(np.clip(1-(2*u-1)**2,0,1));n=nz(18,5,10)
c=mix(np.ones(3)*hx('#a9583a'),hx('#c98a62'),id_*.7+.15*n);c=c*(.45+.6*h)[...,None]*(1-.45*sm(.12,0,v))[...,None];add('roof',c,h*5-v*2,.55,.85)
# 6 metal oxidado
n=nz(5,6,12);m=nz(40,4,13);k=sm(-.2,.9,n+.4*m);c=mix(g*(.62+.05*m)[...,None],mix(np.ones(3)*hx('#8a4a26'),hx('#4a2716'),sm(-1,1,m)),k);add('rust',c,-k*.8+m*.3,.8,np.clip(.45+.45*k,0,1))
# 7 hormigon
n=nz(4,6,14);m=nz(70,3,15);j=np.minimum(np.abs((X*2)%1-.5),np.abs((Y*2)%1-.5));c=g*(.72+.055*n+.03*m)[...,None]*(.8+.2*sm(0,.012,.5-np.maximum(np.abs((X*1)%1-.5),np.abs((Y*1)%1-.5))))[...,None];add('concrete',c,m*.4+n*.3,.4,.9)
# 8 corteza
n=nz(26,5,16,ay=.22);m=nz(9,4,17);c=mix(np.ones(3)*hx('#4b3a2c'),hx('#8b7560'),sm(-1.1,1.3,n+.3*m));add('bark',c,n*2,.8,.95)
# 9 hojas (con recorte)
im=np.zeros((S,S,3),np.float32);al=np.zeros((S,S),np.float32);hh=np.zeros((S,S),np.float32);r=np.random.default_rng(18)
for q in range(420):
    a=r.uniform(0,6.28);d=S*.47*np.sqrt(r.uniform());cx,cy=S/2+np.cos(a)*d*.93,S/2+np.sin(a)*d*.93;l=r.uniform(20,36);an=a+r.normal(0,.8);w=l*.42
    t=np.linspace(0,np.pi,9);e=np.stack([np.r_[np.cos(t),np.cos(t[::-1])]*l*.5,np.r_[np.sin(t),-np.sin(t[::-1])]*w*.5*1],1);rr=np.array([[np.cos(an),-np.sin(an)],[np.sin(an),np.cos(an)]]);pt=(e@rr.T+[cx,cy]).astype(np.int32)
    v=r.uniform(.62,1.15);col=(hx('#5c7f35') if r.uniform()<.75 else hx('#86a04a'))*v;cv2.fillPoly(im,[pt],col.tolist(),cv2.LINE_AA);cv2.fillPoly(al,[pt],1.,cv2.LINE_AA);cv2.fillPoly(hh,[pt],float(q%9)/3)
    p0=(np.array([-l*.5,0])@rr.T+[cx,cy]).astype(int);p1=(np.array([l*.5,0])@rr.T+[cx,cy]).astype(int);cv2.line(im,tuple(map(int,p0)),tuple(map(int,p1)),(col*1.25).tolist(),1,cv2.LINE_AA)
bg=cv2.blur(im,(61,61))/np.maximum(cv2.blur(al,(61,61)),.02)[...,None];im=np.where(al[...,None]>.4,im,np.where(cv2.blur(al,(61,61))[...,None]>.02,bg,hx('#55753a')));add('leaf',im,hh,.5,.7,al)
# 10 piedra tallada
k,i=bricks(3,5,.007);n=nz(12,5,19);m=nz(60,3,20);c=mix(g*.42,g*(.72+.14*(i-.5)+.06*n+.03*m)[...,None],k);add('stone',c,k*2.4+n*.5+m*.2,.8,.88)
# 11 madera
pl=np.floor(X*6);fx=(X*6)%1;n=nz(34,5,21,ay=.06);id_=np.sin(pl*91.7)*4375.5%1;e=sm(0,.03,np.minimum(fx,1-fx));c=mix(np.ones(3)*hx('#5a3a22'),hx('#9a6a42'),sm(-1.3,1.4,n)*.8+.2*id_)*(.35+.65*e)[...,None];add('wood',c,e*2+n*.5,.6,.75)
# 12 adoquin / piedra huevillo
k,i=bricks(8,8,.008,.5);n=nz(26,4,22);c=mix(np.ones(3)*hx('#4b4742'),hx('#8f8a82')*(1),k)*(.8+.25*i+.05*n)[...,None];add('cobble',c,k*3+n*.3,.9,.85)
# 13 plancha acanalada
u=np.sin(X*2*np.pi*16);n=nz(5,5,23);c=g*(.72+.13*u+.05*n)[...,None];add('corru',c,u*1.6,.7,.5)
# 14 vidrio de ventana con marco y cortina
fr=np.minimum(np.minimum(X,1-X),np.minimum(Y,1-Y));mu=np.minimum(np.abs(X-.5),np.abs(Y-.36)*1.);k=sm(.045,.052,fr)*sm(.016,.022,mu)
n=nz(3,4,24);gl=mix(np.ones(3)*hx('#16242f'),hx('#4d6b7d'),np.clip(1-Y*1.05+.16*n,0,1));cu=sm(.15,.5,np.abs(X-.5)*2)*(.5+.5*np.sin(X*160))*.35;gl=mix(gl,hx('#c9c2b0'),cu*.6)
c=mix(g*.92,gl,k);add('window',c,-k*2,.6,np.where(k>.5,.08,.6),1-.0*k)
# 15 tela
u=np.sin(X*2*np.pi*64)*np.sin(Y*2*np.pi*64);w=np.sin((X+Y)*2*np.pi*64);n=nz(8,5,25);add('cloth',g*(.9+.05*u+.05*w+.03*n)[...,None],u+w*.6,.35,.92)
# 16 pelaje
n=nz(150,2,26,ay=.2);m=nz(48,3,27,ay=.3);add('fur',g*(.9+.085*n+.05*m)[...,None],n+m,.6,.9)
# 17 calco wifi (alfa)
im=np.zeros((S*2,S*2),np.uint8);c=(S,int(S*1.66));cv2.circle(im,c,82,255,-1,cv2.LINE_AA)
for q in(290,540,790):cv2.ellipse(im,c,(q,q),0,226,314,255,112,cv2.LINE_AA)
a=cv2.resize(im,(S,S),interpolation=cv2.INTER_AREA)/255.;add('wifi',g,a*2,.5,.4,a)
# 18 panel tecnologico
k,i=bricks(3,3,.006,0);n=nz(8,5,28);ln=np.minimum(np.abs((X*3)%1-.5),1);t=((np.abs((Y*3)%1-.82)<.02)&(np.abs((X*3)%1-.5)<.3)).astype(np.float32);c=mix(np.ones(3)*.12,np.ones(3)*(.3),k)*(1+.1*n+.25*(i-.5))[...,None];add('tech',c,k*2-t*2,.8,.38)
# 19 franjas de peligro
u=((X+Y)*4)%1;n=nz(8,5,29);k=sm(.46,.5,u)*sm(1,.96,u);c=mix(np.ones(3)*hx('#e0a51c'),hx('#17181b'),k)*(.92-.12*sm(.4,1.6,n))[...,None];add('hazard',c,n*.1,.4,.6)
# 20 flores
im=np.ones((S,S,3),np.float32)*hx('#33501f')*(1+.2*nz(40,3,30))[...,None];r=np.random.default_rng(31);h=np.zeros((S,S),np.float32)
for q in range(330):
    x,y=r.integers(0,S,2);cc=[hx('#f2c230'),hx('#e06b2a'),hx('#f4f0e4'),hx('#c23a3a')][r.integers(0,4)]*r.uniform(.8,1.05)
    for dx in(-S,0,S):
        for dy in(-S,0,S):
            for a in range(5):cv2.circle(im,(int(x+dx+7*np.cos(a*1.257)),int(y+dy+7*np.sin(a*1.257))),6,cc.tolist(),-1,cv2.LINE_AA)
            cv2.circle(im,(int(x+dx),int(y+dy)),4,(.45,.3,.1),-1,cv2.LINE_AA);cv2.circle(h,(int(x+dx),int(y+dy)),10,2.,-1)
add('flower',im,h,.5,.9)
# 21 tierra
n=nz(6,6,32);m=nz(70,3,33);add('dirt',mix(np.ones(3)*hx('#5a4836'),hx('#8f7a5e'),sm(-1.4,1.4,n+.4*m)),m+n*.6,.6,.97)
n_=len(L);cols=6;rows=-(-n_//cols)
A=np.zeros((rows*S,cols*S,4),np.uint8);B=np.zeros((rows*S,cols*S,3),np.uint8)
for q,(c,n) in enumerate(L):
    y,x=q//cols*S,q%cols*S;A[y:y+S,x:x+S]=(c[...,[2,1,0,3]]*255).clip(0,255);B[y:y+S,x:x+S]=np.dstack([n[...,2]*255,n[...,1]*127+128,n[...,0]*127+128]).clip(0,255)
e=lambda im,q:'data:image/webp;base64,'+base64.b64encode(cv2.imencode('.webp',im,[cv2.IMWRITE_WEBP_QUALITY,q])[1].tobytes()).decode()
a,b=e(A,86),e(B,82);open('www/js/textures.js','w').write('window.TEX='+json.dumps({'S':S,'cols':cols,'n':n_,'names':NAMES,'color':a,'normal':b})+';\n');print(n_,len(a)//1024,len(b)//1024,'KB');cv2.imwrite('shots/tex.png',cv2.resize(A[...,:3],None,fx=.33,fy=.33,interpolation=cv2.INTER_AREA))
