import sys;sys.path.insert(0,'tools')
from t import *;import cv2,numpy as np
with sync_playwright() as p:
    b,g=open_(p,'index.html',1100,560);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);g.evaluate("BX.Game.manual=true")
    out=[]
    def run(s):g.evaluate(f"for(let i=0;i<{int(s*60)};i++)BX.Game.tick(1/60)")
    def shot():g.evaluate("BX.Game.draw(1/60)");g.screenshot(path='shots/f.png');out.append(cv2.imread('shots/f.png'))
    run(1);shot();g.evaluate("BX.Game.load(null)");run(.5);shot()
    g.evaluate("BX.Input.held.up=true;BX.Input.held.run=true");run(1.2);shot();g.evaluate("BX.Input.held={};BX.Player.place(-21,.92,14,0);BX.Camera.yaw=0");run(1.5);g.evaluate("BX.Input.down('attack')");run(.2);shot()
    g.evaluate("BX.Input.held={};BX.Player.place(3,0,15.5,0);BX.Camera.yaw=.2");run(.4);g.evaluate("BX.Input.down('use')");run(1.5);shot()
    g.evaluate("BX.UI.dl=null;BX.Game.busy=false;BX.UI.screen('play');BX.Player.inv=99;BX.Player.place(100,0,92,-1.5);BX.Camera.yaw=-1.57;BX.Quests.st.main={e:'activa',p:3,f:[0,1,2]}");run(3);shot()
    print(g.evaluate("JSON.stringify([BX.R.stats,BX.R.gl.getError(),BX.Player.pos])"))
    cv2.imwrite('shots/v.jpg',np.vstack([np.hstack(out[i:i+2]) for i in(0,2,4)]))
