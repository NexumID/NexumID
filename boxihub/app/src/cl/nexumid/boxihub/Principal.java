package cl.nexumid.boxihub;

import android.Manifest;
import android.app.Activity;
import android.app.DownloadManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.speech.RecognizerIntent;
import android.speech.tts.TextToSpeech;
import android.util.Base64;
import android.webkit.JavascriptInterface;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

public class Principal extends Activity {
    static final String CASA = "https://boxihub.invalid/";
    static final int APK = 1, VOZ = 2;
    final ExecutorService hilos = Executors.newFixedThreadPool(6);
    WebView web;
    Datos datos;
    TextToSpeech habla;
    boolean hablaLista, paginaLista;
    volatile boolean subiendo;
    File pendiente;
    Uri compartido;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        datos = new Datos(this);
        pendiente = new File(getCacheDir(), "subida.apk");
        boolean pruebas = depurable();
        WebView.setWebContentsDebuggingEnabled(pruebas);
        web = new WebView(this);
        web.setBackgroundColor(0xff050b18);
        setContentView(web);
        ajustarBordes(web);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        s.setTextZoom(100);
        web.addJavascriptInterface(new Puente(), "Android");
        web.setWebViewClient(new WebViewClient() {
            // La portada vive dentro de la app: no carga nada de internet
            @Override public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) { return true; }
            @Override public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
                String p = r.getUrl().getPath();
                if ("boxihub.invalid".equals(r.getUrl().getHost()) && p != null) {
                    String n = p.length() < 2 ? "index.html" : p.substring(1);
                    if (n.matches("[a-z-]+\\.(html|webp|ttf)")) try {
                        String t = n.endsWith("html") ? "text/html" : n.endsWith("ttf") ? "font/ttf" : "image/webp";
                        return new WebResourceResponse(t, "UTF-8", getAssets().open(n));
                    } catch (Exception e) { }
                }
                return new WebResourceResponse("text/plain", "UTF-8", new ByteArrayInputStream(new byte[0]));
            }
            @Override public void onPageFinished(WebView v, String u) {
                paginaLista = true;
                if (compartido != null) { leerApk(compartido); compartido = null; }
            }
        });
        recibir(getIntent());
        web.loadUrl(CASA);
    }

    boolean depurable() { return (getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) != 0; }

    /** Android 15 dibuja detrás de las barras: se deja el espacio que ocupan ellas y el teclado. */
    static void ajustarBordes(android.view.View v) {
        if (Build.VERSION.SDK_INT < 35) return;
        android.view.View padre = (android.view.View) v.getParent();
        padre.setOnApplyWindowInsetsListener((x, w) -> {
            android.graphics.Insets i = w.getInsets(android.view.WindowInsets.Type.systemBars() | android.view.WindowInsets.Type.displayCutout() | android.view.WindowInsets.Type.ime());
            x.setPadding(i.left, i.top, i.right, i.bottom);
            return android.view.WindowInsets.CONSUMED;
        });
    }

    void recibir(Intent i) {
        if (i == null || !Intent.ACTION_SEND.equals(i.getAction())) return;
        Uri u = i.getParcelableExtra(Intent.EXTRA_STREAM);
        // Solo content://: un file:// ajeno podría apuntar a archivos internos de BoxiHub
        if (u == null || !("content".equals(u.getScheme()) || depurable())) return;
        if (paginaLista) leerApk(u); else compartido = u;
    }

    @Override protected void onNewIntent(Intent i) { super.onNewIntent(i); recibir(i); }

    @Override protected void onResume() { super.onResume(); if (paginaLista) js("window.volver&&volver()"); }

    @Override
    public void onBackPressed() {
        web.evaluateJavascript("window.atras?atras():false", r -> { if (!"true".equals(r)) moveTaskToBack(true); });
    }

    @Override
    protected void onDestroy() {
        if (habla != null) habla.shutdown();
        if (subiendo) SubidaService.fin(this, false, "Se cerró BoxiHub antes de terminar");
        hilos.shutdownNow();
        web.destroy();
        super.onDestroy();
    }

    @Override
    protected void onActivityResult(int q, int r, Intent d) {
        super.onActivityResult(q, r, d);
        if (r != RESULT_OK || d == null) return;
        if (q == APK && d.getData() != null) leerApk(d.getData());
        if (q == VOZ) {
            ArrayList<String> t = d.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS);
            if (t != null && !t.isEmpty()) js("_voz(" + JSONObject.quote(t.get(0)) + ")");
        }
    }

    void js(final String s) { runOnUiThread(() -> { if (!isDestroyed()) web.evaluateJavascript(s, null); }); }
    void responde(String id, int estado, String cuerpo) { js("_r(" + JSONObject.quote(id) + "," + estado + "," + JSONObject.quote(cuerpo == null ? "" : cuerpo) + ")"); }
    static String msj(String t) { return "{\"message\":" + JSONObject.quote(t) + "}"; }

    interface Tarea { void hacer() throws Exception; }

    void en(String id, Tarea t) {
        hilos.execute(() -> {
            try { t.hacer(); }
            catch (java.io.IOException e) { responde(id, 0, ""); }
            catch (Exception e) { responde(id, 400, msj(e.getMessage() == null ? "No se pudo completar." : e.getMessage())); }
        });
    }

    String sesion() { return "token " + datos.secreto(Datos.NUBE); }

    void leerApk(Uri u) {
        if (subiendo) { js("_apk({error:'Espera a que termine la subida anterior.'})"); return; }
        js("_apk({leyendo:1})");
        hilos.execute(() -> {
            JSONObject o = new JSONObject();
            try {
                try (InputStream i = getContentResolver().openInputStream(u); OutputStream f = new FileOutputStream(pendiente)) {
                    byte[] b = new byte[1 << 16];
                    int n;
                    while ((n = i.read(b)) > 0) f.write(b, 0, n);
                }
                PackageManager pm = getPackageManager();
                PackageInfo p = pm.getPackageArchiveInfo(pendiente.getPath(), 0);
                if (p == null) throw new Exception("Ese archivo no es un APK válido.");
                p.applicationInfo.sourceDir = p.applicationInfo.publicSourceDir = pendiente.getPath();
                o.put("nombre", String.valueOf(pm.getApplicationLabel(p.applicationInfo)));
                o.put("paquete", p.packageName);
                o.put("version", p.versionName == null ? "1.0" : p.versionName);
                o.put("versionCode", Build.VERSION.SDK_INT >= 28 ? p.getLongVersionCode() : p.versionCode);
                o.put("bytes", pendiente.length());
                try {
                    Drawable d = pm.getApplicationIcon(p.applicationInfo);
                    Bitmap m = Bitmap.createBitmap(192, 192, Bitmap.Config.ARGB_8888);
                    d.setBounds(0, 0, 192, 192);
                    d.draw(new Canvas(m));
                    ByteArrayOutputStream s = new ByteArrayOutputStream();
                    m.compress(Bitmap.CompressFormat.PNG, 100, s);
                    o.put("icono", "data:image/png;base64," + Base64.encodeToString(s.toByteArray(), Base64.NO_WRAP));
                } catch (Exception | OutOfMemoryError e) { }
            } catch (Exception e) {
                pendiente.delete();
                try { o = new JSONObject().put("error", e instanceof java.io.IOException || e instanceof SecurityException ? "No pude leer ese archivo." : e.getMessage()); } catch (Exception x) { }
            }
            js("_apk(" + o + ")");
        });
    }

    public final class Puente {
        @JavascriptInterface public String estado() {
            try {
                return new JSONObject().put("conectado", !datos.secreto(Datos.NUBE).isEmpty()).put("url", datos.leer("url")).put("usuario", datos.leer("usuario"))
                    .put("github", !datos.secreto(Datos.GITHUB).isEmpty()).put("version", getPackageManager().getPackageInfo(getPackageName(), 0).versionName).toString();
            } catch (Exception e) { return "{}"; }
        }
        @JavascriptInterface public String leer(String k) { return datos.leer("ui." + k); }
        @JavascriptInterface public void guardar(String k, String v) { datos.guardar("ui." + k, v); }

        @JavascriptInterface public void vibrar() {
            try { ((Vibrator) getSystemService(VIBRATOR_SERVICE)).vibrate(VibrationEffect.createOneShot(18, 90)); } catch (Exception e) { }
        }

        @JavascriptInterface public void entrar(String id, String url, String usuario, String clave) {
            en(id, () -> {
                String base = Datos.direccion(url);
                String basico = "Basic " + Base64.encodeToString((usuario + ":" + clave).getBytes("UTF-8"), Base64.NO_WRAP);
                JSONObject q = new JSONObject().put("name", "BoxiHub " + Build.MODEL + " " + System.currentTimeMillis())
                    .put("scopes", new JSONArray().put("write:repository").put("write:user").put("read:misc"));
                Red.Respuesta r = Red.pedir("POST", base + "/api/v1/users/" + URLEncoder.encode(usuario, "UTF-8") + "/tokens", basico, q.toString(), 20000);
                if (r.estado != 201) { responde(id, r.estado, r.texto()); return; }
                if (!datos.guardarSecreto(Datos.NUBE, new JSONObject(r.texto()).getString("sha1"))) throw new Exception("El teléfono no pudo guardar la sesión.");
                datos.guardar("url", base);
                datos.guardar("usuario", usuario);
                responde(id, 200, estado());
            });
        }
        @JavascriptInterface public void salir() { datos.guardarSecreto(Datos.NUBE, ""); }

        @JavascriptInterface public void pedir(String id, String metodo, String ruta, String cuerpo) {
            en(id, () -> {
                if (!ruta.startsWith("/api/v1/")) throw new Exception("Ruta inválida.");
                Red.Respuesta r = Red.pedir(metodo, datos.leer("url") + ruta, sesion(), cuerpo, ruta.endsWith("/migrate") ? 7200000 : 60000);
                responde(id, r.estado, r.texto());
            });
        }

        @JavascriptInterface public void imagen(String id, String url) {
            en(id, () -> {
                String p = Uri.parse(url).getPath();
                if (p == null || !p.startsWith("/repo-avatars/")) throw new Exception("Imagen inválida.");
                Red.Respuesta r = Red.pedir("GET", datos.leer("url") + p, sesion(), null, 20000);
                responde(id, r.estado, JSONObject.quote("data:image/png;base64," + Base64.encodeToString(r.cuerpo, Base64.NO_WRAP)));
            });
        }

        /** Revisa si un servicio del servidor está encendido. */
        @JavascriptInterface public void sonda(String id, String servicio) {
            en(id, () -> {
                String u = "fotos".equals(servicio) ? datos.servicio(2283) + "/api/server/ping"
                    : "archivos".equals(servicio) ? datos.servicio(8080) + "/status.php" : datos.leer("url") + "/api/healthz";
                Red.Respuesta r = Red.pedir("GET", u, null, null, 8000);
                responde(id, r.estado, "true");
            });
        }

        @JavascriptInterface public void boxi(String id, String metodo, String ruta, String cuerpo) {
            en(id, () -> {
                Red.Respuesta r = Red.pedir(metodo, datos.servicio(8090) + ruta, sesion(), cuerpo, 20000);
                responde(id, r.estado, r.texto());
            });
        }

        @JavascriptInterface public void charla(String id, String texto) {
            en(id, () -> {
                HttpURLConnection c = Red.abrir("POST", datos.servicio(8090) + "/chat", sesion(), 260000);
                try {
                    Red.escribir(c, new JSONObject().put("texto", texto).toString());
                    if (c.getResponseCode() != 200) { Red.Respuesta r = Red.leer(c, 1 << 16); responde(id, r.estado, r.texto()); return; }
                    boolean fin = false;
                    try (BufferedReader l = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"))) {
                        String s;
                        while ((s = l.readLine()) != null) {
                            JSONObject j = new JSONObject(s);
                            if (j.has("t")) js("_trozo(" + JSONObject.quote(id) + "," + JSONObject.quote(j.getString("t")) + ")");
                            if (j.has("fin")) fin = true;
                            if (j.has("error")) { responde(id, 502, msj(j.getString("error"))); return; }
                        }
                    }
                    if (fin) responde(id, 200, "true"); else responde(id, 502, msj("La respuesta se cortó. Inténtalo otra vez."));
                } finally { c.disconnect(); }
            });
        }

        /** Guarda la clave de GitHub solo si sirve para administrar el repositorio. */
        @JavascriptInterface public void claveGithub(String id, String t) {
            en(id, () -> {
                if (t.isEmpty()) { datos.guardarSecreto(Datos.GITHUB, ""); responde(id, 200, estado()); return; }
                if (!t.matches("[A-Za-z0-9_]{20,300}")) throw new Exception("Esa clave no parece de GitHub.");
                Red.Respuesta r = Red.pedir("GET", "https://api.github.com/repos/NexumID/nexumid", "Bearer " + t, null, 20000);
                if (r.estado == 401) throw new Exception("GitHub no aceptó esa clave.");
                if (r.estado != 200) throw new Exception("GitHub respondió con error " + r.estado + ".");
                JSONObject p = new JSONObject(r.texto()).optJSONObject("permissions");
                if (p == null || !p.optBoolean("push")) throw new Exception("Esa clave no tiene permiso para modificar NexumID.");
                if (!datos.guardarSecreto(Datos.GITHUB, t)) throw new Exception("El teléfono no pudo guardar la clave.");
                responde(id, 200, estado());
            });
        }

        @JavascriptInterface public void tienda(String id) {
            en(id, () -> {
                Red.Respuesta r = Red.pedir("GET", "https://raw.githubusercontent.com/NexumID/NexumID/main/tienda/apps.json", null, null, 15000);
                responde(id, r.estado, String.valueOf(new JSONObject(r.texto()).getJSONArray("apps").length()));
            });
        }

        @JavascriptInterface public void github(String id, String usuario, String clave) {
            en(id, () -> {
                if (!usuario.matches("[A-Za-z0-9-]{1,40}")) throw new Exception("Usuario de GitHub inválido.");
                String au = clave.isEmpty() ? null : "Bearer " + clave;
                JSONArray todo = new JSONArray();
                for (int p = 1; p < 6; p++) {
                    String u = au == null ? "https://api.github.com/users/" + usuario + "/repos?per_page=100&page=" + p : "https://api.github.com/user/repos?per_page=100&page=" + p;
                    Red.Respuesta r = Red.pedir("GET", u, au, null, 20000);
                    if (r.estado != 200) throw new Exception(r.estado == 404 ? "No encontré ese usuario." : r.estado == 401 ? "GitHub no aceptó esa clave." : "GitHub respondió con error " + r.estado + ".");
                    JSONArray a = new JSONArray(r.texto());
                    for (int i = 0; i < a.length(); i++) {
                        JSONObject g = a.getJSONObject(i);
                        if (!usuario.equalsIgnoreCase(g.getJSONObject("owner").getString("login"))) continue;
                        todo.put(new JSONObject().put("name", g.getString("name")).put("size", g.getLong("size")).put("private", g.getBoolean("private")).put("clone_url", g.getString("clone_url")));
                    }
                    if (a.length() < 100) break;
                }
                responde(id, 200, todo.toString());
            });
        }

        @JavascriptInterface public void elegirApk() {
            runOnUiThread(() -> {
                Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*");
                try { startActivityForResult(i, APK); } catch (Exception e) { js("_apk({error:'Este teléfono no tiene selector de archivos.'})"); }
            });
        }
        @JavascriptInterface public void cancelarApk() { if (!subiendo) pendiente.delete(); }

        @JavascriptInterface public void subir(String dueno, String repo, String json) {
            if (subiendo) return;
            subiendo = true;
            runOnUiThread(() -> {
                if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED)
                    requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 8);
                try { SubidaService.inicio(Principal.this, "Subiendo a tu nube"); } catch (Exception e) { }
            });
            hilos.execute(() -> {
                String error = null, base = datos.leer("url") + "/api/v1/repos/" + Uri.encode(dueno) + "/" + Uri.encode(repo) + "/releases";
                long version = 0;
                try {
                    JSONObject d = new JSONObject(json);
                    Red.Respuesta r = Red.pedir("POST", base, sesion(), new JSONObject().put("tag_name", d.getString("tag")).put("name", d.getString("nombre"))
                        .put("body", d.getString("notas")).put("target_commitish", d.getString("rama")).toString(), 60000);
                    if (r.estado != 201) throw new Exception("No pude crear la versión (error " + r.estado + ").");
                    version = new JSONObject(r.texto()).getLong("id");
                    enviar(base + "/" + version + "/assets?name=" + Uri.encode(d.getString("archivo")), d.getString("archivo"));
                } catch (java.io.IOException e) { error = "Se cortó la conexión con tu nube. Inténtalo otra vez."; }
                catch (Exception e) { error = e.getMessage(); }
                // Una versión sin su APK no sirve: se retira
                if (error != null && version > 0) try {
                    Red.pedir("DELETE", base + "/" + version, sesion(), null, 20000);
                    Red.pedir("DELETE", base.replaceAll("/releases$", "/tags/") + Uri.encode(new JSONObject(json).getString("tag")), sesion(), null, 20000);
                } catch (Exception e) { }
                subiendo = false;
                if (error == null) pendiente.delete();
                final String fin = error;
                runOnUiThread(() -> SubidaService.fin(Principal.this, fin == null, fin == null ? "Tu app ya está en la nube" : fin));
                js("_sub(" + (fin == null ? "{fin:1}" : "{error:" + JSONObject.quote(fin) + "}") + ")");
            });
        }

        @JavascriptInterface public void bajar(String url, String nombre) {
            Uri u = Uri.parse(url);
            Uri real = Uri.parse(datos.leer("url") + u.getEncodedPath());
            DownloadManager.Request q = new DownloadManager.Request(real).setTitle(nombre)
                .addRequestHeader("Authorization", sesion()).setMimeType("application/vnd.android.package-archive")
                .setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED)
                .setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, nombre.replaceAll("[^A-Za-z0-9._-]", "-"));
            try { ((DownloadManager) getSystemService(DOWNLOAD_SERVICE)).enqueue(q); }
            catch (Exception e) { js("av('No se pudo iniciar la descarga.')"); }
        }

        @JavascriptInterface public void panel(String cual, String nombre, String url) {
            runOnUiThread(() -> startActivity(new Intent(Principal.this, PanelWeb.class).putExtra("cual", cual).putExtra("nombre", nombre).putExtra("url", url)));
        }

        /** Abre un servicio de la nube o una página en la app que corresponda. */
        @JavascriptInterface public void abrir(String que) {
            String u = "fotos".equals(que) ? datos.servicio(2283) : "archivos".equals(que) ? datos.servicio(8080) : "forgejo".equals(que) ? datos.leer("url") : que;
            if (!u.startsWith("http")) return;
            try { startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(u)).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); }
            catch (Exception e) { js("av('No hay una app para abrirlo.')"); }
        }

        /* Preparar equipo */
        @JavascriptInterface public void buscarCajas(String id) {
            en(id, () -> {
                List<String> red = Preparador.red();
                if (red.isEmpty()) throw new Exception("Conecta este teléfono al mismo Wi-Fi de la caja.");
                Adb.Llave k = llaveAdb();
                JSONArray r = new JSONArray();
                for (String ip : Preparador.buscar(red, 5555)) {
                    JSONObject o = new JSONObject().put("ip", ip);
                    try (Adb a = Adb.abrir(ip, 5555, k, 1500, null)) { o.put("modelo", Preparador.modelo(a)); }
                    catch (Adb.SinPermiso e) { o.put("permiso", true); }
                    catch (java.io.IOException e) { o.put("modelo", "No contesta bien: " + e.getMessage()); }
                    r.put(o);
                }
                responde(id, 200, r.toString());
            });
        }

        @JavascriptInterface public void verCaja(String id, String ip) {
            en(id, () -> {
                try (Adb a = conectar(ip)) {
                    Preparador.Caja c = Preparador.leer(a);
                    if (c.sdk < 24) throw new Exception("Esta caja tiene Android " + c.android + ". Se necesita Android 7 o superior.");
                    JSONArray l = new JSONArray();
                    for (Map.Entry<String, Boolean> x : c.apps.entrySet()) l.put(new JSONObject().put("p", x.getKey()).put("f", x.getValue()));
                    responde(id, 200, new JSONObject().put("ip", ip).put("modelo", c.modelo).put("android", c.android).put("apps", l).put("inicios", new JSONArray(c.inicios)).put("dudosas", new JSONArray(c.dudosas)).put("preparada", c.preparada).toString());
                } catch (java.io.IOException e) { throw new Exception(falla(e)); }
            });
        }

        @JavascriptInterface public void deshacerCaja(String id, String ip) {
            en(id, () -> {
                try (Adb a = conectar(ip)) { Preparador.deshacer(a); responde(id, 200, "true"); }
                catch (java.io.IOException e) { throw new Exception(falla(e)); }
            });
        }

        /** Responde "cerrado", "abierto" o "duda" después de reiniciar la caja. */
        @JavascriptInterface public void cerrarAdb(String id, String ip) {
            en(id, () -> {
                try (Adb a = conectar(ip)) { Preparador.cerrarAdb(a); }
                catch (java.io.IOException e) { throw new Exception(falla(e)); }
                Thread.sleep(25000);
                int cerrado = 0;
                String r = "duda";
                // Al encender rechaza un rato aunque después abra: tiene que rechazar 40 segundos seguidos
                for (int i = 0; i < 40 && cerrado < 8; i++) {
                    try (java.net.Socket s = new java.net.Socket()) { s.connect(new java.net.InetSocketAddress(ip, 5555), 3000); r = "abierto"; break; }
                    catch (java.net.ConnectException e) { cerrado = String.valueOf(e.getMessage()).contains("ECONNREFUSED") ? cerrado + 1 : 0; }
                    catch (java.io.IOException e) { cerrado = 0; }
                    Thread.sleep(5000);
                }
                responde(id, 200, JSONObject.quote(cerrado >= 8 ? "cerrado" : r));
            });
        }

        @JavascriptInterface public void preparar(String id, String ip, String json) {
            if (preparando) { responde(id, 409, msj("Ya hay una caja preparándose.")); return; }
            preparando = true;
            pantalla(true);
            en(id, () -> {
                try {
                    JSONObject d = new JSONObject(json);
                    Preparador.Pedido p = new Preparador.Pedido();
                    JSONArray l = d.getJSONArray("borrar");
                    for (int i = 0; i < l.length(); i++) p.borrar.add(l.getString(i));
                    p.extras.addAll(Preparador.comandos(d.getString("extras")));
                    p.permisos = d.getBoolean("permisos");
                    // Se bajan antes de tocar la caja: sin internet no queda nada a medias
                    paso("bajar", "Bajando lo último de tu tienda", "va", "");
                    p.launcher = bajarDeTienda(Preparador.LAUNCHER);
                    p.tienda = bajarDeTienda(Preparador.TIENDA);
                    paso("bajar", "Últimas versiones listas", "ok", "");
                    try (Adb a = conectar(ip)) {
                        Preparador.preparar(a, p, Principal.this::paso);
                        // Android guarda en el disco qué apps se quitaron recién unos 10 segundos después:
                        // reiniciar antes, o de golpe, las trae de vuelta
                        paso("reinicio", "Guardando los cambios", "va", "");
                        a.shell("sleep 13; sync");
                        paso("reinicio", "Reiniciando la caja", "va", "");
                        a.espera(50000);
                        try { a.shell("svc power reboot; sleep 30; reboot"); } catch (java.io.IOException e) { }
                    }
                    revisar(ip);
                    responde(id, 200, "true");
                } catch (java.io.IOException e) { throw new Exception(falla(e)); }
                finally { preparando = false; pantalla(false); }
            });
        }

        @JavascriptInterface public void escuchar() {
            runOnUiThread(() -> {
                if (habla != null) habla.stop();
                Intent i = new Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                    .putExtra(RecognizerIntent.EXTRA_LANGUAGE, "es-CL").putExtra(RecognizerIntent.EXTRA_PROMPT, "Háblale a Boxi");
                try { startActivityForResult(i, VOZ); } catch (Exception e) { js("av('Este teléfono no tiene dictado por voz.')"); }
            });
        }
        @JavascriptInterface public void hablar(String t) {
            runOnUiThread(() -> {
                if (habla == null) {
                    habla = new TextToSpeech(Principal.this, r -> {
                        hablaLista = r == TextToSpeech.SUCCESS;
                        if (hablaLista) { habla.setLanguage(new Locale("es", "CL")); habla.speak(t, TextToSpeech.QUEUE_FLUSH, null, "b"); }
                    });
                } else if (hablaLista) habla.speak(t, TextToSpeech.QUEUE_FLUSH, null, "b");
            });
        }
        @JavascriptInterface public void callar() { runOnUiThread(() -> { if (habla != null) habla.stop(); }); }
    }

    volatile boolean preparando;

    void paso(String k, String t, String e, String d) {
        try { js("_paso(" + new JSONObject().put("k", k).put("t", t).put("e", e).put("d", d) + ")"); } catch (org.json.JSONException x) { }
    }

    void pantalla(boolean fija) {
        runOnUiThread(() -> { int f = android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON; if (fija) getWindow().addFlags(f); else getWindow().clearFlags(f); });
    }

    static String falla(java.io.IOException e) {
        if (e instanceof java.net.ConnectException || e instanceof java.net.NoRouteToHostException) return "La caja no tiene la depuración por red abierta.";
        if (e instanceof java.net.SocketTimeoutException) return "La caja no contestó. Si apareció el aviso, acéptalo con el control e intenta otra vez.";
        if (e instanceof java.io.EOFException || e instanceof java.net.SocketException) return "Se cortó la conexión con la caja. Puedes repetir: no se pierde nada.";
        return e.getMessage() == null ? "No pude hablar con la caja." : e.getMessage();
    }

    Adb conectar(String ip) throws Exception {
        // 127.0.0.1 sería este mismo teléfono: solo se permite en la versión de pruebas
        if (!ip.matches("(192\\.168|10\\.\\d{1,3}|172\\.(1[6-9]|2\\d|3[01]))(\\.\\d{1,3}){2}") && !(depurable() && ip.equals("127.0.0.1"))) throw new Exception("Escribe la IP de la caja, por ejemplo 192.168.1.50.");
        for (java.net.NetworkInterface i : Collections.list(java.net.NetworkInterface.getNetworkInterfaces()))
            for (java.net.InetAddress d : Collections.list(i.getInetAddresses()))
                if (ip.equals(d.getHostAddress()) && !depurable()) throw new Exception("Esa IP es de este teléfono, no de la caja.");
        return Adb.abrir(ip, 5555, llaveAdb(), 5000, () -> js("window._permiso&&_permiso()"));
    }

    /** La misma llave siempre, para que cada caja la autorice una sola vez. */
    synchronized Adb.Llave llaveAdb() throws Exception {
        String s = datos.secreto("adb");
        if (s.isEmpty()) {
            java.security.KeyPairGenerator g = java.security.KeyPairGenerator.getInstance("RSA");
            g.initialize(2048);
            java.security.KeyPair k = g.generateKeyPair();
            java.security.interfaces.RSAPublicKey u = (java.security.interfaces.RSAPublicKey) k.getPublic();
            s = u.getModulus().toString(16) + " " + u.getPublicExponent().toString(16) + " " + ((java.security.interfaces.RSAPrivateKey) k.getPrivate()).getPrivateExponent().toString(16);
            if (!datos.guardarSecreto("adb", s)) throw new Exception("El teléfono no pudo guardar su llave.");
        }
        String[] p = s.split(" ");
        return new Adb.Llave(new java.math.BigInteger(p[0], 16), new java.math.BigInteger(p[1], 16), new java.math.BigInteger(p[2], 16));
    }

    /** Baja el APK publicado en la tienda y comprueba que sea exactamente ese. */
    File bajarDeTienda(String paquete) throws Exception {
        String nombre = paquete.equals(Preparador.TIENDA) ? "la tienda" : "el launcher";
        try {
            Red.Respuesta r = Red.pedir("GET", "https://raw.githubusercontent.com/NexumID/NexumID/main/tienda/apps.json", null, null, 15000);
            if (r.estado != 200) throw new Exception("No pude leer tu tienda (error " + r.estado + ").");
            JSONArray l = new JSONObject(r.texto()).getJSONArray("apps");
            for (int i = 0; i < l.length(); i++) {
                JSONObject o = l.getJSONObject(i);
                if (!paquete.equals(o.optString("paquete"))) continue;
                String url = o.getString("url"), sha = o.getString("sha256").toLowerCase(Locale.ROOT);
                if (!url.startsWith("https://raw.githubusercontent.com/NexumID/")) throw new Exception("El enlace de " + nombre + " no es de tu tienda.");
                File f = new File(getCacheDir(), "prep-" + paquete + ".apk");
                if (f.exists() && sha.equals(sha256(f))) return f;
                HttpURLConnection c = Red.abrir("GET", url, null, 60000);
                try {
                    if (c.getResponseCode() != 200) throw new Exception("No pude bajar " + nombre + " (error " + c.getResponseCode() + ").");
                    try (InputStream e = c.getInputStream(); OutputStream s = new FileOutputStream(f)) {
                        byte[] b = new byte[1 << 16];
                        int n;
                        while ((n = e.read(b)) > 0) s.write(b, 0, n);
                    }
                } finally { c.disconnect(); }
                if (!sha.equals(sha256(f))) { f.delete(); throw new Exception("La descarga de " + nombre + " llegó dañada. Intenta otra vez."); }
                return f;
            }
        } catch (java.io.IOException e) { throw new Exception("Sin internet para bajar " + nombre + ". No se tocó la caja."); }
        throw new Exception("No encontré " + nombre + " en tu tienda.");
    }

    static String sha256(File f) throws Exception {
        java.security.MessageDigest m = java.security.MessageDigest.getInstance("SHA-256");
        try (InputStream i = new FileInputStream(f)) {
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = i.read(b)) > 0) m.update(b, 0, n);
        }
        StringBuilder s = new StringBuilder();
        for (byte x : m.digest()) s.append(String.format("%02x", x));
        return s.toString();
    }

    /** Espera que la caja vuelva y confirma que los cambios quedaron. */
    void revisar(String ip) throws Exception {
        long fin = System.currentTimeMillis() + 150000;
        Thread.sleep(15000);
        while (System.currentTimeMillis() < fin) {
            try (Adb a = Adb.abrir(ip, 5555, llaveAdb(), 2000, null)) {
                if (a.shell("getprop sys.boot_completed").trim().equals("1")) {
                    Thread.sleep(4000);
                    String mal = Preparador.revisar(a);
                    paso("reinicio", mal == null ? "Reiniciada y revisada" : "Reiniciada, pero no quedó: " + mal, mal == null ? "ok" : "aviso", mal == null ? "" : "Cámbialo en los ajustes de la caja");
                    return;
                }
            } catch (Adb.SinPermiso e) { break; }
            catch (java.io.IOException e) { }
            Thread.sleep(3000);
        }
        paso("reinicio", "Reiniciada, sin poder revisarla", "aviso", "La caja no volvió a abrir su conexión. Mírala en la tele.");
    }

    void enviar(String url, String nombre) throws Exception {
        String sep = "BoxiHub" + System.nanoTime();
        byte[] a = ("--" + sep + "\r\nContent-Disposition: form-data; name=\"attachment\"; filename=\"" + nombre + "\"\r\nContent-Type: application/octet-stream\r\n\r\n").getBytes("UTF-8");
        byte[] z = ("\r\n--" + sep + "--\r\n").getBytes("UTF-8");
        long total = pendiente.length(), va = 0;
        HttpURLConnection c = Red.abrir("POST", url, sesion(), 300000);
        try {
            c.setDoOutput(true);
            c.setRequestProperty("Content-Type", "multipart/form-data; boundary=" + sep);
            c.setFixedLengthStreamingMode(a.length + total + z.length);
            int ultimo = -1;
            try (InputStream i = new FileInputStream(pendiente); OutputStream o = c.getOutputStream()) {
                o.write(a);
                byte[] b = new byte[1 << 16];
                int n;
                while ((n = i.read(b)) > 0) {
                    o.write(b, 0, n);
                    va += n;
                    final int p = (int) (va * 99 / total);
                    if (p != ultimo) { ultimo = p; js("_sub({pct:" + p + "})"); runOnUiThread(() -> SubidaService.progreso(p)); }
                }
                o.write(z);
            }
            int e = c.getResponseCode();
            if (e != 201) throw new Exception(e == 413 ? "El APK es demasiado grande para tu nube." : "Tu nube rechazó el APK (error " + e + ").");
        } finally { c.disconnect(); }
    }
}
