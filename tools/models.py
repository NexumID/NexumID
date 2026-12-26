# Escultura de los personajes: campos de distancia -> malla con huesos, color y sombra de contacto
import numpy as np,base64,json,sys
from skimage.measure import marching_cubes
rng=np.random.default_rng(3)
def smin(a,b,k):
    h=np.clip(.5+.5*(b-a)/k,0,1);return b*(1-h)+a*h-k*h*(1-h)
def ell(p,c,r,rot=None):
    q=p-np.array(c)
    if rot is not None:q=q@rot
    r=np.array(r);k0=np.linalg.norm(q/r,axis=-1);k1=np.linalg.norm(q/(r*r),axis=-1);return k0*(k0-1)/np.maximum(k1,1e-6)
def cap(p,a,b,ra,rb):
    a=np.array(a,float);b=np.array(b,float);ba=b-a;pa=p-a;h=np.clip((pa@ba)/(ba@ba),0,1);return np.linalg.norm(pa-h[...,None]*ba,axis=-1)-(ra+(rb-ra)*h)
def box(p,c,s,r=.0,rot=None):
    q=p-np.array(c)
    if rot is not None:q=q@rot
    q=np.abs(q)-np.array(s)+r;return np.linalg.norm(np.maximum(q,0),axis=-1)+np.minimum(q.max(-1),0)-r
def tor(p,c,R,r,ax=1,sc=(1,1,1)):
    q=(p-np.array(c))/np.array(sc);o=[i for i in range(3) if i!=ax];return (np.hypot(np.hypot(q[...,o[0]],q[...,o[1]])-R,q[...,ax])-r)*min(sc)
def Rx(a):c,s=np.cos(a),np.sin(a);return np.array([[1,0,0],[0,c,-s],[0,s,c]])
def Ry(a):c,s=np.cos(a),np.sin(a);return np.array([[c,0,s],[0,1,0],[-s,0,c]])
def Rz(a):c,s=np.cos(a),np.sin(a);return np.array([[c,-s,0],[s,c,0],[0,0,1]])
def hexc(h):return np.array([int(h[i:i+2],16)/255 for i in(1,3,5)])
_g=np.random.default_rng(5).normal(size=(24,3));_g/=np.linalg.norm(_g,axis=1)[:,None];_ph=np.random.default_rng(6).uniform(0,6.28,24)
def noise(p,f,n=8,s=0):return sum(np.sin(p@_g[(i+s)%24]*f*(1+.13*i)+_ph[(i+s)%24]) for i in range(n))/n**.5*.7

BONES=['hips','chest','head','earL','earR','armL','foreL','handL','armR','foreR','handR','legL','shinL','footL','legR','shinR','footR','t1','t2','t3','t4','t5','t6','eyeL','eyeR','lidL','lidR','jaw']
BI={b:i for i,b in enumerate(BONES)}
J={'hips':(0,.53,0),'chest':(0,.66,0),'head':(0,.945,-.01),'earL':(.2,1.23,-.03),'earR':(-.2,1.23,-.03),
 'armL':(.165,.865,0),'foreL':(.262,.745,0),'handL':(.345,.63,.015),'armR':(-.165,.865,0),'foreR':(-.262,.745,0),'handR':(-.345,.63,.015),
 'legL':(.092,.5,0),'shinL':(.108,.345,.008),'footL':(.115,.185,-.01),'legR':(-.092,.5,0),'shinR':(-.108,.345,.008),'footR':(-.115,.185,-.01),
 't1':(0,.55,-.15),'t2':(0,.52,-.26),'t3':(0,.51,-.37),'t4':(0,.52,-.48),'t5':(0,.55,-.58),'t6':(0,.60,-.67),
 'eyeL':(.092,1.155,.135),'eyeR':(-.092,1.155,.135),'lidL':(.092,1.155,.135),'lidR':(-.092,1.155,.135),'jaw':(0,1.06,.05)}
PAR={'chest':'hips','head':'chest','earL':'head','earR':'head','armL':'chest','foreL':'armL','handL':'foreL','armR':'chest','foreR':'armR','handR':'foreR','legL':'hips','shinL':'legL','footL':'shinL','legR':'hips','shinR':'legR','footR':'shinR','t1':'hips','t2':'t1','t3':'t2','t4':'t3','t5':'t4','t6':'t5','eyeL':'head','eyeR':'head','lidL':'head','lidR':'head','jaw':'head'}

class Mesh:
    def __init__(s):s.P=[];s.N=[];s.C=[];s.B=[];s.W=[];s.T=[];s.I=[];s.U=[];s.n=0
    def add(s,P,N,C,B,W,I,T=0,U=None):
        k=len(P);s.P.append(P);s.N.append(N);s.C.append(np.broadcast_to(C,(k,4)));s.B.append(np.broadcast_to(B,(k,4)));s.W.append(np.broadcast_to(W,(k,4)));s.T.append(np.broadcast_to(T,(k,)));s.U.append(U if U is not None else np.zeros((k,2)));s.I.append(I+s.n);s.n+=k
    def rigid(s,P,N,C,b,I,T=0,U=None):s.add(P,N,np.array(list(C)+[1.]) if np.shape(C)==(3,) else C,[BI[b],0,0,0],[1,0,0,0],I,T,U)
