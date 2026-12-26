import base64,sys
from playwright.sync_api import sync_playwright
A=['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader','--ignore-gpu-blocklist']
def open_(p,url,w=1280,h=640,mobile=False):
    b=p.chromium.launch(args=A);c=b.new_context(viewport={'width':w,'height':h},has_touch=mobile,is_mobile=mobile);g=c.new_page()
    g.on('console',lambda m:print('LOG',m.type,m.text[:1500]));g.on('pageerror',lambda e:print('ERR',e.stack[:900]))
    g.goto('file:///home/claude/rpg/www/'+url);return b,g
