package cl.nexumid.boxihub;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Intent;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.WindowManager;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import org.json.JSONObject;

/** Abre los paneles reales del negocio dentro de BoxiHub, con la clave de GitHub ya puesta. */
public class PanelWeb extends Activity {
    static final String SITIO = "nexumid.cl", IPTV = "https://nxpanel.invalid/";
    static final int ARCHIVO = 1, EXPORTAR = 2;
    WebView web;
    Datos datos;
    String cual, anfitrion, ruta, exportar;
    ValueCallback<Uri[]> archivos;
    boolean subiendo;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        datos = new Datos(this);
        cual = getIntent().getStringExtra("cual");
        boolean launcher = "launcher".equals(cual);
        // Paneles que vienen dentro de la app: no cargan nada de internet, solo hablan con el repositorio
        boolean iptv = "iptv".equals(cual) || launcher;
        // Aquí se ven clientes y códigos: no aparecen en capturas ni en apps recientes
        if ((getApplicationInfo().flags & 2) == 0) getWindow().setFlags(WindowManager.LayoutParams.FLAG_SECURE, WindowManager.LayoutParams.FLAG_SECURE);
        float dp = getResources().getDisplayMetrics().density;
        LinearLayout caja = new LinearLayout(this);
        caja.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(this);
        t.setText("‹   " + getIntent().getStringExtra("nombre"));
        t.setTextColor(0xfff3f8ff);
        t.setTextSize(18);
        t.setTypeface(Typeface.createFromAsset(getAssets(), "outfit-negrita.ttf"));
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding((int) (18 * dp), 0, (int) (18 * dp), 0);
        t.setBackgroundColor(0xff0a1730);
        t.setContentDescription("Volver a BoxiHub");
        t.setOnClickListener(v -> salir());
        web = new WebView(this);
        web.setBackgroundColor(0xff050b18);
        caja.addView(t, new LinearLayout.LayoutParams(-1, (int) (52 * dp)));
        caja.addView(web, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(caja);
        Principal.ajustarBordes(caja);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setAllowFileAccess(false);
        s.setCacheMode(WebSettings.LOAD_NO_CACHE);
        web.setRendererPriorityPolicy(WebView.RENDERER_PRIORITY_IMPORTANT, false);
        web.setWebViewClient(new WebViewClient() {
            @Override public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
                Uri u = r.getUrl();
                if (iptv) return true;
                if ("https".equals(u.getScheme()) && anfitrion.equals(u.getHost()) && u.getPath() != null && u.getPath().startsWith(ruta)) return false;
                afuera(u.toString());
                return true;
            }
            @Override public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
                if (!iptv) return null;
                if (launcher && u0(r, IPTV)) try {
                    String n = r.getUrl().getPath().substring(1);
                    if (n.matches("fondo-[a-z-]+\\.webp")) return new WebResourceResponse("image/webp", null, getAssets().open(n));
                } catch (Exception e) { }
                // El panel de clientes solo puede hablar con el repositorio
                Uri u = r.getUrl();
                if ("https".equals(u.getScheme()) && "api.github.com".equals(u.getHost()) && u.getPath() != null && u.getPath().startsWith("/repos/NexumID/NexumID/contents/")) return null;
                if ("blob".equals(u.getScheme()) || "data".equals(u.getScheme())) return null;
                return new WebResourceResponse("text/plain", "UTF-8", new ByteArrayInputStream(new byte[0]));
            }
            @Override public void onPageFinished(WebView v, String u) { alCodigo(); }
        });
        web.setWebChromeClient(new WebChromeClient() {
            @Override public void onProgressChanged(WebView v, int p) { if (p == 100) alCodigo(); }
            @Override public boolean onShowFileChooser(WebView v, ValueCallback<Uri[]> cb, FileChooserParams p) {
                if (archivos != null) archivos.onReceiveValue(null);
                archivos = cb;
                String[] a = p.getAcceptTypes();
                Intent i = new Intent(Intent.ACTION_GET_CONTENT).addCategory(Intent.CATEGORY_OPENABLE)
                    .setType(a.length > 0 && a[0].startsWith("image") ? "image/*" : a.length > 0 && a[0].startsWith("video") ? "video/*" : "*/*")
                    .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, p.getMode() == FileChooserParams.MODE_OPEN_MULTIPLE);
                try { startActivityForResult(i, ARCHIVO); } catch (Exception e) { archivos = null; return false; }
                return true;
            }
        });
        abrir();
    }

    /** Lleva una sola vez a la pestaña de códigos, cuando el panel de la tienda ya cargó. */
    void alCodigo() {
        if ("codigos-tienda".equals(cual)) web.evaluateJavascript("(function f(n){if(window.bxListo||location.pathname!='/tienda-panel/')return;var b=document.getElementById('tCods');"
            + "if(b&&b.onclick){window.bxListo=1;b.click()}else if(n)setTimeout(function(){f(n-1)},250)})(20)", null);
    }

    void abrir() {
        String clave = datos.secreto(Datos.GITHUB);
        anfitrion = SITIO;
        try {
            if ("launcher".equals(cual)) {
                web.addJavascriptInterface(new Privado(), "NxPrivate");
                web.loadDataWithBaseURL(IPTV, archivo("launcher.html"), "text/html", "UTF-8", null);
                return;
            }
            if ("iptv".equals(cual)) {
                web.addJavascriptInterface(new Privado(), "NxPrivate");
                web.loadDataWithBaseURL(IPTV, archivo("iptv.html"), "text/html", "UTF-8", null);
                return;
            }
            String guardar;
            if (cual.contains("tienda")) {
                ruta = "/tienda-panel/";
                guardar = "m('sbc-tienda-cfg',{owner:'NexumID',repo:'NexumID',branch:'main',token:T})";
            } else if ("codigos".equals(cual)) {
                ruta = "/codigos/";
                guardar = "m('sbc-dlcodes-cfg',{owner:'NexumID',repo:'NexumID',branch:'main',folder:'descargas',base:'https://nexumid.cl',token:T})";
            } else if ("boxitv".equals(cual)) {
                ruta = "/boxitv-panel/";
                guardar = "m('boxiPanel',{ow:'NexumID',rp:'NexumID',br:'main',dir:'boxitv',tk:T})";
            } else {
                // Panel propio alojado en otra dirección: sin puente ni claves
                Uri u = Uri.parse(getIntent().getStringExtra("url"));
                if (!"https".equals(u.getScheme()) || u.getHost() == null) { finish(); return; }
                anfitrion = u.getHost();
                ruta = "";
                web.loadUrl(u.toString());
                return;
            }
            web.addJavascriptInterface(new Tienda(), "NxApp");
            String destino = "https://" + SITIO + ruta;
            if (clave.isEmpty()) { web.loadUrl(destino); return; }
            // Deja la clave en el lugar donde ese panel la busca, sin borrar sus otros datos
            web.loadDataWithBaseURL("https://" + SITIO + "/", "<!DOCTYPE html><body style='background:#050b18'><script>const T=" + JSONObject.quote(clave)
                + ",m=(k,v)=>{let o={};try{o=JSON.parse(localStorage.getItem(k))||{}}catch(e){}localStorage.setItem(k,JSON.stringify({...o,...v}))};"
                + guardar + ";location.replace('" + destino + "')</script>", "text/html", "UTF-8", null);
        } catch (Exception e) { finish(); }
    }

    static boolean u0(WebResourceRequest r, String base) { return r.getUrl().toString().startsWith(base); }

    String archivo(String n) throws Exception {
        try (InputStream i = getAssets().open(n); ByteArrayOutputStream o = new ByteArrayOutputStream()) {
            byte[] b = new byte[8192];
            int x;
            while ((x = i.read(b)) > 0) o.write(b, 0, x);
            return o.toString("UTF-8");
        }
    }

    void afuera(String u) {
        if (!u.startsWith("https://") && !u.startsWith("http://")) return;
        try { startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(u))); } catch (Exception e) { aviso("No se pudo abrir el enlace"); }
    }
    void aviso(String t) { Toast.makeText(this, t, Toast.LENGTH_LONG).show(); }

    void salir() {
        new AlertDialog.Builder(this).setTitle(subiendo ? "Hay una subida en curso" : "¿Volver a BoxiHub?")
            .setMessage(subiendo ? "Si sales ahora, la subida se corta." : "Lo que no hayas guardado en este panel se pierde.")
            .setPositiveButton("Salir", (d, i) -> finish()).setNegativeButton("Quedarme", null).show();
    }
    @Override public void onBackPressed() { salir(); }

    @Override
    protected void onActivityResult(int q, int r, Intent d) {
        super.onActivityResult(q, r, d);
        if (q == ARCHIVO && archivos != null) {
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
        if (q == EXPORTAR) {
            Uri u = r == RESULT_OK && d != null ? d.getData() : null;
            if (u != null && exportar != null) try (OutputStream o = getContentResolver().openOutputStream(u, "wt")) {
                o.write(exportar.getBytes("UTF-8"));
                aviso("Agenda exportada");
            } catch (Exception e) { aviso("No se pudo guardar"); }
            exportar = null;
        }
    }

    @Override
    protected void onDestroy() {
        if (subiendo) SubidaService.fin(this, false, "Se cerró el panel antes de terminar");
        web.destroy();
        super.onDestroy();
    }

    final class Tienda {
        @JavascriptInterface public void fondoInicio(String t) { runOnUiThread(() -> { subiendo = true; try { SubidaService.inicio(PanelWeb.this, t); } catch (Exception e) { } }); }
        @JavascriptInterface public void fondoProgreso(int p) { runOnUiThread(() -> SubidaService.progreso(p)); }
        @JavascriptInterface public void fondoFin(boolean ok, String t) { runOnUiThread(() -> { subiendo = false; SubidaService.fin(PanelWeb.this, ok, t); }); }
        @JavascriptInterface public void copy(String t) { runOnUiThread(() -> ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("BoxiHub", t))); }
        @JavascriptInterface public void open(String u) { runOnUiThread(() -> afuera(u)); }
    }

    final class Privado {
        @JavascriptInterface public String getToken() { return datos.secreto(Datos.GITHUB); }
        @JavascriptInterface public boolean putToken(String t) { return t != null && !t.isEmpty() && t.length() <= 400 && datos.guardarSecreto(Datos.GITHUB, t); }
        @JavascriptInterface public void clearToken() { datos.guardarSecreto(Datos.GITHUB, ""); }
        @JavascriptInterface public void save(String t) {
            runOnUiThread(() -> {
                if (exportar != null || t.length() > 2000000) return;
                exportar = t;
                try {
                    startActivityForResult(new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/json")
                        .putExtra(Intent.EXTRA_TITLE, "nexumid-clientes-" + System.currentTimeMillis() + ".json"), EXPORTAR);
                } catch (Exception e) { exportar = null; aviso("No se pudo abrir el selector"); }
            });
        }
    }
}
