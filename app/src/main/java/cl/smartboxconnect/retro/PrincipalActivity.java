package cl.smartboxconnect.retro;

import android.Manifest;
import android.app.*;
import android.content.*;
import android.content.pm.*;
import android.database.Cursor;
import android.graphics.Canvas;
import android.net.Uri;
import android.os.*;
import android.provider.OpenableColumns;
import android.provider.Settings;
import android.text.InputType;
import android.view.*;
import android.widget.*;
import cl.smartboxconnect.retro.nucleo.*;
import cl.smartboxconnect.retro.ui.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.*;

/** Biblioteca: lee el catálogo de GitHub, importa packs y lanza los juegos. */
public final class PrincipalActivity extends Activity implements Interfaz.Anfitrion {
    static final String BASE = "https://raw.githubusercontent.com/NexumID/retro-juegos/main/", CATALOGO = BASE + "catalogo.json";
    private static final int ELEGIR = 1, JUGAR = 2, PERMISO = 3; private static final String[] CLAVES = {"caratulas", "modo", "imagen", "lineas", "animar", "tactil", "vibrar", "velocidad"};
    private SharedPreferences prefs; private Biblioteca bib; private Interfaz ui; private Caratulador caratulas; private Mandos mandos; private Vista vista; private boolean tv; private final ExecutorService tareas = Executors.newSingleThreadExecutor(); private final Handler ppal = new Handler(Looper.getMainLooper()); private volatile boolean cancelar, trabajando;

    @Override protected void onCreate(Bundle s) {
        super.onCreate(s); prefs = getSharedPreferences("ajustes", MODE_PRIVATE); bib = new Biblioteca(getFilesDir()); demostracion(); bib.cargarCopia(BASE);
        Map<String, String> a = new HashMap<>(); for (String k : CLAVES) if (prefs.contains(k)) a.put(k, prefs.getString(k, "")); if (!a.containsKey("animar") && Equipo.limitado(this)) a.put("animar", "No");
        tv = esTv(a.get("modo")); ui = new Interfaz(this, bib, a, tv); ui.version = nombreVersion(); ui.animar = ui.ajuste("animar", "Sí").equals("Sí"); orientar();
        vista = new Vista(this); caratulas = new Caratulador(bib, new Runnable() { @Override public void run() { vista.postInvalidate(); } }); caratulas.publica = ui.ajuste("caratulas", "Sí").equals("Sí");
        mandos = new Mandos(this, new Runnable() { @Override public void run() { ui.mandos = mandos.cantidad(); ui.armar(); vista.invalidate(); } }); ui.mandos = mandos.cantidad(); setContentView(vista); vista.requestFocus(); Equipo.inmersivo(getWindow());
        if (System.currentTimeMillis() - prefs.getLong("catalogo", 0) > 15L * 60000) catalogo(false);
        ppal.postDelayed(new Runnable() { @Override public void run() { if (!isDestroyed()) version(false); } }, 1500);
    }

    private boolean esTv(String modo) { return "TV".equals(modo) || !"Celular".equals(modo) && Equipo.esTv(this); }
    private void orientar() { setRequestedOrientation(tv ? ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE : ActivityInfo.SCREEN_ORIENTATION_FULL_USER); }
    /** ROM de prueba propia (CC0): permite comprobar imagen, sonido y mando sin cargar nada. */
    private void demostracion() { File f = new File(bib.snes, "Prueba de imagen y mando.sfc"); if (prefs.getBoolean("demo", false)) return; try (InputStream i = getAssets().open("sbc-diagnostic.sfc"); OutputStream o = new FileOutputStream(f)) { byte[] b = new byte[8192]; for (int n; (n = i.read(b)) > 0; ) o.write(b, 0, n); prefs.edit().putBoolean("demo", true).apply(); } catch (IOException ignored) { } }
    @Override public void onWindowFocusChanged(boolean f) { super.onWindowFocusChanged(f); if (f) Equipo.inmersivo(getWindow()); }
    private boolean alFrente;
    @Override protected void onPause() { super.onPause(); alFrente = false; }
    @Override protected void onResume() { super.onResume(); alFrente = true; if (nueva != null) { final Actualizacion a = nueva; if (!esperaPermiso) ofrecer(a); else if (getPackageManager().canRequestPackageInstalls()) descargarVersion(a); else { esperaPermiso = false; nueva = null; avisar("Sin ese permiso no se puede actualizar"); } } if (caratulas != null) { caratulas.pausa = false; vista.invalidate(); } }
    @Override protected void onStop() { super.onStop(); if (caratulas != null) caratulas.liberar(); if (vista != null && vista.g != null) vista.g.liberar(); }
    @Override protected void onDestroy() { cancelar = true; tareas.shutdownNow(); if (caratulas != null) caratulas.cerrar(); if (mandos != null) mandos.cerrar(); super.onDestroy(); }

