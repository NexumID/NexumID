import sys;sys.path.insert(0,'tools')
from bot import *
import time
with sync_playwright() as p:
    b,g=open_(p,'index.html',1000,520);t=time.time();g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);g.evaluate(BOT);ev=g.evaluate;sh=[];print('carga',round(time.time()-t,1))
    def shot(cam=None):
        if cam:ev("c=>{BX.Camera.cine=()=>({e:c[0],a:c[1],f:c[2]||.6});BX.Camera.fov=c[2]||.6;BX.Combat.clear()}",cam)
        ev("BX.Game.tick(1/60);BX.Game.draw(1/60)");g.screenshot(path='shots/f.png');sh.append(cv2.resize(cv2.imread('shots/f.png'),(1000,520)));ev("BX.Camera.cine=null") if cam else 0
    ev("BX.Game.load(null);BX.Quests.st.main={e:'activa',p:1,f:[]};BX.Player.place(3,0,-20,3.6);T.step(150)");shot([[1.6,1.55,-22.2],[3,1.1,-20]]);
    ev("BX.Enemies.clear();const E=BX.Enemies.spawn;[['dron',0],['centinela',2.2],['sombra',4.6],['guardian',9]].forEach(([k,x])=>{const e=E(k,x-4,-24);e.yaw=Math.PI;if(k==='guardian')e.st='sleep';e.sight=0});BX.Player.place(20,0,-40,0);T.step(40)");shot([[1,2.4,-33],[1,1.7,-24],.75])
    ev("BX.Game.day=1;T.step(2)");shot([[14,2.0,-30],[-6,5,20],.95]);ev("BX.Game.day=.36;BX.Player.place(52,0,-3,2);T.step(2)");shot([[62,2.2,1.5],[40,3.2,-9],.95])
    b.close();b,g=open_(p,'index.html',412,892,True);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);g.evaluate(BOT);ev=g.evaluate
    ev("BX.Game.tick(1/60);BX.Game.draw(1/60)");g.screenshot(path='shots/f.png');sh.append(cv2.resize(cv2.rotate(cv2.imread('shots/f.png'),2),(1000,462)))
    ev("BX.Game.load(null)");c=g.context.new_cdp_session(g);T=lambda t,pts:c.send('Input.dispatchTouchEvent',{'type':t,'touchPoints':[{'x':x,'y':y,'id':i} for i,(x,y) in enumerate(pts)]})
    p0=ev("BX.Player.pos.slice()");T('touchStart',[(130,120)]);T('touchMove',[(200,120)]);ev("T.step(60)");p1=ev("BX.Player.pos.slice()");T('touchStart',[(200,120),(200,600)]);T('touchMove',[(200,120),(200,560)]);y0=ev("BX.Camera.yaw");ev("T.step(2)");print('mover',p0,p1,'camara',y0,ev("BX.Camera.yaw"));T('touchEnd',[])
    r=g.locator('.b1').bounding_box();T('touchStart',[(r['x']+r['width']/2,r['y']+r['height']/2)]);ev("T.step(3)");print('ataque',ev("BX.Player.atk"));T('touchEnd',[]);ev("BX.Player.place(6,0,17.4,-1.2);BX.Camera.yaw=-1.2;T.step(6)");ev("BX.Game.draw(1/60)");g.screenshot(path='shots/f.png');sh.append(cv2.resize(cv2.rotate(cv2.imread('shots/f.png'),2),(1000,462)))
    r=g.locator('.bu').bounding_box();T('touchStart',[(r['x']+r['width']/2,r['y']+r['height']/2)]);ev("T.step(60)");T('touchEnd',[]);ev("BX.Game.draw(1/60)");g.screenshot(path='shots/f.png');sh.append(cv2.resize(cv2.rotate(cv2.imread('shots/f.png'),2),(1000,462)));print(ev("document.body.dataset.s"),ev("BX.R.stats"),ev("[BX.R.cv.width,BX.R.cv.height]"))
    ev("BX.UI.dl=null;BX.Game.busy=false;BX.UI.screen('play');BX.Save.write()");g.reload();g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);print('continuar visible',ev("!document.getElementById('cont').hidden"),ev("document.getElementById('contd').textContent"))
    a=np.vstack([np.hstack(sh[:2]),np.hstack(sh[2:4])]);c_=np.vstack([np.hstack(sh[4:6]),np.hstack([sh[6],sh[6]*0])]);cv2.imwrite('shots/v.jpg',np.vstack([a,c_]))
