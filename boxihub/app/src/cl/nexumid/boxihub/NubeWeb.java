package cl.nexumid.boxihub;

import android.app.Activity;
import android.content.ClipData;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.webkit.CookieManager;
import android.webkit.HttpAuthHandler;
import android.webkit.MimeTypeMap;
import android.webkit.URLUtil;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.webkit.ProxyConfig;
import androidx.webkit.ProxyController;
import androidx.webkit.WebViewFeature;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Forgejo, Fotos y Archivos dentro de BoxiHub. En casa va directo; fuera, las páginas pasan por
 * la misma conexión integrada que usa el resto de la app. No tiene puente con el código de BoxiHub.
 */
public class NubeWeb extends Activity {
    private static final int ARCHIVO = 1;
    private static boolean proxyPuesto;

    private WebView web;
    private LinearLayout falla;
    private TextView motivo, titulo;
    private String base, equipo, inicio = "/";
    private boolean cargada, fallo, preparando, otraVez, abierta;
    private ValueCallback<Uri[]> archivos;
    private final Runnable cambioRed = () -> runOnUiThread(() -> { if (abierta) web.postDelayed(() -> { if (abierta) preparar(); }, 1500); });

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        Datos datos = new Datos(this);
        String cual = getIntent().getStringExtra("cual");
        base = "fotos".equals(cual) ? datos.servicio(2283) : "archivos".equals(cual) ? datos.servicio(8080) : datos.leer("url");
        // Forgejo: directo a entrar. Con la sesión abierta, él mismo lleva al inicio
        if (!"fotos".equals(cual) && !"archivos".equals(cual)) inicio = "/user/login";
        equipo = Uri.parse(base).getHost();
        if (equipo == null) { finish(); return; }
        float dp = getResources().getDisplayMetrics().density;
        Typeface letra = Typeface.createFromAsset(getAssets(), "outfit-negrita.ttf");
        LinearLayout caja = new LinearLayout(this), barra = new LinearLayout(this);
        caja.setOrientation(LinearLayout.VERTICAL);
        barra.setBackgroundColor(0xff0a1730);
        titulo = texto("‹   " + getIntent().getStringExtra("nombre"), 18, letra);
        titulo.setPadding((int) (18 * dp), 0, (int) (18 * dp), 0);
        titulo.setContentDescription("Volver a BoxiHub");
        titulo.setOnClickListener(v -> finish());
        TextView repetir = texto("↻", 24, letra);
        repetir.setGravity(Gravity.CENTER);
        repetir.setContentDescription("Volver a cargar");
        repetir.setOnClickListener(v -> reintentar());
        barra.addView(titulo, new LinearLayout.LayoutParams(0, -1, 1));
        barra.addView(repetir, new LinearLayout.LayoutParams((int) (56 * dp), -1));

        web = new WebView(this);
        web.setBackgroundColor(0xff050b18);
        falla = new LinearLayout(this);
        falla.setOrientation(LinearLayout.VERTICAL);
        falla.setGravity(Gravity.CENTER);
        falla.setBackgroundColor(0xff050b18);
        falla.setPadding((int) (28 * dp), 0, (int) (28 * dp), 0);
        motivo = texto("", 17, Typeface.createFromAsset(getAssets(), "outfit.ttf"));
        motivo.setGravity(Gravity.CENTER);
        Button boton = new Button(this);
        boton.setText("Reintentar");
        boton.setAllCaps(false);
        boton.setTypeface(letra);
        boton.setOnClickListener(v -> reintentar());
        falla.addView(motivo);
        LinearLayout.LayoutParams m = new LinearLayout.LayoutParams(-2, -2);
        m.topMargin = (int) (18 * dp);
        falla.addView(boton, m);
        FrameLayout centro = new FrameLayout(this);
        centro.addView(web);
        centro.addView(falla);
        caja.addView(barra, new LinearLayout.LayoutParams(-1, (int) (52 * dp)));
        caja.addView(centro, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(caja);
        Principal.ajustarBordes(caja);
        avisar("Conectando con tu nube…", false);

        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        web.setWebViewClient(new Cliente());
        web.setWebChromeClient(new WebChromeClient() {
            @Override public boolean onShowFileChooser(WebView v, ValueCallback<Uri[]> cb, FileChooserParams p) {
                if (archivos != null) archivos.onReceiveValue(null);
                archivos = cb;
                Intent i = new Intent(Intent.ACTION_GET_CONTENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*")
                    .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, p.getMode() == FileChooserParams.MODE_OPEN_MULTIPLE);
                try { startActivityForResult(i, ARCHIVO); } catch (Exception e) { archivos = null; return false; }
                return true;
            }
        });
        web.setDownloadListener((u, agente, dispo, tipo, largo) -> {
            Uri mio = propia(Uri.parse(u));
            if (mio == null) { aviso("Ese archivo no se puede bajar desde aquí."); return; }
            String enlace = mio.toString();
            aviso("Descargando. Míralo en tus notificaciones.");
            String n = nombre(mio, dispo, tipo), t = MimeTypeMap.getSingleton().getMimeTypeFromExtension(n.substring(n.lastIndexOf('.') + 1).toLowerCase(Locale.ROOT));
            Bajadas.bajar(this, enlace, n, t == null ? tipo : t, "Cookie", CookieManager.getInstance().getCookie(enlace), this::aviso);
        });
    }

