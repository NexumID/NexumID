package cl.smartboxconnect.panel;

import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.*;
import android.provider.OpenableColumns;
import android.text.InputType;
import android.view.*;
import android.widget.*;
import cl.smartboxconnect.retro.nucleo.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;


/** Panel del administrador: publica juegos con licencia en GitHub y mantiene catalogo.json. */
public final class PanelActivity extends Activity {
    private static final int JUEGO = 1, CARATULA = 2, PACK = 3, FONDO = 0xFF040A18, PANEL = 0xFF10234A, NEON = 0xFF1E9BFF, TEXTO = 0xFFEAF4FF, SUAVE = 0xFF93A9CC;
    private static final class Pendiente { File archivo; String nombre; } private final List<Pendiente> pendientes = new ArrayList<>(); private File caratula;
    private SharedPreferences prefs; private EditText repo, token, titulo; private Spinner licencia; private TextView elegido, estado; private Button publicar; private LinearLayout lista; private final ExecutorService hilo = Executors.newSingleThreadExecutor(); private boolean ocupado;

    private int dp(int n) { return Math.round(n * getResources().getDisplayMetrics().density); }
    private GradientDrawable caja(int c, int borde) { GradientDrawable g = new GradientDrawable(); g.setColor(c); g.setCornerRadius(dp(8)); if (borde != 0) g.setStroke(dp(1), borde); return g; }
    private TextView texto(LinearLayout p, String t, int tam, int color, int arriba) { TextView v = new TextView(this); v.setText(t); v.setTextSize(tam); v.setTextColor(color); LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, -2); l.topMargin = dp(arriba); p.addView(v, l); return v; }
    private EditText campo(LinearLayout p, String pista, String valor, boolean secreto) { texto(p, pista, 14, SUAVE, 12); EditText e = new EditText(this); e.setText(valor); e.setTextColor(TEXTO); e.setSingleLine(true); e.setTextSize(16); e.setBackground(caja(0xFF0A1732, 0xFF2A4A86)); e.setPadding(dp(14), dp(12), dp(14), dp(12)); e.setInputType(secreto ? InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD : InputType.TYPE_CLASS_TEXT); LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, -2); l.topMargin = dp(4); p.addView(e, l); return e; }
    private Button boton(LinearLayout p, String t, boolean principal, View.OnClickListener c) { Button b = new Button(this); b.setText(t); b.setAllCaps(false); b.setTextSize(16); b.setTextColor(0xFFFFFFFF); b.setBackground(caja(principal ? 0xFF0B6FD6 : PANEL, principal ? NEON : 0)); b.setOnClickListener(c); LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, dp(50)); l.topMargin = dp(10); p.addView(b, l); return b; }

    @Override protected void onCreate(Bundle s) {
        super.onCreate(s); prefs = getSharedPreferences("panel", MODE_PRIVATE); ScrollView sc = new ScrollView(this); sc.setBackgroundColor(FONDO); sc.setFitsSystemWindows(true); LinearLayout p = new LinearLayout(this); p.setOrientation(LinearLayout.VERTICAL); p.setPadding(dp(18), dp(18), dp(18), dp(28)); sc.addView(p); setContentView(sc);
        texto(p, "Panel Smart Box Retro", 24, TEXTO, 0); texto(p, "Publica homebrew y juegos con licencia. La app los muestra sin actualizar la APK.", 15, SUAVE, 4);
        repo = campo(p, "Repositorio (usuario/nombre)", prefs.getString("repo", "NexumID/retro-juegos"), false); token = campo(p, "Token de GitHub, solo con permiso Contents de ese repositorio", prefs.getString("token", ""), true);
        texto(p, "Publicar", 19, TEXTO, 26); elegido = texto(p, "Ningún archivo elegido", 15, SUAVE, 4); boton(p, "Cargar pack ZIP o RAR", true, new View.OnClickListener() { @Override public void onClick(View v) { if (listoParaPack()) elegir(PACK, "*/*"); } }); boton(p, "Elegir ROM individual", false, new View.OnClickListener() { @Override public void onClick(View v) { if (colaLibre()) elegir(JUEGO, "*/*"); } });
        titulo = campo(p, "Nombre visible (opcional en packs)", "", false); texto(p, "Licencia (se guarda para los próximos packs)", 14, SUAVE, 12); licencia = new Spinner(this); List<String> l = new ArrayList<>(); l.add("Elegir licencia"); l.addAll(Arrays.asList(Publicador.LICENCIAS)); licencia.setAdapter(new ArrayAdapter<String>(this, android.R.layout.simple_spinner_dropdown_item, l) { @Override public View getView(int i, View c, ViewGroup g) { View v = super.getView(i, c, g); ((TextView) v).setTextColor(TEXTO); return v; } }); licencia.setBackground(caja(0xFF0A1732, 0xFF2A4A86)); licencia.setPopupBackgroundDrawable(caja(PANEL, NEON)); LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(-1, dp(50)); sl.topMargin = dp(4); p.addView(licencia, sl); int guardada = l.indexOf(prefs.getString("licencia_pack", "")); if (guardada > 0) licencia.setSelection(guardada); texto(p, "Al cargar un ZIP o RAR se publican automáticamente los juegos compatibles. Elige solo una licencia que te permita distribuirlos.", 14, SUAVE, 8);
        boton(p, "Elegir carátula (opcional)", false, new View.OnClickListener() { @Override public void onClick(View v) { elegir(CARATULA, "image/*"); } }); publicar = boton(p, "Publicar en GitHub", true, new View.OnClickListener() { @Override public void onClick(View v) { publicar(); } }); estado = texto(p, "", 15, 0xFF7FD4FF, 12);
        continuar = boton(p, "", false, new View.OnClickListener() { @Override public void onClick(View v) { if (ocupado) return; if (SubidaService.activo) startService(new Intent(PanelActivity.this, SubidaService.class).setAction(SubidaService.CANCELAR)); else { try { publicador(); } catch (IllegalArgumentException e) { estado.setText(e.getMessage()); return; } SubidaService.iniciar(PanelActivity.this); } } });
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != android.content.pm.PackageManager.PERMISSION_GRANTED) requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 9);
        texto(p, "Publicados", 19, TEXTO, 26); boton(p, "Ver lista", false, new View.OnClickListener() { @Override public void onClick(View v) { listar(); } }); lista = new LinearLayout(this); lista.setOrientation(LinearLayout.VERTICAL); p.addView(lista, new LinearLayout.LayoutParams(-1, -2));
    }
    private String rechazados = ""; private Button continuar;
    @Override protected void onResume() { super.onResume(); SubidaService.oyente = new Runnable() { @Override public void run() { runOnUiThread(new Runnable() { @Override public void run() { refrescar(); } }); } }; refrescar(); }
    @Override protected void onPause() { super.onPause(); SubidaService.oyente = null; }
    /** La subida vive en el servicio: aquí solo se muestra. */
    private void refrescar() {
        boolean hay = SubidaService.activo; int faltan = hay ? 0 : new Cola(SubidaService.carpeta(this)).faltan(); continuar.setVisibility(hay || faltan > 0 ? View.VISIBLE : View.GONE); continuar.setText(hay ? "Pausar subida" : "Continuar subida (faltan " + faltan + ")");
        if (hay || !SubidaService.texto.isEmpty() && !ocupado) estado.setText(SubidaService.texto + rechazados);
    }
    @Override protected void onDestroy() { hilo.shutdownNow(); super.onDestroy(); }
    private void elegir(int cual, String tipo) { try { startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType(tipo), cual); } catch (ActivityNotFoundException e) { estado.setText("Este equipo no tiene selector de archivos"); } }
    private interface Trabajo { String hacer() throws Exception; }
    private void trabajar(String t, final Trabajo w, final Runnable luego) {
        if (ocupado) return; ocupado = true; publicar.setEnabled(false); repo.setEnabled(false); token.setEnabled(false); licencia.setEnabled(false); estado.setText(t);
        hilo.execute(new Runnable() { @Override public void run() { String r; boolean ok = false; try { r = w.hacer(); ok = true; } catch (Exception e) { r = e instanceof java.net.UnknownHostException ? "Sin conexión a internet" : e.getMessage() == null ? "No se pudo completar" : e.getMessage(); } final String m = r; final boolean bien = ok; runOnUiThread(new Runnable() { @Override public void run() { ocupado = false; publicar.setEnabled(true); repo.setEnabled(true); token.setEnabled(true); licencia.setEnabled(true); refrescar(); estado.setText(m); if (bien && luego != null) luego.run(); } }); } });
    }
    private String nombreDe(Uri u) { try (Cursor c = getContentResolver().query(u, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null)) { if (c != null && c.moveToFirst() && c.getString(0) != null) return c.getString(0); } catch (RuntimeException ignored) { } return "archivo"; }
    private void copiar(InputStream i, File f) throws IOException { try (OutputStream o = new FileOutputStream(f)) { byte[] b = new byte[65536]; for (int n; (n = i.read(b)) > 0; ) o.write(b, 0, n); } }
    @Override protected void onActivityResult(int q, int r, Intent d) {
        super.onActivityResult(q, r, d); if (r != RESULT_OK || d == null || d.getData() == null) return; final Uri u = d.getData(); final String nombre = nombreDe(u);
        if (q == CARATULA) { trabajar("Leyendo carátula…", new Trabajo() { @Override public String hacer() throws Exception { File f = new File(getCacheDir(), "caratula"); try (InputStream i = getContentResolver().openInputStream(u)) { copiar(i, f); } caratula = f; return "Carátula lista"; } }, null); return; }
        if (q != JUEGO && q != PACK) return;
        if (Paquetes.esPack(nombre)) { cargarPack(u, nombre); return; }
        if (q == PACK) { estado.setText("Elige un archivo ZIP o RAR"); return; }
        if (!colaLibre()) return;
        final List<Pendiente> l = new ArrayList<>();
        trabajar("Leyendo " + nombre + "…", new Trabajo() { @Override public String hacer() throws Exception {
            File base = new File(getCacheDir(), "subir"); base.mkdirs(); File[] v = base.listFiles(); if (v != null) for (File x : v) x.delete();
            try (InputStream i = getContentResolver().openInputStream(u)) { if (i == null) throw new IOException("No se pudo abrir la ROM"); l.add(nuevo(base, i, nombre)); }
            return "1 juego listo para publicar"; } }, new Runnable() { @Override public void run() { pendientes.clear(); pendientes.addAll(l); caratula = null; elegido.setText(nombre); } });
    }
    private boolean colaLibre() {
        if (ocupado) return false;
        if (SubidaService.activo || !new Cola(SubidaService.carpeta(this)).vacia()) { estado.setText("Hay una subida pendiente. Termínala antes de cargar otro pack"); return false; }
        return true;
    }
    private boolean listoParaPack() {
        if (!colaLibre()) return false;
        if (licencia.getSelectedItemPosition() == 0) { estado.setText("Elige una vez la licencia de los juegos que puedes distribuir"); return false; }
        try { publicador(); } catch (IllegalArgumentException e) { estado.setText(e.getMessage()); return false; }
        prefs.edit().putString("licencia_pack", licencia.getSelectedItem().toString()).apply();
        return true;
    }
    private void cargarPack(final Uri u, final String nombre) {
        if (!listoParaPack()) return;
        final String lic = licencia.getSelectedItem().toString();
        rechazados = "";
        trabajar("Extrayendo y revisando " + nombre + "…", new Trabajo() { @Override public String hacer() throws Exception {
            try (Paquetes pack = new Paquetes(new File(getCacheDir(), "packs"))) {
                File f;
                try (InputStream i = getContentResolver().openInputStream(u)) { f = pack.preparar(i); }
                if (nombre.toLowerCase(Locale.ROOT).endsWith(".rar")) {
                    try { RarRoms.leer(f, pack); } catch (LinkageError e) { throw new IOException("Este equipo no admite el lector RAR", e); }
                } else pack.zip(f, 0);
                if (pack.roms.isEmpty()) throw new IOException("No hay ROMs SFC o SMC compatibles en el pack");
                Cola c = new Cola(SubidaService.carpeta(PanelActivity.this)); int bien = 0, fuera = 0; StringBuilder mal = new StringBuilder();
                for (Paquetes.Rom x : pack.roms) {
                    String no = Publicador.impedimento(x.nombre, lic, x.archivo);
                    if (no != null) { fuera++; if (fuera <= 40) mal.append("\n• ").append(x.nombre).append(": ").append(no); continue; }
                    c.agregar(x.archivo, x.nombre, "", lic, null); bien++;
                }
                rechazados = fuera == 0 ? "" : "\n" + fuera + " juegos quedaron fuera:" + mal;
                if (bien == 0) throw new IOException("Nada para publicar." + rechazados);
                return bien + " juegos preparados. Subiendo automáticamente…";
            }
        } }, new Runnable() { @Override public void run() {
            pendientes.clear(); caratula = null; elegido.setText(nombre); SubidaService.iniciar(PanelActivity.this);
        } });
    }
    private Pendiente nuevo(File base, InputStream i, String nombre) throws IOException { Pendiente p = new Pendiente(); p.nombre = nombre; p.archivo = File.createTempFile("rom", null, base); copiar(i, p.archivo); return p; }
    private Publicador publicador() { String r = repo.getText().toString().trim(), t = token.getText().toString().trim(); Publicador p = new Publicador(r, t); prefs.edit().putString("repo", r).putString("token", t).apply(); return p; }
    private void publicar() {
        if (!colaLibre()) return;
        if (pendientes.isEmpty()) { estado.setText("Elige primero un juego o un pack"); return; } if (licencia.getSelectedItemPosition() == 0) { estado.setText("Elige la licencia"); return; } final Publicador p; try { p = publicador(); } catch (IllegalArgumentException e) { estado.setText(e.getMessage()); return; }
        final String lic = licencia.getSelectedItem().toString(), tit = pendientes.size() == 1 ? titulo.getText().toString().trim() : ""; final List<Pendiente> l = new ArrayList<>(pendientes); final File car = l.size() == 1 ? caratula : null;
        String aviso = "Se publicará" + (l.size() == 1 ? " 1 juego" : "n " + l.size() + " juegos") + " en " + repo.getText() + " como \"" + lic + "\". Confirma que tienes derecho a distribuirlo" + (l.size() == 1 ? "." : "s.");
        new AlertDialog.Builder(this).setTitle("Publicar en GitHub").setMessage(aviso).setNegativeButton("Cancelar", null).setPositiveButton("Publicar", new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int k) {
            trabajar("Revisando y preparando…", new Trabajo() { @Override public String hacer() throws Exception { Cola c = new Cola(SubidaService.carpeta(PanelActivity.this)); int bien = 0; StringBuilder mal = new StringBuilder(); int fuera = 0; for (Pendiente x : l) { String no = Publicador.impedimento(x.nombre, lic, x.archivo); if (no != null) { fuera++; if (fuera <= 40) mal.append("\n• ").append(x.nombre).append(": ").append(no); x.archivo.delete(); continue; } c.agregar(x.archivo, x.nombre, tit, lic, car); bien++; } rechazados = fuera == 0 ? "" : "\n" + (fuera == 1 ? "1 archivo quedó" : fuera + " archivos quedaron") + " fuera:" + mal; if (bien == 0) throw new IOException("Nada para publicar." + rechazados); return "Subiendo en segundo plano"; } }, new Runnable() { @Override public void run() { pendientes.clear(); caratula = null; elegido.setText("Ningún archivo elegido"); SubidaService.iniciar(PanelActivity.this); refrescar(); } }); } }).show();
    }
    private void listar() {
        if (ocupado || SubidaService.activo) return;
        final Publicador p; try { p = publicador(); } catch (IllegalArgumentException e) { estado.setText(e.getMessage()); return; } final List<Object> l = new ArrayList<>(); final String previo = estado.getText().toString();
        trabajar("Leyendo catálogo…", new Trabajo() { @Override public String hacer() throws Exception { l.addAll(p.juegos()); return previo.contains("publicado") ? previo : l.size() == 1 ? "1 juego en el catálogo" : l.size() + " juegos en el catálogo"; } }, new Runnable() { @Override public void run() {
            lista.removeAllViews(); for (Object o : l) { final Map<String, Object> m = Json.obj(o); final String n = Json.text(m, "name"), u = Json.text(m, "rom"); Button b = boton(lista, n + "  ·  " + Json.text(m, "system") + "  ·  " + (Json.text(m, "license").isEmpty() ? "sin licencia" : Json.text(m, "license")), false, new View.OnClickListener() { @Override public void onClick(View v) { new AlertDialog.Builder(PanelActivity.this).setTitle("Quitar " + n).setMessage("Dejará de aparecer en la app. El archivo queda en Releases.").setNegativeButton("Cancelar", null).setPositiveButton("Quitar", new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int k) { trabajar("Quitando…", new Trabajo() { @Override public String hacer() throws Exception { p.quitar(u); return n + " ya no está en el catálogo"; } }, new Runnable() { @Override public void run() { listar(); } }); } }).show(); } }); b.setTextSize(14); b.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT); b.setPadding(dp(14), 0, dp(14), 0); } } });
    }
}
