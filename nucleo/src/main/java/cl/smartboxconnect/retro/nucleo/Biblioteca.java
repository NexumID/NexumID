package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.util.*;

/** Une lo instalado en el equipo con el catálogo de GitHub y recuerda favoritos y recientes. */
public final class Biblioteca {
    public final File raiz, arcade, snes, caratulas, partidas; private final File estado, copiaCatalogo;
    private final Map<String, Object> datos = new LinkedHashMap<>();
    public Catalogo catalogo = new Catalogo(); private List<Juego> juegos = new ArrayList<>();

    public Biblioteca(File raiz) {
        this.raiz = raiz; arcade = new File(raiz, "arcade"); snes = new File(raiz, "snes"); caratulas = new File(raiz, "caratulas"); partidas = new File(raiz, "partidas");
        for (File f : new File[]{arcade, snes, caratulas, partidas}) f.mkdirs();
        estado = new File(raiz, "biblioteca.json"); copiaCatalogo = new File(raiz, "catalogo.json");
        try { datos.putAll(Json.obj(Json.parse(texto(estado)))); } catch (Exception ignored) { }
    }
    public void cargarCopia(String base) { try { catalogo = Catalogo.leer(texto(copiaCatalogo), base); } catch (Exception ignored) { } refrescar(); }
    public void usarCatalogo(String json, String base) throws IOException { Catalogo c = Catalogo.leer(json, base); escribir(copiaCatalogo, json); catalogo = c; refrescar(); }

    public synchronized void refrescar() {
        Map<String, Juego> m = new LinkedHashMap<>();
        for (Juego j : catalogo.juegos) { j.archivo = null; m.put(j.id, j); }
        for (File f : lista(arcade)) {
            String b = Catalogo.sinExtension(f.getName()); ArcadeDb.Set a = f.getName().endsWith(".zip") ? ArcadeDb.buscar(b) : null;
            if (a != null) local(m, a.sistema, b, f);
        }
        for (File f : lista(snes)) if (Catalogo.esSnes(f.getName())) local(m, Sistema.SNES, Catalogo.sinExtension(f.getName()), f);
        List<Juego> l = new ArrayList<>(m.values());
        for (Juego j : l) { Map<String, Object> d = Json.obj(datos.get(j.id)); j.favorito = Boolean.TRUE.equals(d.get("fav")); j.ultimaVez = Json.num(d, "ult"); }
        Collections.sort(l, new Comparator<Juego>() { @Override public int compare(Juego a, Juego b) { return clave(a.titulo).compareTo(clave(b.titulo)); } });
        juegos = l;
    }
    private static void local(Map<String, Juego> m, Sistema s, String base, File f) {
        String id = Juego.id(s, base); Juego j = m.get(id);
        if (j == null) { j = new Juego(); j.id = id; j.sistema = s; j.completar(); m.put(id, j); }
        j.archivo = f; if (j.bytes == 0) j.bytes = f.length();
    }
    private static File[] lista(File d) { File[] l = d.listFiles(); return l == null ? new File[0] : l; }
    public static String clave(String s) { return Normalizer.normalize(s, Normalizer.Form.NFD).replaceAll("\\p{M}", "").toLowerCase(Locale.ROOT).replaceFirst("^(the|el|la|los|las) ", ""); }

