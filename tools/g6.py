import sys;sys.path.insert(0,'tools')
from bot import *
with sync_playwright() as p:
    b,g=open_(p,'index.html',640,320);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);ev=g.evaluate;ev(BOT);ev("BX.Game.draw=()=>{}")
    for n in range(5):
        ev("""BX.Game.load(null);for(let i=0;i<20;i++)BX.UI.dl&&BX.UI.adv();Object.assign(BX.Quests.st,{main:{e:'activa',p:3,f:[0,1,2]},boss:0});P=BX.Player;P.s.lv=3;P.s.hp=P.max();P.s.bag.sopaipilla=3;BX.Quests.gate(true,true);BX.Enemies.list.filter(e=>e.k!=='guardian').forEach(e=>e.dead=9);P.place(80,0,94,1.5);T.step(200)""")
        t=0;r={}
        for i in range(8):
            r=ev("T.fight(40,30)");t+=r['t']
            if r['hp']<=0 or not ev("BX.Enemies.list.some(e=>e.k==='guardian'&&!e.dead)"):break
        print(n,round(t),'s',r,'jefe',ev("(BX.Enemies.list.find(e=>e.k==='guardian')||{hp:0}).hp"),ev("[P.max(),P.s.bag.sopaipilla,document.body.dataset.s]"));g.wait_for_timeout(200)
    b.close()