def sphere(c,r,n=18,m=12,sc=(1,1,1),top=0,bot=np.pi):
    t=np.linspace(top,bot,m+1);f=np.linspace(0,2*np.pi,n+1);T,F=np.meshgrid(t,f,indexing='ij')
    q=np.stack([np.sin(T)*np.sin(F),np.cos(T),np.sin(T)*np.cos(F)],-1).reshape(-1,3);P=q*r*np.array(sc)+np.array(c);N=q/np.array(sc);N/=np.linalg.norm(N,axis=1)[:,None]
    I=[];w=n+1
    for i in range(m):
        for j in range(n):a=i*w+j;I+=[a,a+w,a+1,a+1,a+w,a+w+1]
    return P,N,np.array(I),q

def build(spec,vox):
    """spec: lista (sdf(p)->d, color, hueso, grupo, suavizado, capa textura)"""
    lo,hi=np.array([-.52,-.01,-.85]),np.array([.52,1.62,.36])
    if 'box' in spec:lo,hi=map(np.array,spec['box'])
    n=((hi-lo)/vox).astype(int)+1
    ax=[lo[i]+np.arange(n[i])*vox for i in range(3)]
    G=np.stack(np.meshgrid(*ax,indexing='ij'),-1).astype(np.float32);sh=G.shape[:3];pts=G.reshape(-1,3)
    def field(p,full=False):
        D=[];groups={}
        for f,col,bone,grp,k,lay in spec['parts']:
            d=f(p);D.append(d)
            groups[grp]=d if grp not in groups else smin(groups[grp],d,k)
        for grp,f in spec.get('carve',[]):groups[grp]=np.maximum(groups[grp],-f(p))
        t=None
        for d in groups.values():t=d if t is None else smin(t,d,.006)
        return (t,np.array(D)) if full else t
    F=np.concatenate([field(pts[i:i+400000]) for i in range(0,len(pts),400000)]).reshape(sh)
    V,I,_,_=marching_cubes(F,0,spacing=(vox,)*3);V=V+lo;I=I[:,::-1]
    e=vox*.6;N=np.stack([field(V+np.eye(3)[i]*e)-field(V-np.eye(3)[i]*e) for i in range(3)],-1);N/=np.linalg.norm(N,axis=1)[:,None]+1e-9
    if np.einsum('ij,ij->i',np.cross(V[I[:,1]]-V[I[:,0]],V[I[:,2]]-V[I[:,0]]),N[I[:,0]]).mean()<0:I=I[:,::-1]
    t,D=field(V,True)
    ao=np.ones(len(V))
    for s in(.015,.035,.07,.12):ao-=np.clip(s-field(V+N*s),0,s)/s*.24
    ao=np.clip(ao,.25,1)
    parts=spec['parts'];cols=np.array([p[1] for p in parts]);lay=np.array([p[5] for p in parts])
    # color: pieza mas cercana, con mezcla corta
    A=np.abs(D);w=np.exp(-(A-A.min(0))/.0022);w/=w.sum(0);C=np.einsum('kn,kc->nc',w,cols);L=lay[A.argmin(0)]
    for fn in spec.get('paint',[]):C,L=fn(V,N,C,L)
    bones=[BI[p[2]] for p in parts];ub=sorted(set(bones));DB=np.stack([np.min(np.stack([D[i] for i in range(len(parts)) if bones[i]==b]),0) for b in ub],1)
    s=.02;w=np.exp(-(DB-DB.min(1,keepdims=True))/s);o=np.argsort(-w,1)[:,:4]
    if o.shape[1]<4:o=np.pad(o,((0,0),(0,4-o.shape[1])))
    W=np.take_along_axis(w,o,1);W/=W.sum(1,keepdims=True);Bn=np.array(ub)[o]
    return V,N,np.c_[C,ao],Bn,W,I.ravel(),L,field
FUR,CLOTH,SMOOTH,LEATHER,GLOW,METAL,WIFI,EYE=1,2,3,4,5,6,7,8