    // ---------- tareas ----------
    private interface Trabajo { String hacer() throws Exception; }
    private void trabajar(String texto, final Trabajo t) { trabajar(texto, t, null); }
    private void trabajar(String texto, final Trabajo t, final Runnable listo) {
        if (trabajando) { avisar("Espera a que termine la tarea actual"); return; } trabajando = true; cancelar = false; ui.ocupado = texto; vista.invalidate();
        tareas.execute(new Runnable() { @Override public void run() { String r; boolean exito = false; try { r = t.hacer(); exito = true; } catch (Exception e) { r = e instanceof java.net.UnknownHostException || e instanceof java.net.SocketTimeoutException || e instanceof java.net.ConnectException ? "Sin conexión a internet" : e.getMessage() == null ? "No se pudo completar" : e.getMessage(); } final String m = r; final boolean ok = exito;
            ppal.post(new Runnable() { @Override public void run() { trabajando = false; if (isDestroyed()) return; ui.ocupado = ""; ui.progreso("", "", 0); bib.refrescar(); caratulas.reiniciar(); ui.cambioBiblioteca(); if (m != null) avisar(m); vista.invalidate(); if (ok && !cancelar && listo != null && alFrente) listo.run(); } }); } });
    }
    private void avisar(String t) { ui.avisar(t, System.currentTimeMillis()); vista.invalidate(); vista.postInvalidateDelayed(4300); }
    private void estado(final String t) { ppal.post(new Runnable() { @Override public void run() { if (trabajando) { ui.ocupado = t; vista.invalidate(); } } }); }
    @Override public void actualizar() { catalogo(true); }
    private void catalogo(final boolean visible) {
        if (trabajando) return;
        trabajar(visible ? "Actualizando catálogo…" : "", new Trabajo() { @Override public String hacer() throws Exception {
            try { bib.usarCatalogo(new String(Red.bytes(CATALOGO, 8 << 20), StandardCharsets.UTF_8), BASE); prefs.edit().putLong("catalogo", System.currentTimeMillis()).apply(); } catch (FileNotFoundException e) { return visible ? "Todavía no hay catálogo publicado" : null; } catch (IllegalArgumentException e) { return visible ? "El catálogo tiene un error: " + e.getMessage() : null; } catch (IOException e) { if (visible) throw e; return null; }
            Catalogo c = bib.catalogo; int n = c.juegos.size() + c.packs.size(); return !visible ? null : (n == 1 ? "1 publicación" : n + " publicaciones") + (c.sinLicencia > 0 ? " · " + c.sinLicencia + " sin licencia" : "") + (c.noValidos > 0 ? " · " + c.noValidos + " no válidas" : ""); } });
    }
    @Override public void descargar(final Juego j) {
        prepararYJugar(j, bib.partida(j).isFile());
    }
    /** Seleccionar Jugar prepara únicamente el archivo elegido y los requisitos de ese juego. */
    private void prepararYJugar(final Juego j, final boolean continuar) {
        if (trabajando) { avisar("Espera a que termine la tarea actual"); return; }
        trabajar("Preparando " + j.titulo + "…", new Trabajo() { @Override public String hacer() throws Exception {
            if (j.sistema == Sistema.NEOGEO && !bib.tieneBios("neogeo") && bib.catalogo.biosNeoGeo == null) {
                try { bib.usarCatalogo(new String(Red.bytes(CATALOGO, 8 << 20), StandardCharsets.UTF_8), BASE); } catch (IOException e) { throw new IOException("No se pudo comprobar la BIOS de Neo Geo. Intenta nuevamente."); }
            }
            bib.prepararJuego(j, avance(j.id), avance(null));
            return null;
        } }, new Runnable() { @Override public void run() {
            for (Juego actual : bib.todos()) if (actual.id.equals(j.id) && actual.instalado()) { jugar(actual, continuar); return; }
            avisar("El juego no está listo. Intenta nuevamente.");
        }});
        ui.progreso(j.id, "Preparando…", 0); ui.armar(); vista.invalidate();
    }
    private Red.Avance avance(final String id) {
        return new Red.Avance() { private long antes; @Override public boolean paso(final long h, final long t) {
            long a = SystemClock.uptimeMillis(); if (a - antes > 200) { antes = a; ppal.post(new Runnable() { @Override public void run() { if (!trabajando) return; String x = Interfaz.tamano(h) + (t > 0 ? " de " + Interfaz.tamano(t) : ""); if (id == null) ui.ocupado = "Descargando " + x; else ui.progreso(id, x, t > 0 ? h / (float) t : 0); vista.invalidate(); } }); } return !cancelar; } };
    }
    @Override public void cancelar() { cancelar = true; }
    @Override public void instalar(final Catalogo.Pack p) {
        trabajar("Descargando pack…", new Trabajo() { @Override public String hacer() throws Exception { File f = new File(getCacheDir(), "pack.zip"); new File(f.getPath() + ".parcial").delete(); try { Red.archivo(p.url, f, p.bytes, p.sha256, avance(null)); try (InputStream i = new FileInputStream(f)) { return importador().importar(i, "pack.zip").resumen(); } } finally { f.delete(); } } });
    }
    private Importador importador() { return new Importador(bib.arcade, bib.snes, bib.caratulas, new Importador.Paso() { @Override public void archivo(String n) { estado("Cargando " + n); } }); }

