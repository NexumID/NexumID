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
    static final String HOME = "https://epicplustv.com/";
    static final String SAFARI = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1";
    final ArrayDeque<String> events = new ArrayDeque<>();
    FrameLayout root;
    WebView browser;
    Button lab;
    View movie;
    WebChromeClient.CustomViewCallback exit;
    boolean ios;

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
        lab.setOnClickListener(v -> menu());
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(54),dp(48),Gravity.END|Gravity.CENTER_VERTICAL);
        lp.rightMargin = dp(6);
        root.addView(lab, lp);
        open(getPreferences(0).getBoolean("ios",false));
    }

    int dp(int n) { return Math.round(getResources().getDisplayMetrics().density*n); }
    void record(String s) {
        if (events.size() == 80) events.removeLast();
        events.addFirst((ios ? "Safari UA" : "Android") + " · " + s);
    }
    void menu() {
        new AlertDialog.Builder(this).setTitle("Smartboxconnect · LAB2")
            .setItems(new String[]{"Android WebView" + (!ios?"  ✓":""),
                "Safari móvil · solo User-Agent" + (ios?"  ✓":""),
                "Diagnóstico", "Recargar", "Volver al inicio", "Limpiar registro"},
                (d,i) -> {
                    switch (i) {
                        case 0: case 1: open(i==1); break;
                        case 2: report(); break;
                        case 3: browser.reload(); break;
                        case 4: open(ios); break;
                        case 5: events.clear();
                    }
                }).setNegativeButton("Cerrar", null).show();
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
        ios = safari;
        getPreferences(0).edit().putBoolean("ios",ios).apply();
        lab.setText(ios?"iOS":"LAB");
        WebView w = browser = new WebView(this);
        root.addView(w,0,new FrameLayout.LayoutParams(-1,-1));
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
                String h = u.getHost();
                boolean ok = "https".equalsIgnoreCase(u.getScheme()) && h!=null
                    && (!r.isForMainFrame() || h.equalsIgnoreCase("epicplustv.com")
                    || h.toLowerCase(java.util.Locale.ROOT).endsWith(".epicplustv.com"));
                if (!ok) record("Navegación externa bloqueada por LAB2");
                return !ok;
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
                v.evaluateJavascript(PROBE, value -> {
                    if(v==browser) record("Prueba JS " + value);
                });
            }
        });
        w.setWebChromeClient(new WebChromeClient(){
            @Override public boolean onConsoleMessage(ConsoleMessage m) {
                String msg = m.message();
                if(msg.matches("LAB2:media:(playing|waiting|stalled|error[0-4])"))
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
                  console.info('LAB2:media:'+name+(name==='error'?(m.error?.code||0):''));
              },true);
            }
          }
          const v=document.createElement('video');
          return [navigator.userAgent.includes('iPhone')?'UA iPhone':'UA Android',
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
