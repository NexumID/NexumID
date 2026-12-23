"""Cambios de la 2.5.1 a 2.5.6 sobre la base 2.4.7 (ver Watch.java y Priv.java)."""
import re,shutil
from pathlib import Path
NAME='Lcl/nexumid/Priv;->name(LP1/r;)Ljava/lang/String;'
def apply(root,rep):
 S='smali/'
 def sub(file,pat,new,n=1):
  p=root/file;s=p.read_text()
  s,k=re.subn(pat,new,s)
  assert k==n,(file,pat,k)
  p.write_text(s)
 # --- Reproductor ---
 rep(S+'D2/e.smali','invoke-static {}, LP1/o;->a()Lv2/r;','invoke-static {v0}, Lcl/nexumid/Watch;->client(Landroid/app/Activity;)Lv2/r;')
 rep(S+'D2/e.smali','new-instance v9, LQ1/W;','invoke-static {}, Lcl/nexumid/Watch;->control()Ld0/k;\n\n    move-result-object v7\n\n    new-instance v9, LQ1/W;')
 sub(S+'Q1/N.smali',r'(\.method public final t\(LV/H;\)V\n    \.locals \d+\n)',r'\1\n    invoke-static {p1}, Lcl/nexumid/Watch;->error(LV/H;)V\n')
 LA=S+'com/nexumid/iptv/ui/LiveActivity.smali'
 sub(LA,r'(\.method public final A\(LP1/m;\)V\n    \.locals \d+\n)',r'\1\n    invoke-static {}, Lcl/nexumid/Vlc;->stop()V\n')
 sub(LA,r'(\.method public final x\(LP1/m;Ljava/lang/String;\)V\n    \.locals \d+\n)',r'\1\n    invoke-static/range {p0 .. p1}, Lcl/nexumid/Vlc;->direct(Lcom/nexumid/iptv/ui/LiveActivity;LP1/m;)Z\n\n    move-result v0\n\n    if-eqz v0, :nx_normal\n\n    return-void\n\n    :nx_normal\n')
 # --- Datos de la cuenta fuera de la vista del cliente ---
 for f,n in [('O1/b',1),('Q1/s',1),('Q1/w',2),('com/nexumid/iptv/ui/HomeActivity',1),('Q1/S',1),('Q1/s0',1)]:
  sub(S+f+'.smali',r'iget-object (\w+), (\w+), LP1/r;->a:Ljava/lang/String;',r'invoke-static {\2}, '+NAME+r'\n\n    move-result-object \1',n)
 rep(S+'O1/b.smali','iget-object v2, v9, LP1/r;->c:Ljava/lang/String;','const-string v2, "Activa"')
 rep(S+'Q1/s.smali','iget-object v0, p2, LP1/r;->b:Ljava/lang/String;','const-string v0, "NexumID IPTV"')
 rep(S+'Q1/s.smali','iget-object p2, p2, LP1/r;->c:Ljava/lang/String;','const-string p2, "Guardada"')
 rep(S+'Q1/s0.smali','iget-object v0, v0, LP1/r;->b:Ljava/lang/String;','const-string v0, "NexumID IPTV"')
 rep(S+'Q1/s0.smali','"Servidor: "','"Servicio: "')
 rep(S+'Q1/s0.smali','"Usuario: "','"Vence: "')
 rep(S+'Q1/s0.smali','iget-object v0, p1, LP1/a;->a:Ljava/lang/String;','invoke-static {p1}, Lcl/nexumid/Priv;->expiry(LP1/a;)Ljava/lang/String;\n\n    move-result-object v0')
 rep(S+'Q1/w.smali','iget-object v1, p1, LP1/a;->a:Ljava/lang/String;','const-string v1, ""')
 rep(S+'com/nexumid/iptv/ui/LoginActivity.smali','iget-object v6, v6, LP1/r;->b:Ljava/lang/String;','const-string v6, ""')
 for f,n in [('T',3),('g0',1),('M',1),('k',1)]:
  sub(S+'Q1/'+f+'.smali',r'invoke-virtual \{(\w+)\}, Ljava/lang/Throwable;->getMessage\(\)',r'invoke-static {\1}, Lcl/nexumid/Priv;->message(Ljava/lang/Throwable;)',n)
 sub(S+'O1/h.smali',r'(\.method public static c\(Lh/m;Ljava/lang/String;.*\n    \.locals \d+\n)',r'\1\n    invoke-static/range {p1 .. p1}, Lcl/nexumid/Priv;->scrub(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object p1\n')
 # --- Versión visible (la base decía 2.4.7) ---
 rep(S+'O1/h.smali','2.4.7 (24)','2.5.6 (33)')
 for f in ['O1/b','Q1/G0','com/nexumid/iptv/ui/HomeActivity','com/nexumid/iptv/ui/SettingsActivity']:
  rep(S+f+'.smali','2.4.7','2.5.6')
 # --- Aspecto: solo degradados y bordes, sin imágenes nuevas ---
 here=Path(__file__).resolve().parent
 for x in ['nx_row','nx_pill','glass_card']:
  shutil.copyfile(here/('res/'+x+'.xml'),root/('res/drawable/'+x+'.xml'))
 rep('res/layout/item_setting.xml','@drawable/bg_item','@drawable/nx_row')
 rep('res/layout/item_setting.xml','android:layout_marginBottom="3.0dip" android:minHeight="50.0dip"','android:layout_marginBottom="6.0dip" android:minHeight="54.0dip"')
 rep('res/layout/item_setting.xml','android:textSize="15.0sp"','android:fontFamily="sans-serif-medium" android:textSize="15.0sp"')
 rep('res/layout/item_channel.xml','android:textSize="14.0sp"','android:fontFamily="sans-serif-medium" android:textSize="15.0sp"')
 L='res/layout/live_player_layer.xml'
 rep(L,'android:textSize="12.0sp" android:textColor="@color/text" android:layout_gravity="bottom|center" android:id="@id/tvStatus" android:background="@drawable/bg_badge" android:paddingTop="4.0dip" android:paddingBottom="4.0dip"','android:fontFamily="sans-serif-medium" android:textSize="13.0sp" android:textColor="@color/text" android:layout_gravity="bottom|center" android:id="@id/tvStatus" android:background="@drawable/nx_pill" android:paddingTop="7.0dip" android:paddingBottom="7.0dip"')
 rep(L,'android:layout_marginBottom="10.0dip" android:paddingStart="10.0dip" android:paddingEnd="10.0dip"','android:layout_marginBottom="14.0dip" android:paddingStart="18.0dip" android:paddingEnd="18.0dip"')
 rep(L,'android:indeterminateTint="@color/primary"','android:indeterminateTint="@color/cyan"')
 # --- Descargas de películas y capítulos ---
 M='AndroidManifest.xml'
 rep(M,'<uses-permission android:name="android.permission.INTERNET"/>','<uses-permission android:name="android.permission.INTERNET"/>\n    <uses-permission android:maxSdkVersion="28" android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>')
 sub(M,r'(<activity android:exported="false" android:name="com\.nexumid\.iptv\.ui\.VodDetailActivity"/>)',r'\1\n        <receiver android:exported="true" android:name="cl.nexumid.Descargas">\n            <intent-filter>\n                <action android:name="android.intent.action.DOWNLOAD_COMPLETE"/>\n            </intent-filter>\n        </receiver>')
 b='<Button android:id="@+id/btnDownload" android:text="▼  Descargar" style="@style/Btn" '
 p='res/layout/activity_vod_detail.xml'
 sub(p,r'(<Button android:id="@id/btnFav"[^>]*/>\s*</LinearLayout>)',lambda m:m.group(1)+'\n            '+b+'android:layout_width="wrap_content" android:layout_marginTop="12.0dip" />')
 sub('res/layout-port/activity_vod_detail.xml',r'(<Button android:id="@id/btnFav"[^>]*/>)',lambda m:m.group(1)+'\n            '+b+'android:layout_width="fill_parent" android:layout_marginTop="10.0dip" />')
 sub('res/layout/activity_series_detail.xml',r'(<Button android:id="@id/btnFav"[^>]*/>)',lambda m:m.group(1)+'\n            '+b+'android:layout_width="fill_parent" android:layout_marginTop="10.0dip" />')
 # En vertical va en su propia fila, sobre las temporadas.
 sub('res/layout-port/activity_series_detail.xml',r'(<androidx\.recyclerview\.widget\.RecyclerView android:id="@id/rvSeasons")',lambda m:b+'android:layout_width="fill_parent" android:layout_marginTop="10.0dip" />\n        '+m.group(1))
 sub(S+'Q1/t0.smali',r'(\.method public final onLongClick\(Landroid/view/View;\)Z\n    \.locals \d+\n)',r"""\1
    iget-object v0, p0, LQ1/t0;->h:LQ1/w0;

    iget-object v1, p0, LQ1/t0;->i:LQ1/v0;

    invoke-virtual {v0, v1}, LQ1/w0;->d(LQ1/v0;)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, v0, LQ1/w0;->i:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lcl/nexumid/Descargas;->hold(Landroid/view/View;Ljava/util/List;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :nx_normal

    return v0

    :nx_normal
""")
 # --- Idioma y subtítulos en películas y series ---
 sub('res/layout/activity_player.xml',r'(<TextView [^>]*android:id="@id/tvSeek")',lambda m:'<Button android:id="@+id/btnTracks" android:text="Idioma y subtítulos" android:layout_gravity="end|top" android:layout_width="wrap_content" android:layout_marginTop="14.0dip" android:layout_marginEnd="24.0dip" style="@style/Btn" />\n    '+m.group(1))
 rep('res/layout/activity_player.xml','android:singleLine="true" android:paddingStart="36.0dip" android:paddingEnd="36.0dip"','android:singleLine="true" android:paddingStart="36.0dip" android:paddingEnd="230.0dip"')
 sub(S+'com/nexumid/iptv/ui/PlayerActivity.smali',r'(\.method public final dispatchKeyEvent\(Landroid/view/KeyEvent;\)Z\n    \.locals \d+\n)',r"""\1
    invoke-static/range {p0 .. p1}, Lcl/nexumid/Pistas;->key(Lcom/nexumid/iptv/ui/PlayerActivity;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :nx_normal

    return v0

    :nx_normal
""")
 # Sin esto, al cambiar el texto de la descarga la fila de botones se descuadra.
 rep('res/layout/activity_vod_detail.xml','<LinearLayout android:orientation="horizontal" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginTop="20.0dip">','<LinearLayout android:baselineAligned="false" android:orientation="horizontal" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginTop="20.0dip">')
 # --- Cartel de novedades: horizontal y vertical. Subir CARTEL al versionCode para que salga otra vez. ---
 CARTEL=33
 shutil.copyfile(here/'res/whatsnew_cartel.jpg',root/'res/drawable-nodpi/whatsnew_cartel.jpg')
 port=root/'res/drawable-port-nodpi';port.mkdir(exist_ok=True)
 shutil.copyfile(here/'res/port/whatsnew_cartel.jpg',port/'whatsnew_cartel.jpg')
 rep(S+'com/nexumid/iptv/ui/HomeActivity.smali','const-string v1, "whatsnew_seen"','const-string v1, "whatsnew_seen"\n\n    const/16 v2, '+hex(CARTEL))