def character(o):
    fur=hexc(o['fur']);belly=hexc(o.get('belly','#d9d3cf'));skin=hexc(o.get('skin','#e88a76'));jk=hexc(o['jacket']);pt=hexc(o['pants']);tr=hexc(o['trim']);sh=hexc(o.get('shoe','#1b2436'));white=hexc('#e9e6e2');tee=hexc(o.get('tee','#15181f'))
    P=[];add=lambda f,c,b,g,k=.02,l=0:P.append((f,c,b,g,k,l))
    es=o.get('ear','raton');mz=o.get('muzzle',1.)
    # cabeza
    add(lambda p:ell(p,(0,1.15,-.005),(.205,.178,.185)),fur,'head','h',.06,FUR)
    add(lambda p:ell(p,(0,1.075,.045),(.168,.105,.145)),belly,'head','h',.05,FUR)
    for s in(1,-1):add(lambda p,s=s:ell(p,(.058*s,1.075,.165*(.6+.4*mz)),(.075,.058,.07)),belly,'head','h',.035,FUR)
    if mz>1:add(lambda p:ell(p,(0,1.085,.2),(.05,.042,.115*(mz-.25))),belly,'head','h',.04,FUR)
    nz=.232 if mz<=1 else .2+.115*(mz-.25)
    add(lambda p:ell(p,(0,1.115,nz),(.03,.023,.022)),skin if es!='zorro' else hexc('#1d1717'),'head','nose',.01,SMOOTH)
    add(lambda p:ell(p,(0,1.012,.095),(.085,.034,.075)),belly,'jaw','h',.03,FUR)
    if es=='raton':
        for s,b in((1,'earL'),(-1,'earR')):
            R=Ry(-.42*s)@Rz(-.10*s)
            add(lambda p,s=s,R=R:np.maximum(ell(p,(.305*s,1.255,-.05),(.15,.158,.03),R),-ell(p,(.312*s,1.252,-.012),(.118,.126,.026),R)),fur,b,'e'+b,.02,FUR)
    elif es=='zorro':
        for s,b in((1,'earL'),(-1,'earR')):add(lambda p,s=s:np.maximum(cap(p,(.125*s,1.27,-.03),(.175*s,1.46,-.05),.068,.012),-cap(p,(.128*s,1.27,.03),(.178*s,1.43,.0),.045,.005)),fur,b,'e'+b,.03,FUR)
    elif es=='degu':
        for s,b in((1,'earL'),(-1,'earR')):add(lambda p,s=s:np.maximum(ell(p,(.17*s,1.33,-.04),(.07,.09,.03),Rz(-.35*s)),-ell(p,(.172*s,1.335,-.008),(.05,.068,.024),Rz(-.35*s))),fur,b,'e'+b,.02,FUR)
    elif es=='pudu':
        for s,b in((1,'earL'),(-1,'earR')):add(lambda p,s=s:np.maximum(ell(p,(.235*s,1.26,-.05),(.105,.05,.03),Rz(.45*s)),-ell(p,(.24*s,1.262,-.024),(.08,.034,.02),Rz(.45*s))),fur,b,'e'+b,.02,FUR)
        for s in(1,-1):add(lambda p,s=s:cap(p,(.06*s,1.3,-.02),(.085*s,1.42,-.05),.016,.008),hexc('#5b4632'),'head','horn',.01,LEATHER)
    # gorra / peinado
    if o.get('cap'):
        c=hexc(o['cap'])
        add(lambda p:np.maximum(ell(p,(0,1.215,-.014),(.214,.222,.204)),1.215-p[...,1]-p[...,2]*.10+.0),c,'head','cap',.01,CLOTH)
        add(lambda p:np.maximum(ell(p,(0,1.232,.155),(.168,.022,.165),Rx(-.13)),-(p[...,2]-.02)),c,'head','brim',.01,CLOTH)
        add(lambda p:np.maximum(tor(p,(0,1.229,.155),1,.055,1,(.168,.2,.165)),-(p[...,2]-.03)),tr,'head','brim2',.01,CLOTH)
        add(lambda p:ell(p,(0,1.438,-.014),(.022,.012,.022)),c,'head','btn',.01,CLOTH)
    if o.get('hair'):
        c=hexc(o['hair'])
        for a in np.linspace(-1.0,1.0,7):add(lambda p,a=a:cap(p,(.13*np.sin(a),1.31,.05*np.cos(a)-.02),(.2*np.sin(a),1.37+.05*np.cos(a*1.7),-.13*np.cos(a)+.04),.045,.012),c,'head','hair',.02,FUR)
    if o.get('hat'):
        c=hexc(o['hat']);add(lambda p:ell(p,(0,1.31,-.02),(.33,.016,.33)),c,'head','hat',.012,LEATHER);add(lambda p:np.maximum(cap(p,(0,1.3,-.02),(0,1.4,-.02),.175,.145),p[...,1]-1.44),c,'head','hat',.02,LEATHER);add(lambda p:np.maximum(tor(p,(0,1.335,-.02),.178,.014,1),0*p[...,0]-1),tr,'head','band',.01,CLOTH)
    # cuello, torso
    add(lambda p:cap(p,(0,.9,-.01),(0,1.0,-.005),.062,.07),belly,'head','neck',.02,FUR)
    fold=lambda p,a=.0045,f=46:a*noise(p*np.array([1,.55,1]),f,7)
    slim=o.get('slim',1.)
    add(lambda p:cap(p,(0,.60,.0),(0,.83,-.005),.158*slim,.128*slim)+fold(p),jk,'chest','j',.03,CLOTH)
    add(lambda p:ell(p,(0,.86,-.005),(.175*slim,.075,.115))+fold(p,.003),jk,'chest','j',.04,CLOTH)
    add(lambda p:tor(p,(0,.545,.0),.137*slim,.026,1,(1,1,.98))+.0022*np.sin(np.arctan2(p[...,0],p[...,2])*46),jk*.85,'hips','hem',.012,CLOTH)
    add(lambda p:np.maximum(cap(p,(0,.6,.022),(0,.87,.022),.152*slim,.112*slim),np.abs(p[...,0])-.056-.05*np.clip((p[...,1]-.78)/.12,0,1)),tee,'chest','tee',.01,CLOTH)
    if o.get('hood',1):
        add(lambda p:tor(p,(0,.915,-.03),.105,.037,1,(1.12,1,1.0))+fold(p,.003),jk,'chest','hood',.03,CLOTH)
        add(lambda p:ell(p,(0,.89,-.14),(.115,.09,.055))+fold(p),jk,'chest','hood',.04,CLOTH)
        add(lambda p:tor(p,(0,.935,-.022),.09,.016,1,(1.1,1,1.0)),tr,'chest','hood2',.01,CLOTH)
    if o.get('poncho'):
        c=hexc(o['poncho']);add(lambda p:np.maximum(np.maximum(cap(p,(0,.92,0),(0,.52,0),.13,.33)+fold(p,.007,30),-cap(p,(0,.9,0),(0,.48,0),.115,.31)),.58-p[...,1]+.02*np.sin(p[...,0]*9)),c,'chest','pon',.01,CLOTH)
    # pantalon
    add(lambda p:ell(p,(0,.5,0),(.15*slim,.075,.118))+fold(p,.003),pt,'hips','p',.03,CLOTH)
    for s,l in((1,'L'),(-1,'R')):
        a,b,c=J['leg'+l],J['shin'+l],J['foot'+l]
        add(lambda p,a=a,b=b:cap(p,a,b,.09*slim,.076)+fold(p,.006,52),pt,'leg'+l,'p',.03,CLOTH)
        add(lambda p,b=b,c=c:cap(p,b,(c[0],.225,c[2]+.004),.076,.066)+fold(p,.007,60),pt,'shin'+l,'p',.03,CLOTH)
        add(lambda p,c=c:tor(p,(c[0],.198,c[2]+.004),.047,.018,1)+.0016*np.sin(np.arctan2(p[...,0]-c[0],p[...,2])*30),pt*.8,'shin'+l,'p',.012,CLOTH)
        if o.get('cargo',1):
            add(lambda p,s=s:box(p,(.182*s*slim,.42,.0),(.017,.05,.05),.012)+fold(p,.002),pt*.9,'leg'+l,'pk',.012,CLOTH)
            add(lambda p,s=s:box(p,(.193*s*slim,.452,.0),(.012,.018,.054),.008),pt*1.15,'leg'+l,'pk2',.006,CLOTH)
        # zapatilla
        x=c[0]
        add(lambda p,x=x:smin(ell(p,(x,.074,.05),(.06,.062,.108)),cap(p,(x,.09,-.03),(x,.17,-.018),.057,.055),.04),sh,'foot'+l,'s'+l,.02,LEATHER)
        add(lambda p,x=x:np.maximum(box(p,(x,.024,.022),(.061,.022,.128),.021),-1-p[...,0]*0),white,'foot'+l,'so'+l,.008,SMOOTH)
        add(lambda p,x=x:box(p,(x,.009,.022),(.059,.009,.126),.008),hexc('#14161c'),'foot'+l,'so2'+l,.004,SMOOTH)
        add(lambda p,x=x:cap(p,(x,.105,.1),(x,.2,.03),.03,.026),sh,'foot'+l,'s'+l,.02,LEATHER)
        add(lambda p,x=x:np.maximum(ell(p,(x,.068,.055),(.0625,.052,.111)),.095-p[...,2]),white,'foot'+l,'tc'+l,.006,LEATHER)
        add(lambda p,x=x:tor(p,(x,.158,-.016),.054,.012,1,(1,1.6,1.05)),white,'foot'+l,'st'+l,.006,LEATHER)
        add(lambda p,x=x:box(p,(x,.027,-.086),(.05,.009,.022),.008),hexc('#29b6ff'),'foot'+l,'gl'+l,.004,GLOW)
        # brazo
        a,b,c=J['arm'+l],J['fore'+l],J['hand'+l]
        add(lambda p,a=a,b=b:cap(p,a,b,.066,.054)+fold(p,.006,58),jk,'arm'+l,'j',.03,CLOTH)
        add(lambda p,b=b,c=c:cap(p,b,(c[0]-.012*np.sign(c[0]),c[1]+.02,c[2]-.002),.054,.05)+fold(p,.006,62),jk,'fore'+l,'j',.02,CLOTH)
        d=np.array(c)-np.array(b);d/=np.linalg.norm(d)
        add(lambda p,c=c,d=d:cap(p,np.array(c)-d*.022,np.array(c)-d*.004,.05,.046),jk*.85,'fore'+l,'cf'+l,.006,CLOTH)
        add(lambda p,c=c,d=d:cap(p,np.array(c)-d*.03,np.array(c)-d*.026,.0525,.0525),tr,'fore'+l,'cs'+l,.004,CLOTH)
        if o.get('stripe',1):add(lambda p,a=a,b=b,s=s:cap(p,np.array(a)+[.052*s,.03,0],np.array(b)+[.044*s,.03,0],.0125,.0125),tr,'arm'+l,'j2'+l,.004,CLOTH)
        hc=np.array(c)+d*.045;side=np.array([0,0,1.])
        add(lambda p,hc=hc:ell(p,hc,(.036,.045,.044),Rz(.6*s)),fur if o.get('glove') is None else hexc(o['glove']),'hand'+l,'hd'+l,.02,FUR if o.get('glove') is None else LEATHER)
        for i,z in enumerate((-.03,-.004,.022)):
            q=hc+d*.03+side*z
            add(lambda p,q=q,d=d,s=s:cap(p,q,q+d*.048+np.array([-.012*s,-.004,.0]),.0175,.0145),fur if o.get('glove') is None else hexc(o['glove']),'hand'+l,'hd'+l,.012,FUR if o.get('glove') is None else LEATHER)
        q=hc+side*.034
        add(lambda p,q=q,d=d:cap(p,q,q+d*.022+np.array([0,.0,.034]),.0175,.0145),fur if o.get('glove') is None else hexc(o['glove']),'hand'+l,'hd'+l,.014,FUR if o.get('glove') is None else LEATHER)
    # cola
    tl=o.get('tail','cable');tb=['t1','t2','t3','t4','t5','t6'];tp=[J[b] for b in tb]+[(0,.66,-.75)]
    if tl!='no':
        for i,b in enumerate(tb):
            r0,r1=(.034-.0032*i,.034-.0032*(i+1)) if tl=='cable' else ((.05,.075,.088,.09,.075,.05)[i],(.075,.088,.09,.075,.05,.02)[i]) if tl=='zorro' else (.03,.02)
            if tl=='corta' and i>1:break
            add(lambda p,i=i,r0=r0,r1=r1:cap(p,tp[i],tp[i+1],r0,r1),hexc('#6b6d78') if tl=='cable' else (fur if i<4 else white),b,'tl',.02,METAL if tl=='cable' else FUR)
            if tl=='cable' and i:add(lambda p,i=i,r0=r0:cap(p,np.array(tp[i]),np.array(tp[i])+(np.array(tp[i+1])-np.array(tp[i]))*.09,r0+.0022,r0+.0022),hexc('#28c4ff'),b,'tg',.003,GLOW)
    if o.get('pack'):
        c=hexc(o['pack']);add(lambda p:box(p,(0,.74,-.2),(.105,.125,.055),.035)+fold(p,.002),c,'chest','bk',.02,LEATHER);add(lambda p:box(p,(0,.69,-.262),(.075,.05,.02),.015),c*.8,'chest','bk2',.01,LEATHER)
        for s in(1,-1):add(lambda p,s=s:tor(p,(.105*s,.77,-.05),.112,.016,0,(1,1,1.0)),c*.75,'chest','bk3',.01,LEATHER)
    if o.get('goggles'):
        for s in(1,-1):add(lambda p,s=s:tor(p,(.075*s,1.315,.115),.044,.014,2,(1,1,1)),hexc('#c08a3a'),'head','gg',.006,METAL);add(lambda p,s=s:ell(p,(.075*s,1.315,.112),(.04,.04,.012)),hexc('#49d6ff'),'head','gg2',.004,GLOW)
        add(lambda p:np.maximum(tor(p,(0,1.3,-.01),.198,.012,1,(1,1.4,.93)),-1-p[...,0]*0),hexc('#3a2a1c'),'head','gg3',.006,LEATHER)
    # carvado de cuencas y boca
    ex,ey,ez=J['eyeL'];carve=[]
    for s in(1,-1):carve.append(('h',lambda p,s=s:ell(p,(ex*s,ey,ez+.012),(.066,.074,.066))))
    mouth=o.get('mouth',1.);my=1.052
    def mf(p):
        x=p[...,0];yc=my+ (x/.1)**2*.03;return np.maximum(np.maximum((np.abs(x)-.085*mouth**.3),np.maximum(p[...,1]-yc-.003,(yc-.052*mouth*np.sqrt(np.clip(1-(x/.088)**2,0,1))-p[...,1]))),.11-p[...,2])
    carve.append(('h',mf))
    def paint(V,N,C,L):
        # interior de la boca y de las orejas
        C=C.copy();L=L.copy()
        q=mf(V);k=np.clip((.006-q)/.005,0,1)*((V[:,2]>.1)&(np.abs(V[:,0])<.1)&(V[:,1]>.97)&(V[:,1]<1.1));C=C*(1-k[:,None])+hexc('#6d1a1c')*k[:,None];L=np.where(k>.5,SMOOTH,L)
        if es=='raton':
            for s in(1,-1):
                R=Ry(-.42*s)@Rz(-.10*s);d=ell(V,(.312*s,1.252,-.012),(.122,.130,.03),R);k=np.clip((.006-d)/.004,0,1)[:,None];C=C*(1-k)+skin*k;L=np.where(k[:,0]>.5,SMOOTH,L)
        else:
            nrm=(N[:,2]>.45)&(np.abs(V[:,0])>.11)&(V[:,1]>1.27 if es!='pudu' else (np.abs(V[:,0])>.2)&(V[:,1]>1.2))&(V[:,2]<.03);C[nrm&(L==FUR)]=skin*.9
        # mejillas y frente con variacion de pelaje
        f=L==FUR;C[f]*=(1+.07*noise(V[f],38,6))[:,None]
        c=L==CLOTH;C[c]*=(1+.05*noise(V[c],70,6,3))[:,None]
        # cierre de la chaqueta
        z=(np.abs(np.abs(V[:,0])-(.058+.05*np.clip((V[:,1]-.78)/.12,0,1)))<.006)&(V[:,2]>.05)&(V[:,1]>.55)&(V[:,1]<.9)&(L==CLOTH)
        if o.get('zip',1):
            q=np.exp(-((np.abs(np.abs(V[:,0])-(.058+.05*np.clip((V[:,1]-.78)/.12,0,1))))/.0065)**2)*((V[:,2]>.05)&(V[:,1]>.555)&(V[:,1]<.9)&(L==CLOTH));C=C*(1-q[:,None])+hexc('#d3d7de')*q[:,None]
        return np.clip(C,0,1),L
    V,N,C,B,W,I,L,field=build({'parts':P,'carve':carve,'paint':[paint]},o['vox'])
    m=Mesh();m.add(V,N,C,B,W,I,L)
    # ojos
    iris=hexc(o.get('iris','#b0641a'))
    for s,e,ld in((1,'eyeL','lidL'),(-1,'eyeR','lidR')):
        c=(ex*s,ey,ez);p,n,i,q=sphere(c,1,28,20,(.064,.072,.06))
        a=np.arccos(np.clip((q@np.array([-.10*s,0,1.]))/np.hypot(.1,1),-1,1));col=np.tile(hexc('#f7f5f0'),(len(q),1))
        k=lambda lo,hi:np.clip((hi-a)/(hi-lo),0,1)[:,None]
        col=col*(1-k(.60,.66))+iris*.35*k(.60,.66);col=col*(1-k(.52,.58))+iris*(1.15-.5*(q[:,1:2]>0))*k(.52,.58);col=col*(1-k(.29,.33))+hexc('#070606')*k(.29,.33)
        g=np.arccos(np.clip(q@(np.array([.14,.24,1.])/np.linalg.norm([.14,.24,1.])),-1,1));kk=np.clip((.15-g)/.05,0,1)[:,None];col=col*(1-kk)+kk
        # la pupila se dibuja por pixel: uv = direccion de la mirada, color = iris
        gz=np.array([-.10*s,0,1.]);gz/=np.linalg.norm(gz);rt=np.cross([0,1.,0],gz);rt/=np.linalg.norm(rt);uv=np.stack([q@rt,q[:,1]],1)*.47+.5
        m.rigid(p,n,np.c_[np.tile(iris,(len(q),1)),np.full(len(q),1)-.3*np.clip(q[:,1:2]-.5,0,1)[:,0]],e,i,EYE,uv)
        # parpado: casquete que baja al cerrar
        p,n,i,q=sphere(c,1,24,12,(.0685,.0765,.0645),0,np.pi*.5);p,n=(p-np.array(c))@Rx(-.62).T+np.array(c),n@Rx(-.62).T
        m.rigid(p,n,np.r_[fur*.93,1],ld,i,FUR)
        # ceja
        t=np.linspace(-1,1,9);bw=hexc(o.get('brow','#2a211d'))
        P2,N2,I2=[],[],[]
        if o.get('cap'):continue   # la visera la tapa
        for u in t:
            x=(ex+.052*u)*s;y=ey+.098-.018*(u-.1)**2+.012*u*0;r=.0125*(1-.55*abs(u)**2)+.002;z=ez+.066-.03*(u*.5+.45)**2-.004
            for k_ in range(6):
                an=k_/6*2*np.pi;P2.append((x,y+np.sin(an)*r,z+np.cos(an)*r*.7));N2.append((0,np.sin(an),np.cos(an)))
        for u in range(8):
            for k_ in range(6):a_=u*6+k_;b_=u*6+(k_+1)%6;I2+=[a_,b_,a_+6,b_,b_+6,a_+6]
        P2=np.array(P2)
        # apoya la ceja sobre la piel
        for _ in range(12):
            d=field(P2);P2[:,2]-=np.clip(d-.002,-.01,.01)*.6
        I2=np.array(I2);m.rigid(P2,np.array(N2),np.r_[bw,1],'head',np.r_[I2],FUR)
    # dientes y lengua
    tx=np.linspace(-.05,.05,9);TP=[];
    p,n,i,q=sphere((0,my-.004,.158),1,16,8,(.058*mouth**.2,.013,.03));m.rigid(p,n,np.r_[hexc('#f4f1ea'),1],'head',i,EYE)
    p,n,i,q=sphere((0,my-.042*mouth,.14),1,14,8,(.04,.012,.04));m.rigid(p,n,np.r_[hexc('#d9605c'),1],'jaw',i,SMOOTH)
    # bigotes
    if o.get('whisk',1):
        for s in(1,-1):
            for k_ in range(3):
                a=np.array([.085*s,1.075-.016*k_+.01,.185]);b=a+np.array([.15*s,.03-.03*k_,-.015]);w=np.array([0,.0011,0]);Pq=np.array([a-w,a+w,b]);nq=np.tile([0,0,1.],(3,1));m.rigid(Pq,nq,np.r_[hexc('#e8e6e6'),1],'head',np.array([0,1,2,0,2,1]),SMOOTH)
    # calcos: simbolo wifi proyectado sobre la superficie
    def decal(c,w,h,bone,lay=WIFI,dirz=1,eps=.003,nn=7):
        u=np.linspace(0,1,nn);U_,V_=np.meshgrid(u,u);p=np.stack([c[0]+(U_-.5)*w,c[1]+(.5-V_)*h,np.full_like(U_,c[2])],-1).reshape(-1,3)
        for _ in range(60):p[:,2]-=np.clip(field(p),-.02,.02)*dirz*.8
        e=.004;nr=np.stack([field(p+np.eye(3)[i]*e)-field(p-np.eye(3)[i]*e) for i in range(3)],-1);nr/=np.linalg.norm(nr,axis=1)[:,None]+1e-9
        I=[]
        for a in range(nn-1):
            for b in range(nn-1):k=a*nn+b;I+=[k,k+nn,k+1,k+1,k+nn,k+nn+1]
        m.rigid(p+nr*eps,nr,np.r_[hexc('#22c8ff'),1],bone,np.array(I),lay,np.stack([U_.ravel(),V_.ravel()],1))
    if o.get('logo'):
        decal((0,1.335,.35),.15,.125,'head')
        decal((0,.80,.3),.075,.065,'chest')
    if o.get('card'):
        p,n,i=[],[],[]
        def bx(c,s,col,lay,uv=None):
            cs=np.array([[x,y,z] for x in(-1,1) for y in(-1,1) for z in(-1,1)])
            f=[((1,0,0),[4,6,7,5]),((-1,0,0),[0,1,3,2]),((0,1,0),[2,3,7,6]),((0,-1,0),[0,4,5,1]),((0,0,1),[1,5,7,3]),((0,0,-1),[0,2,6,4])]
            PP=[];NN=[];II=[];UU=[]
            for nn_,q_ in f:
                b_=len(PP)
                for t_,k_ in enumerate(q_):PP.append(np.array(c)+cs[k_]*np.array(s));NN.append(nn_);UU.append([(0,1),(1,1),(1,0),(0,0)][t_])
                II+=[b_,b_+1,b_+2,b_,b_+2,b_+3]
            m.rigid(np.array(PP),np.array(NN,float),np.r_[col,1],'chest',np.array(II),lay,np.array(UU,float))
        bx((0,.685,.188),(.036,.047,.004),tr,SMOOTH);bx((0,.685,.190),(.032,.043,.0035),hexc('#10141c'),SMOOTH);bx((0,.685,.1945),(.024,.02,.0005),hexc('#22c8ff'),WIFI)
        for s in(1,-1):
            a=np.array([.062*s,.905,.10]);b=np.array([.006*s,.735,.187]);w=np.array([.006,0,0]);mid=[a+(b-a)*t+np.array([0,0,.03*np.sin(np.pi*t)]) for t in np.linspace(0,1,6)];PP=[];II=[]
            for k_,q_ in enumerate(mid):PP+=[q_-w,q_+w]
            for k_ in range(5):II+=[2*k_,2*k_+1,2*k_+2,2*k_+1,2*k_+3,2*k_+2,2*k_,2*k_+2,2*k_+1,2*k_+1,2*k_+2,2*k_+3]
            m.rigid(np.array(PP),np.tile([0,.2,1.],(12,1)),np.r_[hexc('#2a3850'),1],'chest',np.array(II),CLOTH)
    return m