    public synchronized List<Juego> todos() { return new ArrayList<>(juegos); }
    public List<Juego> de(Sistema s) { List<Juego> l = new ArrayList<>(); for (Juego j : todos()) if (j.sistema == s) l.add(j); return l; }
    public List<Juego> favoritos() { List<Juego> l = new ArrayList<>(); for (Juego j : todos()) if (j.favorito) l.add(j); return l; }
    public List<Juego> recientes(int max) {
        List<Juego> l = new ArrayList<>(); for (Juego j : todos()) if (j.ultimaVez > 0 && j.instalado()) l.add(j);
        Collections.sort(l, new Comparator<Juego>() { @Override public int compare(Juego a, Juego b) { return Long.compare(b.ultimaVez, a.ultimaVez); } });
        return l.size() > max ? new ArrayList<>(l.subList(0, max)) : l;
    }
    public List<Juego> buscar(String q) {
        String k = clave(q.trim()); List<Juego> l = new ArrayList<>();
        for (Juego j : todos()) if (clave(j.titulo).contains(k) || j.base().toLowerCase(Locale.ROOT).contains(k)) l.add(j); return l;
    }
    public void favorito(Juego j, boolean f) { j.favorito = f; marca(j); }
    public void jugado(Juego j, long ahora) { j.ultimaVez = ahora; marca(j); }
    private synchronized void marca(Juego j) {
        Map<String, Object> d = new LinkedHashMap<>(); d.put("fav", j.favorito); d.put("ult", j.ultimaVez); datos.put(j.id, d);
        try { escribir(estado, Json.write(datos)); } catch (IOException ignored) { }
    }
    public File destino(Juego j) { return j.sistema.esArcade() ? new File(arcade, j.base() + ".zip") : new File(snes, Catalogo.nombreArchivo(j.url)); }
    public boolean tieneBios(String set) { return new File(arcade, set + ".zip").isFile(); }
    /** Instala de forma segura solo la BIOS distribuida con autorización en el catálogo. */
    public boolean sincronizarBiosNeoGeo(Red.Avance avance) throws IOException {
        File destino = new File(arcade, "neogeo.zip"); Catalogo.Pack p = catalogo.biosNeoGeo;
        if (destino.isFile() || p == null) return false;
        File temporal = new File(arcade, "bios-" + p.sha256 + ".descarga");
        try {
            Red.archivo(p.url, temporal, p.bytes, p.sha256, (h,t) -> h <= p.bytes && (avance == null || avance.paso(h,t)));
            if (temporal.length() != p.bytes) throw new IOException("Tamaño de BIOS incorrecto");
            String error = Importador.errorBiosNeoGeo(temporal); if (error != null) throw new IOException(error);
            if (!destino.exists()) Red.reemplazar(temporal, destino);
            return true;
        } finally { temporal.delete(); new File(temporal.getPath() + ".parcial").delete(); }
    }
    /** BIOS que falta para jugar, o null. */
    public String biosFaltante(Juego j) {
        if (j.sistema == Sistema.NEOGEO && !tieneBios("neogeo")) return "neogeo";
        return j.qsound && !tieneBios("qsound") ? "qsound" : null;
    }
    /** No descarga el catálogo completo ni toca partidas; solo prepara el juego seleccionado. */
    public void prepararJuego(Juego j, Red.Avance avanceJuego, Red.Avance avanceBios) throws IOException {
        if (j.sistema == Sistema.NEOGEO && !tieneBios("neogeo")) {
            if (catalogo.biosNeoGeo == null) throw new IOException("Neo Geo aún no está disponible: falta la BIOS autorizada en el catálogo.");
            sincronizarBiosNeoGeo(avanceBios);
        }
        if (biosFaltante(j) != null) throw new IOException("Falta un requisito del juego en el catálogo.");
        if (j.archivo != null && j.archivo.isFile()) return;
        long max = j.sistema.esArcade() ? Importador.MAX_ARCADE : Importador.MAX_SNES;
        if (j.url == null || j.url.isEmpty() || j.licencia == null || j.licencia.trim().isEmpty() || j.sha256 == null || !j.sha256.matches("[0-9a-fA-F]{64}") || j.bytes <= 0 || j.bytes > max)
            throw new IOException("El juego no tiene datos de descarga completos y verificados.");
        File f = destino(j);
        Red.archivo(j.url, f, j.bytes, j.sha256, (h,t) -> h <= j.bytes && (avanceJuego == null || avanceJuego.paso(h,t)));
        if (f.length() != j.bytes) { f.delete(); throw new IOException("El tamaño del juego no coincide."); }
    }
    public File partida(Juego j) { return new File(partidas, j.id.replace('/', '_') + ".estado"); }
    public File caratulaLocal(Juego j) { return new File(caratulas, (j.sistema.esArcade() ? "" : "") + j.base().toLowerCase(Locale.ROOT) + ".img"); }
    public void borrar(Juego j) { if (j.archivo != null) j.archivo.delete(); refrescar(); }
    public long espacioUsado() { long t = 0; for (File d : new File[]{arcade, snes}) for (File f : lista(d)) t += f.length(); return t; }

    static String texto(File f) throws IOException { try (InputStream in = new FileInputStream(f)) { return new String(Red.leer(in, 8 << 20), StandardCharsets.UTF_8); } }
    static void escribir(File f, String s) throws IOException {
        File t = new File(f.getPath() + ".tmp"); try (OutputStream o = new FileOutputStream(t)) { o.write(s.getBytes(StandardCharsets.UTF_8)); } Red.reemplazar(t, f);
    }
}