    /** El servidor puede escribir sus enlaces con su otra dirección, la de la casa: se pasan a la que se está usando. */
    private Uri propia(Uri u) {
        String h = u.getHost();
        int p = u.getPort();
        if (equipo.equals(h)) return u;
        return h != null && "http".equals(u.getScheme()) && Datos.privada(h) && (p == 3000 || p == 2283 || p == 8080) ? u.buildUpon().encodedAuthority(equipo + ":" + p).build() : null;
    }

    /** Android le pone .bin a los APK que el servidor manda como archivo genérico: se respeta el nombre real. */
    static String nombre(Uri u, String dispo, String tipo) {
        String d = dispo == null ? "" : dispo;
        Matcher m = Pattern.compile("filename\\*\\s*=\\s*UTF-8''([^;]+)", Pattern.CASE_INSENSITIVE).matcher(d);
        String n = m.find() ? Uri.decode(m.group(1).trim()) : "";
        if (n.isEmpty()) { m = Pattern.compile("filename\\s*=\\s*(?:\"([^\"]+)\"|([^;]+))", Pattern.CASE_INSENSITIVE).matcher(d); if (m.find()) n = (m.group(1) != null ? m.group(1) : m.group(2)).trim(); }
        if (n.isEmpty() && u.getLastPathSegment() != null && u.getLastPathSegment().matches(".+\\.[A-Za-z0-9]{1,8}")) n = u.getLastPathSegment();
        return n.isEmpty() ? URLUtil.guessFileName(u.toString(), dispo, tipo) : n;
    }

    private TextView texto(String t, int alto, Typeface letra) {
        TextView v = new TextView(this);
        v.setText(t);
        v.setTextColor(0xfff3f8ff);
        v.setTextSize(alto);
        v.setTypeface(letra);
        v.setGravity(Gravity.CENTER_VERTICAL);
        return v;
    }

    @Override protected void onStart() { super.onStart(); if (web == null) return; abierta = true; Conexion.yo.alCambiar = cambioRed; preparar(); }
    @Override protected void onStop() {
        abierta = false;
        if (Conexion.yo.alCambiar == cambioRed) Conexion.yo.alCambiar = null;
        CookieManager.getInstance().flush();
        super.onStop();
    }

    private void reintentar() {
        if (fallo || !cargada) avisar("Conectando con tu nube…", false); else web.reload();
        preparar();
    }

    /** Elige el camino y, la primera vez o tras una falla, carga la página. */
    private void preparar() {
        if (preparando) { otraVez = true; return; }
        preparando = true;
        new Thread(() -> {
            Proxy p = null;
            String error = null;
            try { p = Conexion.yo.camino(base); } catch (IOException e) { error = e instanceof Conexion.SinRed ? e.getMessage() : "No llego a tu nube."; }
            final Proxy camino = p;
            final String malo = error;
            runOnUiThread(() -> {
                if (isDestroyed()) return;
                if (malo != null) { listo(); if (!cargada || fallo) avisar(malo, true); return; }
                try { poner(camino, () -> runOnUiThread(() -> { if (isDestroyed()) return; listo(); cargar(); })); }
                catch (Exception e) { listo(); avisar(e.getMessage(), true); }
            });
        }, "nube-camino").start();
    }

    private void listo() { preparando = false; if (otraVez) { otraVez = false; if (abierta) preparar(); } }

    private void cargar() {
        if (cargada && !fallo) return;
        fallo = false;
        if (cargada && web.getUrl() != null) web.reload(); else web.loadUrl(base + inicio);
        cargada = true;
    }

    private void poner(Proxy p, Runnable despues) throws Exception {
        if (p == null) {
            if (!proxyPuesto) { despues.run(); return; }
            proxyPuesto = false;
            ProxyController.getInstance().clearProxyOverride(Runnable::run, despues);
            return;
        }
        if (!WebViewFeature.isFeatureSupported(WebViewFeature.PROXY_OVERRIDE))
            throw new Exception("Actualiza «Android System WebView» en Play Store para abrir esta página fuera de casa.");
        String puerta = "http://127.0.0.1:" + ((InetSocketAddress) p.address()).getPort();
        ProxyConfig.Builder c = new ProxyConfig.Builder();
        // Solo tu servidor pasa por la red privada; los paneles y lo demás siguen directo
        if (WebViewFeature.isFeatureSupported(WebViewFeature.PROXY_OVERRIDE_REVERSE_BYPASS)) c.addProxyRule(puerta).addBypassRule(equipo).setReverseBypassEnabled(true);
        else c.addProxyRule(puerta, ProxyConfig.MATCH_HTTP);
        proxyPuesto = true;
        ProxyController.getInstance().setProxyOverride(c.build(), Runnable::run, despues);
    }

