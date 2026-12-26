import cv2,numpy as np
im=cv2.imread('/tmp/claude-tool-results/ea80a869-03f9-5839-9ed3-06fb193e542d/mcp-remote-browser-blob-1798321413846-et92ml-0441acb4.jpg');print(im.shape)
s=1920/im.shape[1]*0.2470 # m por px
cx,cy=755*im.shape[1]/1527,411*im.shape[1]/1527;S=6.4;A=np.deg2rad(7.6)
c,sn=np.cos(A),np.sin(A)
# mundo (x este,z sur) -> px: rota
W,H=1700,1560;ox,oz=-132,-122
g=np.mgrid[0:H,0:W].astype(np.float32);X=g[1]/S+ox;Z=g[0]/S+oz
px=((X*c-Z*sn)/s+cx).astype(np.float32);py=((X*sn+Z*c)/s+cy).astype(np.float32)
o=cv2.remap(im,px,py,cv2.INTER_CUBIC,borderValue=(60,60,60))
for v in range(-130,140,10):
    x=int((v-ox)*S);z=int((v-oz)*S);t=2 if v%50==0 else 1
    cv2.line(o,(x,0),(x,H),(255,0,0) if v%50==0 else (200,160,160),t);cv2.line(o,(0,z),(W,z),(255,0,0) if v%50==0 else (200,160,160),t)
    cv2.putText(o,str(v),(x+2,12),0,.42,(0,0,200),1);cv2.putText(o,str(v),(2,z-2),0,.42,(0,0,200),1)
cv2.imwrite('shots/map.png',o)
