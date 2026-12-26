import sys;sys.path.insert(0,'tools')
from bot import *
with sync_playwright() as p:
    b,g=open_(p,'index.html',400,200);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);g.evaluate(BOT);ev=g.evaluate
    ev("BX.Game.load(null);BX.Player.place(-27.5,0,-51,3.14);T.step(3);BX.Player.inv=1e9")
    for q in("[-27.5,-60,{r:.4}]","[-27.5,-71,{r:.4}]","[-27.5,-73.2,{r:.4}]","[-25.6,-73.2,{r:.3}]","[-25.6,-60,{r:.4}]","[-25.6,-52.8,{r:.4}]","[-27.5,-52.8,{r:.3}]","[-27.5,-73.2,{r:.4}]","[-25.6,-73.2,{r:.3}]","[-25.6,-52.8,{r:.4}]","[-29,-52.8,{r:.4}]","[-33,-52.8,{r:.4}]"):
        print(q,ev(f"T.walk(...{q.replace('r','r')})") if 0 else ev(f"(()=>{{const q={q};q[2].max=7;return T.walk(...q)}})()"),ev("BX.Player.pos.map(v=>+v.toFixed(2))"))