    /**
     * Forgejo escribe algunos enlaces con el nombre del servidor en la casa (http://nube:3000), que fuera no existe.
     * Una descarga así falla antes de llegar a esta clase: se corrige en la página, al tocar el enlace.
     */
    private void enlaces() {
        if (equipo.equals(Uri.parse(String.valueOf(web.getUrl())).getHost())) web.evaluateJavascript("(function(){"
            // Sin esta casilla habría que entrar cada vez que se abre la app. Se marca una vez: si la persona la quita, se respeta
            + "var m=document.querySelector('form input[name=remember][type=checkbox]');if(m&&!m.dataset.bx){m.dataset.bx=1;m.checked=true}"
            + "if(window.bxEnlaces)return;window.bxEnlaces=1;"
            + "document.addEventListener('click',function(e){"
            + "var a=e.target.closest&&e.target.closest('a[href]');if(!a||a.protocol!='http:'||a.host==location.host)return;"
            + "if(a.port==location.port&&(a.hostname.indexOf('.')<0||/^(10|127|192\\.168|100|172)\\.[\\d.]+$/.test(a.hostname))){a.href=location.origin+a.pathname+a.search+a.hash;a.removeAttribute('target')}},true)})()", null);
    }

    private void avisar(String t, boolean boton) {
        motivo.setText(t);
        falla.getChildAt(1).setVisibility(boton ? View.VISIBLE : View.GONE);
        falla.setVisibility(View.VISIBLE);
        if (boton) fallo = true;
    }

    private void aviso(String t) { runOnUiThread(() -> Toast.makeText(getApplicationContext(), t, Toast.LENGTH_LONG).show()); }

    private final class Cliente extends WebViewClient {
        @Override public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
            Uri u = r.getUrl();
            if (equipo.equals(u.getHost()) || !r.isForMainFrame()) return false;
            Uri mio = propia(u);
            if (mio != null) { v.loadUrl(mio.toString()); return true; }
            if ("https".equals(u.getScheme()) || "http".equals(u.getScheme())) try { startActivity(new Intent(Intent.ACTION_VIEW, u)); } catch (Exception e) { aviso("No se pudo abrir el enlace"); }
            return true;
        }
        @Override public void onReceivedHttpAuthRequest(WebView v, HttpAuthHandler a, String quien, String reino) {
            // La clave es solo para la puerta local de BoxiHub, nunca para una página
            if (proxyPuesto && "127.0.0.1".equals(quien) && "BoxiHub".equals(reino) && a.useHttpAuthUsernamePassword()) a.proceed("boxihub", Conexion.yo.clave());
            else a.cancel();
        }
        @Override public void onPageStarted(WebView v, String u, Bitmap i) { if (!fallo && web.getVisibility() == View.VISIBLE) motivo.setText("Cargando…"); }
        @Override public void onPageCommitVisible(WebView v, String u) { if (!fallo) falla.setVisibility(View.GONE); enlaces(); }
        @Override public void onPageFinished(WebView v, String u) { enlaces(); CookieManager.getInstance().flush(); }
        @Override public void onReceivedError(WebView v, WebResourceRequest r, WebResourceError e) {
            if (r.isForMainFrame()) avisar("No llego a tu nube. Revisa que tengas internet y que tu servidor esté encendido.", true);
        }
        @Override public void onReceivedHttpError(WebView v, WebResourceRequest r, WebResourceResponse x) {
            if (!r.isForMainFrame()) return;
            if (x.getResponseHeaders() != null && x.getResponseHeaders().containsKey("X-Puente")) avisar("Tu servidor no responde. Revisa que esté encendido.", true);
            else if (x.getStatusCode() == 407) avisar("La conexión integrada se reinició. Toca Reintentar.", true);
        }
    }

    @Override public void onBackPressed() { if (!fallo && web.canGoBack()) web.goBack(); else finish(); }

    @Override
    protected void onActivityResult(int q, int r, Intent d) {
        super.onActivityResult(q, r, d);
        if (q != ARCHIVO || archivos == null) return;
        Uri[] u = null;
        if (r == RESULT_OK && d != null) {
            ClipData c = d.getClipData();
            if (c != null) { u = new Uri[c.getItemCount()]; for (int i = 0; i < u.length; i++) u[i] = c.getItemAt(i).getUri(); }
            else if (d.getData() != null) u = new Uri[]{d.getData()};
            if (u != null) for (Uri x : u) if (!"content".equals(x.getScheme())) { u = null; break; }
        }
        archivos.onReceiveValue(u);
        archivos = null;
    }

    @Override
    protected void onDestroy() {
        if (web != null) web.destroy();
        if (proxyPuesto && isFinishing()) { proxyPuesto = false; ProxyController.getInstance().clearProxyOverride(Runnable::run, () -> { }); }
        super.onDestroy();
    }
}
