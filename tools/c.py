import sys;sys.path.insert(0,'tools')
from t import *;import cv2,numpy as np
with sync_playwright() as p:
    b,g=open_(p,'view2.html',900,560);g.wait_for_function('window.ready',timeout=120000);out=[]
    def s(js,cam,at=None,fov=.7):
        g.evaluate(js);d=g.evaluate("s=>{const r=shot(...s);return document.getElementById('c').toDataURL('image/jpeg',.92)}",[cam,at,fov]);out.append(cv2.imdecode(np.frombuffer(base64.b64decode(d.split(',')[1]),np.uint8),1))
    s("step(60)",[0,1.5,-26],[0,.85,-20]);s("0",[-2.9,1.5,-22.6],[-2.2,1.05,-20],.75)
    s("0",[-1.0,1.1,-17.6],[-2.2,.9,-20],.75);s("ch[0].v=6;ch[0].gT=99;step(47,c=>{if(c===ch[0])c.v=6;else c.g=1})",[0,1.2,-25],[0,.85,-20])
    s("step(6,c=>{})",[-4.8,1.0,-20],[-2.2,.85,-20],.75);s("ch[0].v=0;ch[0].gr=false;ch[0].vy=5;ch[1].gr=false;ch[1].vy=-5;ch[2].do('atk1',.5);ch[3].do('atk3',.55);step(15,c=>{})",[0,1.2,-25],[0,.85,-20])
    cv2.imwrite('shots/v.jpg',np.vstack([np.hstack(out[i:i+2]) for i in(0,2)]))
