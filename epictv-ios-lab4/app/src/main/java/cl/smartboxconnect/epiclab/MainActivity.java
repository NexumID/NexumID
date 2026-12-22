package cl.smartboxconnect.epiclab;

import android.app.*;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Bundle;
import android.view.*;
import android.webkit.*;
import android.widget.*;
import java.util.ArrayDeque;

public final class MainActivity extends Activity {
    static final String HOME = "https://epictvparaiphone.top/iphone/";
    static final String SAFARI = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1";
    final ArrayDeque<String> events = new ArrayDeque<>();
    FrameLayout root;
    WebView browser;
    Button lab;
    View movie;
    WebChromeClient.CustomViewCallback exit;
    boolean ios;
    String approved;
    TextView origin;
    AlertDialog prompt;
    long touched = -10000;
    static String host(Uri uri) {
        try {
            java.net.URI parsed = new java.net.URI(uri.toString());
            String name = parsed.getHost();
            if (!"https".equalsIgnoreCase(parsed.getScheme()) || name==null ||
                parsed.getRawUserInfo()!=null || (parsed.getPort()!=-1 && parsed.getPort()!=443)
                || !name.equalsIgnoreCase(uri.getHost())) return null;
            return name.toLowerCase(java.util.Locale.ROOT);
        } catch(Exception e) { return null; }
    }
    static boolean internal(String name) {
        return name!=null && name.equals("epictvparaiphone.top");
    }
    void ask(Uri uri, String name) {
        if(isFinishing() || isDestroyed() || (prompt!=null && prompt.isShowing())) return;
        record("Confirmación HTTPS · " + name);
        prompt = new AlertDialog.Builder(this).setTitle("Enlace externo")
            .setMessage("Destino HTTPS\n"+name+"\n\nEn LAB4 se mantiene el perfil actual. El navegador del teléfono usa su propio perfil.")
            .setPositiveButton("Abrir en LAB4",(d,i)->{
                approved=name;
                record("Autorizado · "+name);
                browser.loadUrl(uri.toString());
            }).setNeutralButton("Navegador",(d,i)->{
                try {
                    startActivity(new android.content.Intent(android.content.Intent.ACTION_VIEW,uri)
                        .addCategory(android.content.Intent.CATEGORY_BROWSABLE));
                } catch(RuntimeException e){ record("Sin aplicación compatible"); }
            }).setNegativeButton("Cancelar",(d,i)->record("Cancelado · "+name)).show();
    }

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        root = new FrameLayout(this);
        root.setBackgroundColor(0xff071421);
        setContentView(root);
        lab = new Button(this);
        lab.setTextColor(0xff60ebff);
        lab.setTextSize(12);
        lab.setPadding(0,0,0,0);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xe5091b2a);
        bg.setStroke(dp(1),0xff48c9e9);
        bg.setCornerRadius(dp(24));
        lab.setBackground(bg);
        lab.setContentDescription("Smartboxconnect · Perfiles y diagnóstico");
        lab.setOnLongClickListener(v -> {
            lab.setY(lab.getY()>root.getHeight()*.3f?dp(8):root.getHeight()*.5f);
            return true;
        });
        lab.setOnClickListener(v -> menu());
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(54),dp(48),Gravity.END|Gravity.CENTER_VERTICAL);
        lp.rightMargin = dp(6);
        root.addView(lab, lp);
        origin = new TextView(this);
        origin.setBackgroundColor(0xff071421);
        origin.setTextColor(0xff60ebff);
        origin.setGravity(Gravity.CENTER);
        origin.setVisibility(View.GONE);
        root.addView(origin,new FrameLayout.LayoutParams(-1,dp(34),Gravity.TOP));
        open(getPreferences(0).getBoolean("ios",true));
    }

    int dp(int n) { return Math.round(getResources().getDisplayMetrics().density*n); }
    void record(String s) {
        s = android.text.format.DateFormat.format("HH:mm:ss",System.currentTimeMillis())+" "+s;
        if (events.size() == 80) events.removeLast();
        events.addFirst((ios ? "Safari UA" : "Android") + " · " + s);
    }
    void menu() {
        new AlertDialog.Builder(this).setTitle("Smartboxconnect · LAB4")
            .setItems(new String[]{"Android WebView" + (!ios?"  ✓":""),
                "Safari móvil · solo User-Agent" + (ios?"  ✓":""),
                "Diagnóstico", "Recargar", "Volver al inicio", "Limpiar registro","Ayuda de instalación","Cerrar guía del sitio"},
                (d,i) -> {
                    switch (i) {
                        case 0: case 1: open(i==1); break;
                        case 2: report(); break;
                        case 3: browser.reload(); break;
                        case 4: open(ios); break;
                        case 5: events.clear(); break;
                        case 6: help(); break;
                        case 7: closeGuide(); break;
                    }
                }).setNegativeButton("Cerrar", null).show();
    }
    void inspectPage() {
        WebView page=browser;
        if(page==null || !internal(host(Uri.parse(String.valueOf(page.getUrl()))))) return;
        page.evaluateJavascript("""
            (() => {
              const text=(document.body?.innerText || '').toLowerCase();
              const labels=['guárdala como app','no te sale la opción','instalar','safari','siguiente',
                'continuar','más tarde','ahora no','omitir','cerrar','en vivo','canales','vpn','solo en el celular',
                'pantalla de inicio','seguir','navegador','sin instalar','error','android'];
              const controls=[...document.querySelectorAll('button,a,[role=button]')].filter(e=>{
                const r=e.getBoundingClientRect();return r.width&&r.height&&e.contains(document.elementFromPoint(r.x+r.width/2,r.y+r.height/2))
              }).map(e=>(e.innerText||e.getAttribute('aria-label')||'').trim()).filter(t=>/^(cerrar|siguiente|continuar|omitir|ahora no|más tarde|listo|volver|entendido|canales|en vivo|aceptar|finalizar|salir|¿no te sale la opción[?])$/i.test(t));
              return [labels.filter(x=>text.includes(x)),controls];
            })()
            """,v->{
                if(page!=browser) return;
                record("Página · "+v);
                
            });
    }
    void closeGuide() {
        if(!internal(host(Uri.parse(String.valueOf(browser.getUrl()))))) return;
        browser.evaluateJavascript("""
            (() => {
              const visible=e=>{const r=e.getBoundingClientRect();
                if(!r.width||!r.height) return false;
                return e.contains(document.elementFromPoint(r.x+r.width/2,r.y+r.height/2));};
              if(!document.body.innerText.includes('Guárdala como app')) return false;
              const controls=[...document.querySelectorAll('button,a,[role=button],[aria-label],span,div')];
              const button=controls.find(el=>/^(cerrar|omitir|ahora no|más tarde|continuar sin instalar)$/i.test(
                (el.innerText || el.getAttribute('aria-label') || '').trim()) && visible(el));
              if(!button) return false;
              button.click(); return true;
            })()
            """,v->{
                record("Control de cierre visible · "+v);
                if(!"true".equals(v)) Toast.makeText(this,"Sin cierre visible. Consulta la ayuda del sitio.",Toast.LENGTH_LONG).show();
                browser.postDelayed(this::inspectPage,1500);
            });
    }
    void help() {
        new AlertDialog.Builder(this).setTitle("Guárdala como app")
            .setMessage("LAB4 ya está instalada en Android. Ábrela desde su ícono. Si el sitio muestra su guía para iPhone, consulta las opciones del sitio. Mantén pulsado el botón flotante para moverlo.")
            .setPositiveButton("Consultar ayuda del sitio",(d,i)->{
                if(!internal(host(Uri.parse(String.valueOf(browser.getUrl()))))) return;
                browser.evaluateJavascript("""
                    (() => {
                        const el=Array.from(document.querySelectorAll('a,button,[role=button],span,div'))
                          .find(e=>e.innerText?.trim()==='¿No te sale la opción?' && e.getClientRects().length);
                        if (!el) return false;
                        el.click(); return true;
                    })()
                    """,v->{
                        browser.postDelayed(this::inspectPage,1500);
                        if(!"true".equals(v)) Toast.makeText(this,"No hay ayuda visible en esta página",Toast.LENGTH_SHORT).show();
                    });
            }).setNegativeButton("Volver",null).show();
    }
    void report() {
        TextView t = new TextView(this);
        t.setPadding(dp(20),dp(12),dp(20),dp(12));
        t.setTextIsSelectable(true);
        android.content.pm.PackageInfo p = WebView.getCurrentWebViewPackage();
        t.setText("Smartboxconnect · Chromium " + (p==null?"":p.versionName)
            + "\n" + browser.getSettings().getUserAgentString()
            + "\n\nLos perfiles comparten cookies y almacenamiento. Safari solo cambia el UA.\n\n"
            + String.join("\n",events));
        ScrollView scroll = new ScrollView(this);
        scroll.addView(t);
        new AlertDialog.Builder(this).setTitle("Diagnóstico local").setView(scroll)
            .setPositiveButton("Cerrar",null).show();
    }
    void dispose() {
        hideMovie();
        WebView w = browser;
        browser = null;
        if (w!=null) {
            root.removeView(w);
            w.stopLoading();
            w.setWebChromeClient(null);
            w.setWebViewClient(new WebViewClient());
            w.destroy();
        }
    }
    void open(boolean safari) {
        dispose();
        approved=null;
        origin.setVisibility(View.GONE);
        ios = safari;
        getPreferences(0).edit().putBoolean("ios",ios).apply();
        lab.setText(ios?"iOS":"LAB");
        WebView w = browser = new WebView(this);
        root.addView(w,0,new FrameLayout.LayoutParams(-1,-1));
        w.setOnTouchListener((v,event)->{
            if(event.getActionMasked()==MotionEvent.ACTION_UP) touched=android.os.SystemClock.elapsedRealtime();
            return false;
        });
        WebSettings s = w.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        s.setMediaPlaybackRequiresUserGesture(true);
        s.setUseWideViewPort(true);
        if (ios) s.setUserAgentString(SAFARI);
        CookieManager.getInstance().setAcceptCookie(true);
        CookieManager.getInstance().setAcceptThirdPartyCookies(w,false);
        w.setWebViewClient(new WebViewClient(){
            @Override public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r) {
                Uri u = r.getUrl();
                String h=host(u);
                if(!r.isForMainFrame()) {
                    if(h==null) record("Marco bloqueado · "+u.getScheme());
                    return h==null;
                }
                boolean recent=android.os.SystemClock.elapsedRealtime()-touched<2000;
                String event=r.hasGesture()?"toque":r.isRedirect()?"redirección":recent?"tras toque":"automático";
                if(h==null) {
                    String scheme=u.getScheme();
                    if(scheme==null || !scheme.matches("[a-zA-Z0-9+.-]{1,32}")) scheme="otro";
                    record("Bloqueado · "+event+" · esquema "+scheme);
                    if(recent || r.hasGesture()) Toast.makeText(MainActivity.this,
                        "Enlace no compatible en LAB4 ("+scheme+")",Toast.LENGTH_LONG).show();
                    return true;
                }
                record(event+" · "+h);
                if(internal(h) || h.equals(approved)) return false;
                if("GET".equals(r.getMethod()) && (r.hasGesture() || recent || r.isRedirect())) ask(u,h);
                else record("Externo automático bloqueado · "+h);
                return true;
            }
            @Override public void onPageStarted(WebView v,String url,android.graphics.Bitmap icon) {
                String h=host(Uri.parse(url));
                boolean ext=!internal(h);
                if(!ext) approved=null;
                origin.setText(h==null?"Destino desconocido":h);
                origin.setVisibility(ext?View.VISIBLE:View.GONE);
                FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)v.getLayoutParams();
                lp.topMargin=ext?dp(34):0;
                v.setLayoutParams(lp);
            }
            @Override public void onReceivedSslError(WebView v,SslErrorHandler handler,SslError e) {
                handler.cancel();
                record("TLS rechazado · " + e.getPrimaryError());
            }
            @Override public void onReceivedHttpError(WebView v,WebResourceRequest r,WebResourceResponse res) {
                record("HTTP " + res.getStatusCode() + (r.isForMainFrame()?" página":" recurso"));
            }
            @Override public void onReceivedError(WebView v,WebResourceRequest r,WebResourceError e) {
                record("WebView " + e.getErrorCode() + (r.isForMainFrame()?" página":" recurso"));
            }
            @Override public void onPageFinished(WebView v,String url) {
                if (v!=browser) return;
                v.postDelayed(MainActivity.this::inspectPage,2500);
                v.evaluateJavascript(PROBE, value -> {
                    if(v==browser) record("Prueba JS " + value);
                });
            }
        });
        w.setWebChromeClient(new WebChromeClient(){
            @Override public boolean onConsoleMessage(ConsoleMessage m) {
                String msg = m.message();
                if(msg.matches("LAB4:media:(playing|waiting|stalled|error[0-4])"))
                    record(msg.substring(5));
                else if(m.messageLevel()==ConsoleMessage.MessageLevel.ERROR) {
                    String kind = "error";
                    for(String key:new String[]{"TypeError","SyntaxError","ReferenceError","RangeError","NotAllowedError","NotSupportedError"})
                        if(msg.contains(key)) kind=key;
                    record("JS " + kind + " · línea " + m.lineNumber());
                }
                return true;
            }
            @Override public void onShowCustomView(View v,CustomViewCallback cb) {
                if(movie!=null) { cb.onCustomViewHidden(); return; }
                movie=v;
                exit=cb;
                root.addView(v,new FrameLayout.LayoutParams(-1,-1));
                lab.setVisibility(View.GONE);
                root.setSystemUiVisibility(5894);
            }
            @Override public void onHideCustomView() { hideMovie(); }
        });
        record("Inicio");
        w.loadUrl(HOME);
    }

    static final String PROBE = """
        (() => {
          if (!window.__sbcLab2) {
            window.__sbcLab2 = true;
            for (const name of ['error','playing','waiting','stalled']) {
              document.addEventListener(name, e => {
                const m=e.target;
                if (m instanceof HTMLMediaElement)
                  console.info('LAB4:media:'+name+(name==='error'?(m.error?.code||0):''));
              },true);
            }
          }
          const v=document.createElement('video');
          return [document.body?.innerText.includes('Guárdala como app')?'Guía visible':'Sin guía al cargar',
            navigator.userAgent.includes('iPhone')?'UA iPhone':'UA Android',
            'HLS='+ (v.canPlayType('application/vnd.apple.mpegurl')||'sin indicar'),
            'MSE='+!!window.MediaSource,'EME='+!!navigator.requestMediaKeySystemAccess,
            'errores multimedia presentes='+[...document.querySelectorAll('video,audio')].filter(m=>m.error).length];
        })()
        """;
    void hideMovie() {
        if(movie==null) return;
        root.removeView(movie);
        movie=null;
        root.setSystemUiVisibility(0);
        lab.setVisibility(View.VISIBLE);
        WebChromeClient.CustomViewCallback cb=exit;
        exit=null;
        cb.onCustomViewHidden();
    }
    @Override public void onBackPressed() {
        if(movie!=null) hideMovie();
        else if(browser.canGoBack()) browser.goBack();
        else super.onBackPressed();
    }
    @Override protected void onPause() {
        browser.onPause();
        CookieManager.getInstance().flush();
        super.onPause();
    }
    @Override protected void onResume() { super.onResume(); browser.onResume(); }
    @Override protected void onDestroy() { dispose(); super.onDestroy(); }
}
