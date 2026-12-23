from pathlib import Path
import sys,shutil
root=Path(sys.argv[1])
def rep(file,a,b,n=1):
 p=root/file;s=p.read_text()
 assert s.count(a)==n,(file,a,s.count(a))
 p.write_text(s.replace(a,b))
pkg='com.nexumid.iptv'
for tail,n in [('" platformBuild',1),('.DYNAMIC_RECEIVER',2),('.files"',1),('.androidx-startup"',1)]:
 rep('AndroidManifest.xml',pkg+tail,pkg+'.sbc'+tail,n)
rep('apktool.yml','versionCode: 24','versionCode: 31')
rep('apktool.yml','versionName: 2.4.7','versionName: 2.5.4')
rep('res/values/strings.xml','name="app_name">NexumID IPTV<','name="app_name">NexumID IPTV SBC<')
# Fondo remoto solo en el menú principal: TV en vivo, Películas y Series.
homes=sorted(root.glob('res/layout*/activity_home.xml'))
assert len(homes)==2,homes
for path in homes:
 rep(path.resolve(),'android:src="@drawable/brand_bg"','android:tag="nxSeason" android:src="@drawable/brand_bg"')
app='smali/com/nexumid/iptv/App.smali'
line='invoke-super/range {p0 .. p0}, Landroid/app/Application;->onCreate()V'
rep(app,line,line+'\n    invoke-static/range {p0 .. p0}, Lcl/nexumid/Season;->install(Landroid/app/Application;)V')
for path,n in [('P1/h',2),('P1/u',1),('Q1/J0',1)]:
 rep('smali/'+path+'.smali','gerardogalazveliz26-cloud/smart-box-connect','NexumID/NexumID',n)
# HTTP 404 follows the other network errors, with the existing raw fallback and expiry checks.
rep('smali/P1/h.smali','const/16 v4, 0x194','const/16 v4, -0x1')
for path in ['G0','e']:
 rep('smali/Q1/'+path+'.smali',', 0x18\n',', 0x1f\n')
# Logo NexumID IPTV de la cabecera (menú, acceso, activación y modo).
logo=root/'res/drawable-nodpi/brand_wordmark.png'
assert logo.is_file(),logo
shutil.copyfile(Path(__file__).resolve().parent/'res/brand_wordmark.png',logo)
# 2.5.1: reproductor, privacidad y retoque visual.
sys.path.insert(0,str(Path(__file__).resolve().parent))
import patch_251
patch_251.apply(root,rep)
