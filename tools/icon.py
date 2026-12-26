import sys;sys.path.insert(0,'tools')
from bot import *
with sync_playwright() as p:
    b,g=open_(p,'index.html',648,648);g.wait_for_function("document.body.dataset.s==='title'",timeout=180000);g.evaluate(BOT)
    g.evaluate("""BX.Game.load(null);BX.Player.place(3,0,-20,3.5);T.step(150);BX.Camera.cine=()=>({e:[1.9,1.7,-22.95],a:[3,1.27,-20],f:.6});BX.Camera.fov=.6;BX.Game.tick(1/60);BX.Game.draw(1/60);document.querySelectorAll('#stage>*:not(canvas)').forEach(s=>s.style.setProperty('display','none','important'));BX.Game.draw(1/60)""")
    g.screenshot(path='shots/icon.png');b.close()
i=cv2.imread('shots/icon.png');r='android/app/src/main/res/mipmap-xxxhdpi/'
cv2.imwrite(r+'ic_fondo.png',cv2.resize(i,(432,432),interpolation=3));cv2.imwrite(r+'ic_launcher.png',cv2.resize(i[108:540,108:540],(192,192),interpolation=3))
