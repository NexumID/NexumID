import sys;sys.path.insert(0,'tools')
from t import *;import cv2,numpy as np,json
SH=json.loads(sys.argv[1]);out=[]
with sync_playwright() as p:
    b,g=open_(p,'view.html',1100,560);g.wait_for_function('window.ready',timeout=120000)
    for s in SH:
        d=g.evaluate("s=>{const r=shot(...s);return [JSON.stringify(r),document.getElementById('c').toDataURL('image/jpeg',.9)]}",s);print(d[0]);out.append(cv2.imdecode(np.frombuffer(base64.b64decode(d[1].split(',')[1]),np.uint8),1))
rows=[np.hstack(out[i:i+2]) for i in range(0,len(out)-1,2)] if len(out)>1 else out
cv2.imwrite('shots/v.jpg',np.vstack(rows))
