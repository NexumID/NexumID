from html.parser import HTMLParser
from urllib.request import urlopen
from urllib.parse import urljoin,urlsplit
import json
home='https://epictvparaiphone.top/iphone/'
class Parser(HTMLParser):
    def handle_starttag(self,tag,attrs):
        d=dict(attrs)
        if tag=='link' and 'manifest' in d.get('rel','').split():
            url=urljoin(home,d['href'])
            if urlsplit(url).netloc==urlsplit(home).netloc and url.startswith('https:'):
                with urlopen(url,timeout=15) as res:
                    data=json.load(res)
                    print('Manifest',res.status,str({k:data.get(k) for k in ['name','display','start_url','scope']})[:300], [i.get('sizes') for i in data.get('icons',[])][:8])
try:
    with urlopen(home,timeout=15) as res:
        print('Homepage',res.status)
        Parser().feed(res.read(2000000).decode(errors='replace'))
except Exception as e: print('Manifest unavailable',str(e)[:180])
