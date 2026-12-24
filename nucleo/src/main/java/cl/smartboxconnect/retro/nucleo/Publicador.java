package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/** Sube archivos a GitHub Releases y actualiza catalogo.json. Lo usa solo el panel; el token nunca va en la app de juegos. */
public final class Publicador {
    static String API = "https://api.github.com", SUBIDAS = "https://uploads.github.com";
    private final String repo, token; private final String etiqueta = "juegos-v4";
    public static final String ARCHIVO = "catalogo.json", TITULAR = "Licencia escrita del titular";
    public static final String[] LICENCIAS = {"Homebrew libre", "Obra propia", "Dominio público", TITULAR};

    public Publicador(String repo, String token) {
        if (!repo.matches("[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+")) throw new IllegalArgumentException("Escribe el repo como usuario/nombre");
        if (token.trim().isEmpty()) throw new IllegalArgumentException("Falta el token de GitHub");
        this.repo = repo; this.token = token.trim();
    }
    /** Razón por la que un archivo no se puede publicar, o null si está bien. */
    public static String impedimento(String archivo, String licencia) {
        String b = Catalogo.sinExtension(archivo.toLowerCase(Locale.ROOT));
        if (ArcadeDb.esBios(b)) return "Las BIOS no se publican: cada usuario carga la suya";
        if (!Arrays.asList(LICENCIAS).contains(licencia)) return "Elige la licencia del juego";
        ArcadeDb.Set a = archivo.toLowerCase(Locale.ROOT).endsWith(".zip") ? ArcadeDb.buscar(b) : null;
        if (a != null && !TITULAR.equals(licencia)) return a.titulo() + " es un juego comercial: necesitas licencia escrita de " + a.fabricante;
        if (a == null && !Catalogo.esSnes(archivo)) return "Archivo no compatible: usa SFC, SMC o un ROMset arcade";
        return null;
    }
    /** Publica o reemplaza un juego. La carátula puede ser null. */
    public void publicar(File rom, String nombre, String titulo, String licencia, File caratula, Red.Avance av) throws IOException {
        String no = impedimento(nombre, licencia); if (no != null) throw new IOException(no);
        ArcadeDb.Set a = nombre.toLowerCase(Locale.ROOT).endsWith(".zip") ? ArcadeDb.buscar(Catalogo.sinExtension(nombre)) : null;
        String limpio = nombre.replaceAll("[^A-Za-z0-9._()-]", ".");
        long rel = release(); String url = subir(rel, limpio, rom, av), car = "";
        if (caratula != null) car = subir(rel, "caratula-" + Catalogo.sinExtension(limpio) + ".png", caratula, null);
        final Map<String, Object> g = new LinkedHashMap<>();
        g.put("name", titulo.isEmpty() ? (a != null ? a.titulo() : Catalogo.sinExtension(nombre)) : titulo);
        g.put("system", a != null ? a.sistema.id : "snes"); g.put("rom", url); if (!car.isEmpty()) g.put("cover", car);
        g.put("size", rom.length()); g.put("sha256", Red.sha256(rom)); g.put("license", licencia); cambiar(url, g);
    }
    public void quitar(String url) throws IOException { cambiar(url, null); }
    public List<Object> juegos() throws IOException { return Json.list(leerCatalogo()[0] == null ? null : Json.obj(leerCatalogo()[0]).get("games")); }

