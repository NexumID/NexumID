import sys;sys.path.insert(0,'tools')
from bot import *
with sync_playwright() as p:
    b,g=open_(p,'index.html',640,320);W=lambda:g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);W();ev=g.evaluate;ev(BOT);ev("BX.Game.draw=()=>{}")
    ev("""BX.Game.load(null);Object.assign(BX.Quests.st,{main:{e:'activa',p:3,f:[0,1,2]},boss:0});BX.Player.s.lv=3;BX.Player.s.hp=BX.Player.max();BX.Quests.gate(true,true);BX.Enemies.list.filter(e=>e.k!=='guardian').forEach(e=>e.dead=9);BX.Player.place(82,0,92,1.5)""")
    print('quieto ante el jefe',ev("(()=>{const o=[];for(let i=0;i<40;i++){T.step(60);o.push(BX.Player.s.hp|0);if(BX.Player.dead)break}return o})()"));g.wait_for_timeout(300);ev("T.step(300)");print('tras caer',ev("T.st()"));g.wait_for_timeout(300)
    if ev("document.body.dataset.s")=='dead':g.click('#rev');g.wait_for_timeout(200);print('revive',ev("T.st()"))
    ev("BX.Game.load(null);Object.assign(BX.Quests.st,{mika:{e:'activa',p:3}});BX.NPC.place();BX.Player.s.fr=200;BX.Player.place(-5,0,17.5,0);T.step(10)");print('mika',ev("T.talk()"),ev("T.st()"))
    ev("BX.Player.place(40.2,0,-30.6,1.5);T.step(10);T.use();for(let i=0;i<20&&document.body.dataset.s==='talk';i++){BX.UI.adv()}");print('tienda',ev("document.body.dataset.s"))
    if ev("document.body.dataset.s")=='shop':
        for q in('Punta','Forro','Antena'):g.locator('#sl button',has_text=q).first.click()
        print('mejoras',ev("JSON.stringify([BX.Player.s.up,BX.Player.s.fr])"));ev("BX.UI.close()")
    ev("BX.Player.place(10,0,-8,1);T.step(5);BX.Save.write()");a=ev("T.st()");g.reload();W();ev(BOT);g.click('#cont');ev("T.step(3)");g.wait_for_timeout(1500);ev("T.step(3)");print('guardado ',a);print('continuar',ev("T.st()"),ev("JSON.stringify(BX.Player.s.up)"))
    b.close()
