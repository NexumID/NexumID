# Recorrido completo: juega todas las misiones con entradas reales de combate
import sys;sys.path.insert(0,'tools')
from t import *;import cv2,numpy as np
from bot import *
if __name__=='__main__':
  with sync_playwright() as p:
    b,g=open_(p,'index.html',960,480);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);g.evaluate(BOT);sh=[]
    ev=lambda s:g.evaluate(s)
    def shot(d=1):ev("BX.Game.tick(1/60);BX.Game.draw(1/60)");g.screenshot(path='shots/f.png');sh.append(cv2.imread('shots/f.png'))
    ev("BX.Game.load(null);T.step(40)");print('a Nora',ev("T.path([[30,-2.5],[12,-2],[7.5,14],[4.6,17]])"));print(ev("T.talk()"),ev("T.st()"))
    print('segunda charla',ev("T.talk()"),ev("T.st()"))
    print('orfeon',ev("T.path([[-7,14],[-10,19],[-14,21.5]])"),ev("T.fight(14)"),ev("T.path([[-17.4,21.5],[-21,21.5]])"));shot();print(ev("T.st()"))
    print('mirador',ev("T.path([[-12,12],[-14,-2],[-30,-4],[-30,-40],[-26,-49.5],[-27.5,-51],[-27.5,-71,{r:.4}],[-27.5,-73.2,{r:.4}],[-25.6,-73.2,{r:.3}],[-25.6,-52.8,{r:.4}],[-27.5,-52.8,{r:.3}],[-27.5,-73.2,{r:.4}],[-25.6,-73.2,{r:.3}],[-25.6,-52.8,{r:.4}],[-29,-52.8,{r:.4}],[-32,-54]])"),ev("T.st()"));shot();print(ev("T.fight(20)"),ev("T.path([[-40,-67]])"),ev("T.st()"));shot()
    ev("P=BX.Player;P.place(6,0,-60,3);T.step(5)");print('merced',ev("T.path([[5,-122],[12,-140],[20,-150]])"),ev("T.fight(20)"),ev("T.path([[32.6,-153.5]])"),ev("T.st()"));shot()
    ev("P.place(44,0,-30.6,-1.5);BX.Camera.yaw=-1.5;T.step(5)");print('tano',ev("T.path([[40.2,-30.6]])"),ev("T.talk()"),ev("T.st()"));ev("BX.UI.shop();T.step(2)");shot();ev("BX.UI.close()")
    ev("P.place(26,0,-74,1.5);P.s.hp=P.max();T.step(5)");print('instituto',ev("T.path([[40,-74],[48,-76],[54,-80]])"),ev("T.fight(26)"),ev("T.path([[57,-92]])"),ev("T.st()"));shot()
    ev("P.place(38.9,0,-30.6,1.5);T.step(5)");print('devolver',ev("T.path([[40.6,-30.6]])"),ev("T.talk()"),ev("T.st()"))
    ev("P.place(-40,0,47,-1);P.s.hp=P.max();T.step(5)");print('tunel',ev("T.path([[-42.6,46]])"),ev("T.use()"));g.wait_for_timeout(1200);ev("T.step(30)");print(ev("T.st()"));shot()
    ev("window.C=(c,r)=>BX.World.tun(c,r)");print('cueva',ev("T.path([C(2,1),C(4,1),C(4,4)])"),ev("T.fight(14)"),ev("T.st()"),ev("T.path([[...C(4,5)],[...C(3,5)]])"),ev("T.fight(20)"),ev("T.st()"));shot()
    print('baliza',ev("T.path([[C(2,4)[0]+.3,C(2,4)[1]-.4]])"),ev("T.use()"));g.wait_for_timeout(1500);ev("T.step(10)");print(ev("T.st()"))
    print('valvula sur',ev("T.path([C(3,5),[C(4,5)[0],C(4,5)[1]],[C(4,7)[0]*1,C(4,6)[1]]])"),ev("T.path([C(8,5),C(8,7),C(5,7),[C(4,7)[0],C(4,7)[1]+.6]])"),ev("T.use()"))
    print('valvula norte',ev("T.path([C(10,7),C(10,5),C(11,5),C(11,1),[C(12,1)[0],C(12,1)[1]-.6]])"),ev("T.use()"),ev("T.fight(12)"),ev("T.path([C(11,1),C(11,3),C(16,3),C(16,4),C(17,4),C(18,4)])"),ev("T.fight(12)"),ev("T.st()"),ev("BX.Quests.st.secret"));shot()
    print('salida',ev("T.path([C(17,4),C(16,4),C(16,7),C(17,7)])"),ev("T.use()"));g.wait_for_timeout(1200);ev("T.step(20)");print(ev("T.st()"))
    print('industrial',ev("T.fight(24)"),ev("T.st()"));ev("P.s.hp=P.max();P.s.bag.sopaipilla=3");print('jefe',ev("T.path([[74,97],[80,94]])"),ev("T.step(200)"));shot()
    for i in range(6):
        r=ev("T.fight(40,30)");print(r,ev("(BX.Enemies.list.find(e=>e.k==='guardian')||{hp:0}).hp"));shot() if i==1 else 0
        if r['hp']<=0 or not ev("BX.Enemies.list.some(e=>e.k==='guardian'&&!e.dead)"):break
    g.wait_for_timeout(300);ev("T.step(200)");print(ev("T.st()"))
    ev("P.dead=0;P.ch.mode=null;P.s.hp=P.max();P.place(5,0,36,0);BX.UI.screen('play');BX.Game.busy=false;T.step(10)");print('portal',ev("T.path([[1.5,34.5]])"),ev("T.use()"));ev("T.step(420)");shot();ev("T.step(500)");print(ev("T.st()"));shot()
    print('guardado',ev("JSON.stringify(BX.Save.get()).slice(0,600)"));ev("BX.UI.close();BX.UI.bag();T.step(2)");shot()
    H=[np.hstack((sh+[sh[0]*0])[i:i+2]) for i in range(0,len(sh),2)];cv2.imwrite('shots/v.jpg',cv2.resize(np.vstack(H),None,fx=.8,fy=.8,interpolation=cv2.INTER_AREA));print(len(sh))