    private void cambiar(String url, Map<String, Object> nuevo) throws IOException {
        for (int intento = 0; ; intento++) {
            Object[] c = leerCatalogo(); Map<String, Object> raiz = new LinkedHashMap<>(); raiz.put("version", 1L); if (c[0] != null) raiz.putAll(Json.obj(c[0]));
            List<Object> l = new ArrayList<>(); for (Object o : Json.list(raiz.get("games"))) if (!url.equals(Json.text(Json.obj(o), "rom"))) l.add(o);
            if (nuevo != null) l.add(nuevo); raiz.put("games", l);
            Map<String, Object> p = new LinkedHashMap<>(); p.put("message", nuevo == null ? "Quita un juego del catálogo" : "Publica " + nuevo.get("name"));
            p.put("content", base64(Json.write(raiz).getBytes(StandardCharsets.UTF_8))); if (c[1] != null) p.put("sha", c[1]);
            Respuesta r = pedir("PUT", API + "/repos/" + repo + "/contents/" + ARCHIVO, Json.write(p).getBytes(StandardCharsets.UTF_8), null, null);
            if (r.codigo == 409 && intento < 2) continue; // otro cambio entró a la vez: releer y repetir
            r.exigir("actualizar el catálogo"); return;
        }
    }
    private Object[] leerCatalogo() throws IOException {
        Respuesta r = pedir("GET", API + "/repos/" + repo + "/contents/" + ARCHIVO, null, null, null);
        if (r.codigo == 404) return new Object[2]; r.exigir("leer el catálogo"); Map<String, Object> m = Json.obj(Json.parse(r.texto));
        return new Object[]{Json.parse(new String(deBase64(Json.text(m, "content")), StandardCharsets.UTF_8)), Json.text(m, "sha")};
    }
    private long release() throws IOException {
        Respuesta r = pedir("GET", API + "/repos/" + repo + "/releases/tags/" + etiqueta, null, null, null);
        if (r.codigo == 404) {
            Map<String, Object> m = new LinkedHashMap<>(); m.put("tag_name", etiqueta); m.put("name", "Juegos");
            r = pedir("POST", API + "/repos/" + repo + "/releases", Json.write(m).getBytes(StandardCharsets.UTF_8), null, null);
        }
        r.exigir("abrir la publicación"); return Json.num(Json.obj(Json.parse(r.texto)), "id");
    }
    private String subir(long rel, String nombre, File f, Red.Avance av) throws IOException {
        for (int pag = 1; pag < 20; pag++) {
            Respuesta r = pedir("GET", API + "/repos/" + repo + "/releases/" + rel + "/assets?per_page=100&page=" + pag, null, null, null); r.exigir("revisar los archivos");
            List<Object> l = Json.list(Json.parse(r.texto));
            for (Object o : l) if (nombre.equals(Json.text(Json.obj(o), "name")))
                pedir("DELETE", API + "/repos/" + repo + "/releases/assets/" + Json.num(Json.obj(o), "id"), null, null, null).exigir("reemplazar el archivo");
            if (l.size() < 100) break;
        }
        Respuesta r = pedir("POST", SUBIDAS + "/repos/" + repo + "/releases/" + rel + "/assets?name=" + URLEncoder.encode(nombre, "UTF-8"), null, f, av);
        r.exigir("subir " + nombre); return Json.text(Json.obj(Json.parse(r.texto)), "browser_download_url");
    }

    private static final class Respuesta {
        int codigo; String texto;
        void exigir(String que) throws IOException {
            if (codigo >= 200 && codigo < 300) return;
            throw new IOException("No se pudo " + que + ": " + (codigo == 401 ? "el token no es válido" : codigo == 403 || codigo == 404 ? "el token no tiene permiso en ese repo" : "GitHub respondió " + codigo));
        }
    }
    private Respuesta pedir(String metodo, String url, byte[] cuerpo, File f, Red.Avance av) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        try {
            c.setRequestMethod(metodo); c.setConnectTimeout(15000); c.setReadTimeout(60000); c.setInstanceFollowRedirects(false);
            c.setRequestProperty("Authorization", "Bearer " + token); c.setRequestProperty("Accept", "application/vnd.github+json"); c.setRequestProperty("User-Agent", "SBCRetroPanel/2");
            if (cuerpo != null || f != null) {
                c.setDoOutput(true); c.setRequestProperty("Content-Type", f != null ? "application/octet-stream" : "application/json");
                if (f != null) c.setFixedLengthStreamingMode(f.length()); else c.setFixedLengthStreamingMode(cuerpo.length);
                try (OutputStream o = c.getOutputStream()) {
                    if (f == null) o.write(cuerpo);
                    else try (InputStream in = new FileInputStream(f)) {
                        byte[] b = new byte[65536]; long h = 0;
                        for (int n; (n = in.read(b)) > 0; ) { o.write(b, 0, n); h += n; if (av != null && !av.paso(h, f.length())) throw new InterruptedIOException("Subida cancelada"); }
                    }
                }
            }
            Respuesta r = new Respuesta(); r.codigo = c.getResponseCode(); InputStream in = r.codigo < 400 ? c.getInputStream() : c.getErrorStream();
            r.texto = in == null ? "" : new String(Red.leer(in, 8 << 20), StandardCharsets.UTF_8); return r;
        } finally { c.disconnect(); }
    }
    private static final String B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    static String base64(byte[] d) { // java.util.Base64 no existe antes de Android 8
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < d.length; i += 3) {
            int v = (d[i] & 255) << 16 | (i + 1 < d.length ? (d[i + 1] & 255) << 8 : 0) | (i + 2 < d.length ? d[i + 2] & 255 : 0);
            b.append(B64.charAt(v >> 18)).append(B64.charAt(v >> 12 & 63)).append(i + 1 < d.length ? B64.charAt(v >> 6 & 63) : '=').append(i + 2 < d.length ? B64.charAt(v & 63) : '=');
        }
        return b.toString();
    }
    static byte[] deBase64(String s) {
        ByteArrayOutputStream o = new ByteArrayOutputStream(); int v = 0, n = 0;
        for (char c : s.toCharArray()) { int k = B64.indexOf(c); if (k < 0) continue; v = v << 6 | k; n += 6; if (n >= 8) { n -= 8; o.write(v >> n & 255); } }
        return o.toByteArray();
    }
}