def pack(m):
    P=np.concatenate(m.P);N=np.concatenate(m.N);C=np.concatenate(m.C);B=np.concatenate(m.B);W=np.concatenate(m.W);T=np.concatenate(m.T);U=np.concatenate(m.U);I=np.concatenate(m.I)
    N=N/(np.linalg.norm(N,axis=1)[:,None]+1e-9);n=len(P)
    b=np.zeros(n,dtype=[('p','<i2',3),('t','u1'),('_','u1'),('n','i1',3),('_2','i1'),('c','u1',4),('b','u1',4),('w','u1',4),('u','<u2',2)])
    b['p']=np.round(P*16000).clip(-32767,32767);b['t']=T;b['n']=np.round(N*127);b['c']=np.round(np.clip(C,0,1)*255);b['b']=B
    w=np.round(W*255).astype(int);w[:,0]+=255-w.sum(1);b['w']=w.clip(0,255);b['u']=np.round(U*65535)
    print(n,'vert',len(I)//3,'tri',b.dtype.itemsize);e=lambda a:base64.b64encode(a.tobytes()).decode()
    return {'n':n,'v':e(b),'i':e(I.astype('<u4' if n>65535 else '<u2')),'i32':n>65535}
CH={
'boxi':dict(fur='#96929a',belly='#d6cfcc',jacket='#2a3346',pants='#2f394c',trim='#1f8bff',cap='#28313f',shoe='#2a3447',logo=1,card=1,vox=.0118),
'nora':dict(fur='#8a6a4c',belly='#e2cba8',jacket='#e07b22',pants='#33465c',trim='#f4d13d',ear='degu',hair='#4a2f22',goggles=1,shoe='#5a3d28',glove='#3b3f46',iris='#3a7d4f',tail='corta',tee='#e8e4da',slim=.94,vox=.0165,mouth=.7),
'tano':dict(fur='#b5672f',belly='#efe3d2',jacket='#5a4636',pants='#3b3a40',trim='#d9b04a',ear='zorro',hat='#3a2a20',poncho='#7d2230',muzzle=1.35,tail='zorro',shoe='#3d2a1e',iris='#c79a2a',hood=0,stripe=0,zip=0,vox=.0165,mouth=.8,cargo=0),
'mika':dict(fur='#8c4b2c',belly='#d8b492',jacket='#2f7d6b',pants='#4b4334',trim='#f0a63a',ear='pudu',hair='#5b2c1a',pack='#c2662c',shoe='#4a3524',iris='#2f5d8a',tail='corta',slim=.92,vox=.0165,mouth=.7,whisk=0)}
def statue():
    br=hexc('#4a4a3e');P=[];h=lambda f,g='a',k=.05:P.append((f,br,'hips',g,k,METAL))
    # caballo encabritado mirando a +z
    h(lambda p:cap(p,(0,.62,-.34),(0,1.0,.12),.23,.21));h(lambda p:ell(p,(0,.6,-.4),(.2,.24,.24)));h(lambda p:cap(p,(0,1.05,.18),(0,1.46,.42),.16,.1));h(lambda p:cap(p,(0,1.5,.42),(0,1.36,.7),.095,.055))
    for s in(1,-1):
        h(lambda p,s=s:cap(p,(.05*s,1.55,.4),(.06*s,1.66,.38),.025,.008),'a',.02)
        h(lambda p,s=s:cap(p,(.12*s,.55,-.42),(.15*s,.3,-.28),.13,.075));h(lambda p,s=s:cap(p,(.15*s,.3,-.28),(.15*s,.12,-.5),.06,.04));h(lambda p,s=s:cap(p,(.15*s,.12,-.5),(.15*s,.02,-.42),.045,.055))
        f=.0 if s>0 else .1
        h(lambda p,s=s,f=f:cap(p,(.12*s,.95,.18),(.13*s,.86+f,.5),.09,.055));h(lambda p,s=s,f=f:cap(p,(.13*s,.86+f,.5),(.13*s,.62+f,.44),.045,.035));h(lambda p,s=s,f=f:ell(p,(.13*s,.58+f,.45),(.045,.04,.055)))
    for t in np.linspace(0,1,7):h(lambda p,t=t:ell(p,(0,1.12+.45*t,.06+.27*t),(.03,.08,.06)),'a',.03)
    h(lambda p:cap(p,(0,.72,-.6),(0,.45,-.82),.06,.07));h(lambda p:cap(p,(0,.45,-.82),(0,.1,-.8),.07,.02))
    # jinete
    h(lambda p:cap(p,(0,1.1,-.12),(0,1.55,-.1),.13,.15),'j',.04);h(lambda p:ell(p,(0,1.82,-.06),(.085,.11,.1)),'j',.03);h(lambda p:cap(p,(0,1.6,-.1),(0,1.72,-.07),.06,.055),'j',.03)
    h(lambda p:np.maximum(ell(p,(0,1.92,-.06),(.21,.07,.1)),1.87-p[...,1]),'j',.02);h(lambda p:cap(p,(0,1.97,-.06),(0,2.1,-.1),.03,.012),'j',.02)
    for s in(1,-1):h(lambda p,s=s:cap(p,(.1*s,1.1,-.08),(.24*s,.92,.16),.1,.07),'j',.04);h(lambda p,s=s:cap(p,(.24*s,.92,.16),(.25*s,.58,.04),.065,.05),'j',.03);h(lambda p,s=s:cap(p,(.25*s,.56,.02),(.25*s,.55,.16),.045,.035),'j',.02)
    h(lambda p:cap(p,(.15,1.55,-.1),(.26,1.36,.1),.055,.045),'j',.03);h(lambda p:cap(p,(.26,1.36,.1),(.08,1.3,.28),.045,.035),'j',.03)
    h(lambda p:cap(p,(-.15,1.56,-.1),(-.36,1.74,.06),.06,.048),'j',.03);h(lambda p:cap(p,(-.36,1.74,.06),(-.48,1.98,.2),.046,.034),'j',.03);h(lambda p:cap(p,(-.48,2.0,.2),(-.62,2.42,.62),.02,.008),'j',.012)
    # capa
    h(lambda p:np.maximum(np.abs(ell(p,(0,1.25,-.18),(.26,.42,.2))+.0)-.018,np.maximum(p[...,2]+.16,.9-p[...,1]))+.004*np.sin(p[...,0]*50),'cp',.02)
    V,N,C,B,W,I,L,_=build({'parts':P,'box':((-.75,-.05,-1.0),(.45,2.5,.85))},.026);C[:,:3]*=(.8+.35*np.clip(noise(V,9,6)*.5+.5,0,1))[:,None]
    pat=np.clip(N[:,1]*.6+noise(V,7,5)*.35,0,1)[:,None]*.45;C[:,:3]=C[:,:3]*(1-pat)+hexc('#6f9a86')*pat
    m=Mesh();m.add(V*.8,N,C,B,W,I,L);return m
if __name__=='__main__':
    only=sys.argv[1:] or list(CH)+['estatua'];out={'bones':BONES,'joints':[J[b] for b in BONES],'parent':[BI[PAR[b]] if b in PAR else -1 for b in BONES]}
    try:old=json.loads(open('www/js/models.js').read().split('=',1)[1].rstrip(';\n'))
    except Exception:old={}
    ms=old.get('m',{})
    for k in only:ms[k]=pack(statue() if k=='estatua' else character(CH[k]))
    out['m']=ms;s='window.MODELS='+json.dumps(out)+';\n';open('www/js/models.js','w').write(s);print(len(s)//1024,'KB')
