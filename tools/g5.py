import sys;sys.path.insert(0,'tools')
from bot import *
with sync_playwright() as p:
  for w,h in((412,892),(892,412)):
    b,g=open_(p,'index.html',w,h,True);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);ev=g.evaluate;ev(BOT)
    c=g.context.new_cdp_session(g);T=lambda t,pts:c.send('Input.dispatchTouchEvent',{'type':t,'touchPoints':[{'x':x,'y':y,'id':i} for i,(x,y) in enumerate(pts)]})
    n=g.locator('button',has_text='Nueva partida').first.bounding_box();T('touchStart',[(n['x']+n['width']/2,n['y']+n['height']/2)]);T('touchEnd',[]);g.wait_for_timeout(500);print(w,h,'estado',ev("[document.body.dataset.s,document.body.className,BX.Input.touch]"))
    for _ in range(12):ev("BX.UI.dl&&BX.UI.adv()")
    m=(lambda x,y:(w-y,x)) if w<h else (lambda x,y:(x,y))
    a=m(130,280);d=m(130,220);print('elemento',ev("([x,y])=>{const e=document.elementFromPoint(x,y);return e.id+'.'+e.className}",list(a)))
    p0=ev("BX.Player.pos.slice()");T('touchStart',[a]);g.wait_for_timeout(60);T('touchMove',[d]);g.wait_for_timeout(100);print(ev("[BX.Game.state,BX.Game.free,BX.Input.mx,BX.Input.mz]"));ev("T.step(60)");print('mover',p0,ev("BX.Player.pos.slice()"),ev("[BX.Input.mx,BX.Input.mz]"))
    l=m(600,200);l2=m(660,200);T('touchStart',[d,l]);g.wait_for_timeout(60);y=ev("BX.Camera.yaw");T('touchMove',[d,l2]);g.wait_for_timeout(100);ev("T.step(3)");print('camara',y,ev("BX.Camera.yaw"));T('touchEnd',[])
    for q in('.b1','.b2','.b3','.b4','.b5','#use','[data-a=pause]','[data-a=bag]'):
        L=g.locator(q)
        if L.count() and L.first.is_visible():
            r=L.first.bounding_box();print(q,[round(v) for v in r.values()],ev("([x,y,q])=>!!document.elementFromPoint(x,y)?.closest(q)",[r['x']+r['width']/2,r['y']+r['height']/2,q]))
        else:print(q,'no visible')
    ev("BX.Game.draw(1/60)");g.screenshot(path=f'shots/t{w}.png');b.close()
