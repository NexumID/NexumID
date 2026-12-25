package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.util.*;

/** Subidas pendientes, guardadas en disco: si se corta la conexión o se cierra la app, continúa donde iba. */
public final class Cola {
    public interface Oyente { void avance(String texto, int hechos, int total, int porciento); boolean sigue(); /** false si se debe abandonar la espera. */ boolean esperar(int segundos); }
    private static final int POR_CATALOGO = 20;
    private final File dir, archivo; private final List<Map<String, Object>> items = new ArrayList<>(); public final List<String> rechazados = new ArrayList<>(); public int publicados, total;

    public Cola(File dir) {
        this.dir = dir; dir.mkdirs(); archivo = new File(dir, "cola.json");
        try { Map<String, Object> m = Json.obj(Json.parse(Biblioteca.texto(archivo))); for (Object o : Json.list(m.get("items"))) items.add(new LinkedHashMap<>(Json.obj(o))); for (Object o : Json.list(m.get("rechazados"))) rechazados.add(String.valueOf(o)); publicados = (int) Json.num(m, "publicados"); total = (int) Json.num(m, "total"); } catch (Exception ignored) { }
    }
    public synchronized boolean vacia() { return items.isEmpty(); }
    public synchronized int faltan() { return items.size(); }
    /** Mueve los archivos a la cola. Si la anterior terminó, empieza una cuenta nueva. */
    public synchronized void agregar(File rom, String nombre, String titulo, String licencia, File caratula) throws IOException {
        if (items.isEmpty()) { publicados = 0; total = 0; rechazados.clear(); }
        Map<String, Object> m = new LinkedHashMap<>(); m.put("rom", traer(rom).getName()); m.put("nombre", nombre); m.put("titulo", titulo); m.put("licencia", licencia); if (caratula != null) m.put("caratula", traer(caratula).getName()); items.add(m); total++; guardar();
    }
    private File traer(File f) throws IOException { File d = File.createTempFile("sub", ".dat", dir); Red.reemplazar(f, d); return d; }
    private void guardar() throws IOException { Map<String, Object> m = new LinkedHashMap<>(); m.put("items", items); m.put("rechazados", rechazados); m.put("publicados", (long) publicados); m.put("total", (long) total); Biblioteca.escribir(archivo, Json.write(m)); }
    private void quitar(Map<String, Object> m) { items.remove(m); new File(dir, Json.text(m, "rom")).delete(); if (m.containsKey("caratula")) new File(dir, Json.text(m, "caratula")).delete(); }
    public synchronized void vaciar() throws IOException { for (Map<String, Object> m : new ArrayList<>(items)) quitar(m); guardar(); }

    /** Sube lo pendiente. Lo ya subido se agrega al catálogo aunque después falle otro juego. */
    public synchronized void procesar(Publicador p, final Oyente o) throws IOException {
        try {
            for (final Map<String, Object> m : new ArrayList<>(items)) {
                if (!o.sigue()) return; if (m.containsKey("ficha")) continue; final String n = Json.text(m, "nombre"); final int van = publicados + rechazados.size() + fichas().size(); File rom = new File(dir, Json.text(m, "rom")), car = m.containsKey("caratula") ? new File(dir, Json.text(m, "caratula")) : null;
                for (int intento = 0; ; intento++) try {
                    if (!rom.isFile()) throw new IllegalArgumentException("el archivo ya no está"); o.avance(n, van, total, 0);
                    m.put("ficha", p.subirJuego(rom, n, Json.text(m, "titulo"), Json.text(m, "licencia"), car, new Red.Avance() { private int antes; @Override public boolean paso(long h, long t) { int c = (int) (h * 100 / Math.max(1, t)); if (c >= antes + 5) { antes = c; o.avance(n, van, total, c); } return o.sigue(); } })); guardar(); break;
                } catch (IllegalArgumentException e) { rechazados.add(n + ": " + e.getMessage()); quitar(m); guardar(); break; }
                catch (InterruptedIOException e) { if (!o.sigue()) return; if (intento >= 5 || !o.esperar(20)) throw e; }
                catch (IOException e) { if (String.valueOf(e.getMessage()).contains("token") || intento >= 5) throw e; o.avance("Reintentando " + n, van, total, 0); if (!o.esperar(10 << intento)) return; }
                if (fichas().size() >= POR_CATALOGO) cerrar(p);
            }
        } finally { cerrar(p); }
    }
    private List<Map<String, Object>> fichas() { List<Map<String, Object>> l = new ArrayList<>(); for (Map<String, Object> m : items) if (m.containsKey("ficha")) l.add(Json.obj(m.get("ficha"))); return l; }
    private void cerrar(Publicador p) throws IOException { List<Map<String, Object>> f = fichas(); if (f.isEmpty()) return; p.agregar(f); publicados += f.size(); for (Map<String, Object> m : new ArrayList<>(items)) if (m.containsKey("ficha")) quitar(m); guardar(); }
    public synchronized String resumen() { StringBuilder b = new StringBuilder(publicados == 1 ? "1 juego publicado" : publicados + " juegos publicados"); if (!rechazados.isEmpty()) { b.append(" · ").append(rechazados.size()).append(" no se publicaron:"); for (String r : rechazados) b.append("\n• ").append(r); } return b.toString(); }
}