    // ---------- actualizaciones ----------
    private String nombreVersion() { try { return getPackageManager().getPackageInfo(getPackageName(), 0).versionName; } catch (PackageManager.NameNotFoundException e) { return "4"; } }
    private Actualizacion nueva; private boolean esperaPermiso, avisoVisible;
    @Override public void buscarVersion() { version(true); }
    /** Consulta aparte de las demás tareas: no molesta si no hay conexión. */
    private void version(final boolean visible) {
        if (visible) avisar("Buscando actualización…");
        new Thread(new Runnable() { @Override public void run() {
            Actualizacion a = null; String m = "Ya tienes la última versión"; try { a = Actualizacion.leer(new String(Red.bytes(Actualizador.AVISO, 65536), StandardCharsets.UTF_8), Actualizador.instalada(PrincipalActivity.this)); } catch (FileNotFoundException e) { /* nada publicado */ } catch (IOException e) { m = "Sin conexión a internet"; } catch (RuntimeException e) { m = "No se pudo revisar la versión"; }
            final Actualizacion n = a; final String t = m; ppal.post(new Runnable() { @Override public void run() { if (isDestroyed()) return; if (n != null) ofrecer(n); else if (visible) avisar(t); } }); } }, "version").start();
    }
    private void ofrecer(final Actualizacion a) {
        if (avisoVisible || !alFrente) { nueva = a; return; } avisoVisible = true; nueva = null;
        AlertDialog d = new AlertDialog.Builder(this).setTitle("Nueva versión " + a.version).setMessage((a.novedades.isEmpty() ? "" : a.novedades + "\n\n") + "Se instala encima: tus juegos y partidas se conservan.").setPositiveButton("Actualizar", new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface x, int k) { descargarVersion(a); } }).setNegativeButton("Después", null).create();
        d.setOnDismissListener(new DialogInterface.OnDismissListener() { @Override public void onDismiss(DialogInterface x) { avisoVisible = false; } }); d.show();
    }
    private void descargarVersion(final Actualizacion a) {
        if (Build.VERSION.SDK_INT >= 26 && !getPackageManager().canRequestPackageInstalls() && !esperaPermiso) {
            esperaPermiso = true; nueva = a; try { startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + getPackageName()))); Toast.makeText(this, "Permite instalar desde Smart Box Retro y vuelve", Toast.LENGTH_LONG).show(); return; } catch (ActivityNotFoundException e) { /* el instalador del equipo lo pedirá */ }
        }
        esperaPermiso = false; nueva = null;
        trabajar("Descargando actualización…", new Trabajo() { @Override public String hacer() throws Exception { File f = new File(getCacheDir(), "actualizacion-" + a.codigo + ".apk"); File[] l = getCacheDir().listFiles(); if (l != null) for (File x : l) if (x.getName().startsWith("actualizacion-") && !x.getName().startsWith(f.getName())) x.delete(); f.delete(); Red.archivo(a.url, f, a.bytes, a.sha256, avance(null)); estado("Instalando…"); try { Actualizador.instalar(PrincipalActivity.this, f, a); } finally { f.delete(); } return "Confirma la instalación. La app se cerrará un momento"; } });
    }

    // ---------- importar ----------
    @Override public void importar() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*").putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
        try { startActivityForResult(i, ELEGIR); } catch (ActivityNotFoundException e) { importarUsb(); } // muchos TV Box no traen selector
    }
    @Override protected void onActivityResult(int q, int r, Intent d) {
        super.onActivityResult(q, r, d);
        if (q == JUGAR) { bib.refrescar(); if (d == null) avisar("El juego se cerró de forma inesperada"); else if (d.getBooleanExtra("reabrir", false)) for (final Juego j : bib.todos()) if (j.id.equals(d.getStringExtra("id")) && j.instalado()) { ppal.postDelayed(new Runnable() { @Override public void run() { if (!isDestroyed()) jugar(j, bib.partida(j).isFile()); } }, 900); return; } if (d != null) { for (String k : new String[]{"imagen", "lineas"}) if (d.getStringExtra(k) != null) { ui.ajustes.put(k, d.getStringExtra(k)); prefs.edit().putString(k, d.getStringExtra(k)).apply(); } if (d.getStringExtra("fallo") != null) avisar(d.getStringExtra("fallo")); } ui.cambioBiblioteca(); vista.invalidate(); return; }
        if (q != ELEGIR || r != RESULT_OK || d == null) return; final List<Uri> l = new ArrayList<>(); if (d.getClipData() != null) for (int i = 0; i < d.getClipData().getItemCount(); i++) l.add(d.getClipData().getItemAt(i).getUri()); else if (d.getData() != null) l.add(d.getData());
        cargar(l.size(), new Fuente() { @Override public String nombre(int i) { return nombreDe(l.get(i)); } @Override public InputStream abrir(int i) throws IOException { return getContentResolver().openInputStream(l.get(i)); } });
    }
    private interface Fuente { String nombre(int i); InputStream abrir(int i) throws IOException; }
    private void cargar(final int n, final Fuente f) {
        trabajar("Cargando…", new Trabajo() { @Override public String hacer() throws Exception {
            Importador.Resultado t = new Importador.Resultado(); String error = null; for (int i = 0; i < n; i++) try (InputStream in = f.abrir(i)) { if (in == null) throw new IOException("No se pudo abrir el archivo"); Importador.Resultado r = importador().importar(in, f.nombre(i)); t.juegos.addAll(r.juegos); t.bios.addAll(r.bios); t.omitidos.addAll(r.omitidos); t.repetidos += r.repetidos; } catch (IOException e) { error = e.getMessage(); }
            return error != null && t.juegos.isEmpty() && t.bios.isEmpty() && t.repetidos == 0 ? error : t.resumen() + (error != null ? " · " + error : ""); } });
    }
    private String nombreDe(Uri u) { try (Cursor c = getContentResolver().query(u, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null)) { if (c != null && c.moveToFirst() && c.getString(0) != null) return c.getString(0); } catch (RuntimeException ignored) { } String p = u.getLastPathSegment(); return p == null ? "" : p; }
    @Override public void importarUsb() {
        if (Build.VERSION.SDK_INT <= 29 && checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE) != PackageManager.PERMISSION_GRANTED) { requestPermissions(new String[]{Manifest.permission.READ_EXTERNAL_STORAGE}, PERMISO); return; } listarUsb();
    }
    @Override public void onRequestPermissionsResult(int q, String[] p, int[] r) { super.onRequestPermissionsResult(q, p, r); if (q == PERMISO) { if (r.length > 0 && r[0] == PackageManager.PERMISSION_GRANTED) listarUsb(); else avisar("Sin permiso no se puede leer el USB"); } }
    private void listarUsb() {
        final List<File> l = new ArrayList<>(); Set<String> v = new HashSet<>(); for (File d : getExternalFilesDirs(null)) if (d != null) recorrer(d, 3, l, v);
        if (Build.VERSION.SDK_INT <= 29) { recorrer(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), 2, l, v); for (String b : new String[]{"/storage", "/mnt/usb", "/mnt/media_rw"}) { File[] u = new File(b).listFiles(); if (u != null) for (File x : u) if (!x.getName().equals("emulated") && !x.getName().equals("self")) recorrer(x, 3, l, v); } }
        if (l.isEmpty()) { File[] e = getExternalFilesDirs(null); new AlertDialog.Builder(this).setTitle("No encontré juegos").setMessage("Copia tus ZIP al USB, o a esta carpeta del equipo:\n\n" + (e.length > 0 && e[0] != null ? e[0].getPath() : "Descargas")).setPositiveButton("Entendido", null).show(); return; }
        String[] n = new String[l.size() + 1]; n[0] = "Cargar todos (" + l.size() + ")"; for (int i = 0; i < l.size(); i++) n[i + 1] = l.get(i).getName() + "   " + Interfaz.tamano(l.get(i).length());
        new AlertDialog.Builder(this).setTitle("Elige qué cargar").setItems(n, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int k) { final List<File> s = k == 0 ? l : Collections.singletonList(l.get(k - 1)); cargar(s.size(), new Fuente() { @Override public String nombre(int i) { return s.get(i).getName(); } @Override public InputStream abrir(int i) throws IOException { return new FileInputStream(s.get(i)); } }); } }).show();
    }
    private static void recorrer(File d, int nivel, List<File> l, Set<String> v) { File[] f = d.listFiles(); if (f == null || l.size() > 500) return; for (File x : f) if (x.isDirectory()) { if (nivel > 0 && !x.getName().startsWith(".") && !x.getName().equals("Android")) recorrer(x, nivel - 1, l, v); } else if (x.getName().toLowerCase(Locale.ROOT).matches(".*\\.(zip|sfc|smc)") && v.add(x.getName() + x.length())) l.add(x); }

    // ---------- resto ----------
    @Override public void jugar(Juego j, boolean continuar) {
        if (!j.instalado() || !j.archivo.isFile() || bib.biosFaltante(j) != null) { prepararYJugar(j, continuar); return; }
        if (trabajando && !ui.ocupado.isEmpty()) { avisar("Espera a que termine la tarea actual"); return; } bib.jugado(j, System.currentTimeMillis()); String t = ui.ajuste("tactil", "Media"), m = prefs.getString("mapa", ""); int[] mapa = null; if (!m.isEmpty()) { String[] p = m.split(","); mapa = new int[p.length]; for (int i = 0; i < p.length; i++) mapa[i] = Integer.parseInt(p[i]); }
        startActivityForResult(new Intent(this, JuegoActivity.class).putExtra("id", j.id).putExtra("titulo", j.titulo).putExtra("sistema", j.sistema.id).putExtra("ruta", j.archivo.getPath()).putExtra("partida", bib.partida(j).getPath()).putExtra("continuar", continuar).putExtra("tv", tv).putExtra("imagen", ui.ajuste("imagen", "Original")).putExtra("lineas", ui.ajuste("lineas", "No")).putExtra("vibrar", ui.ajuste("vibrar", "Sí").equals("Sí")).putExtra("opacidad", t.equals("Baja") ? .8f : t.equals("Alta") ? .3f : .55f).putExtra("velocidad", ui.ajuste("velocidad", "No").equals("Sí")).putExtra("mapa", mapa), JUGAR);
    }
    @Override public void ajuste(String k, String v) { prefs.edit().putString(k, v).apply(); if (k.equals("caratulas")) { caratulas.publica = v.equals("Sí"); caratulas.reiniciar(); } if (k.equals("modo")) { tv = esTv(v); ui.tv = tv; orientar(); vista.medir(); } vista.invalidate(); }
    @Override public void mapear(int[] t) { StringBuilder b = new StringBuilder(); for (int x : t) b.append(b.length() > 0 ? "," : "").append(x); prefs.edit().putString("mapa", b.toString()).apply(); avisar("Mando configurado"); }
    @Override public void buscar(String actual) {
        final EditText e = new EditText(this); e.setSingleLine(true); e.setText(actual); e.setInputType(InputType.TYPE_CLASS_TEXT); e.setHint("Nombre del juego"); final AlertDialog d = new AlertDialog.Builder(this).setTitle("Buscar juego").setView(e).setPositiveButton("Buscar", new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface x, int k) { ui.buscar(e.getText().toString()); vista.invalidate(); } }).setNegativeButton("Cancelar", null).create();
        d.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE); d.show(); e.requestFocus();
    }
    @Override public void licencias() { String t; try (InputStream i = getAssets().open("licenses/RESUMEN.txt"); ByteArrayOutputStream o = new ByteArrayOutputStream()) { byte[] b = new byte[8192]; for (int n; (n = i.read(b)) > 0; ) o.write(b, 0, n); t = o.toString("UTF-8"); } catch (IOException e) { t = "GPL-3.0-or-later"; } new AlertDialog.Builder(this).setTitle("Licencias").setMessage(t).setPositiveButton("Cerrar", null).show(); }

    @Override public boolean dispatchKeyEvent(KeyEvent e) {
        int k = e.getKeyCode(); boolean baja = e.getAction() == KeyEvent.ACTION_DOWN;
        if (ui.mapeando() && k != KeyEvent.KEYCODE_BACK && !(k >= KeyEvent.KEYCODE_DPAD_UP && k <= KeyEvent.KEYCODE_DPAD_CENTER) && Mandos.esMando(e.getDevice())) { if (baja && e.getRepeatCount() == 0) { ui.capturar(k); vista.invalidate(); } return true; }
        Pantalla.Tecla t = Teclas.de(k); if (t == null) return super.dispatchKeyEvent(e); if (ui.mapeando() && t != Pantalla.Tecla.ATRAS) return true;
        if (t == Pantalla.Tecla.ATRAS) { if (!baja && !ui.tecla(t)) finish(); vista.invalidate(); return true; } if (baja && (t.ordinal() < 4 || e.getRepeatCount() == 0)) { ui.tecla(t); vista.invalidate(); } return true;
    }
    private final class Vista extends View {
        private LienzoAndroid g; private float k = 1; Vista(Context c) { super(c); setFocusable(true); setFocusableInTouchMode(true); }
        void medir() { if (getWidth() == 0) return; k = Equipo.escala(getWidth(), getHeight(), getResources().getDisplayMetrics().density, tv); g = new LienzoAndroid(getContext(), k, caratulas); ui.medida(getWidth() / k, getHeight() / k); ui.armar(); }
        @Override protected void onSizeChanged(int w, int h, int a, int b) { medir(); }
        @Override protected void onDraw(Canvas c) { if (g == null) return; g.en(c); boolean s = ui.dibujar(g, System.currentTimeMillis()); g.fin(); if (s) postInvalidateOnAnimation(); }
        @Override public boolean onTouchEvent(MotionEvent e) { int a = e.getActionMasked(); if (a == MotionEvent.ACTION_DOWN || a == MotionEvent.ACTION_MOVE || a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) { ui.toque(a == MotionEvent.ACTION_DOWN ? 0 : a == MotionEvent.ACTION_MOVE ? 1 : a == MotionEvent.ACTION_UP ? 2 : 3, e.getX() / k, e.getY() / k); invalidate(); } return true; }
    }
}
