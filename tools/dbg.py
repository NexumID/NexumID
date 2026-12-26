import sys;sys.path.insert(0,'tools')
from t import *
with sync_playwright() as p:
    b,g=open_(p,'view.html',600,300);g.wait_for_function('window.ready',timeout=120000)
    print(g.evaluate("""()=>{shot([3,2.2,-24],[0,5,10]);const R=BX.R,M=BX.M,gl=R.gl;const f=p=>{const m=R.shM,w=[0,0,0];return M.pt(m,p)};
    const s=gl.checkFramebufferStatus(gl.FRAMEBUFFER);return JSON.stringify({sun:R.env.sun,a:f([0,0,-24]),b:f([0,8,-24]),c:f([10,0,-10]),m:[...R.shM].map(v=>+v.toFixed(3)),s,en:[gl.getParameter(gl.DEPTH_WRITEMASK),gl.getParameter(gl.DEPTH_TEST)]})}"""))
