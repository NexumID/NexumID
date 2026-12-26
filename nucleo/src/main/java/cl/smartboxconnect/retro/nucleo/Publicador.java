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
    public static final String PACK = "Licencia no indicada en el pack";
    public static final String[] LICENCIAS = {"Homebrew libre", "Obra propia", "Dominio público", TITULAR};

    public Publicador(String repo, String token) {
        if (!repo.matches("[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+")) throw new IllegalArgumentException("Escribe el repo como usuario/nombre");
        if (token.trim().isEmpty()) throw new IllegalArgumentException("Falta el token de GitHub");
        this.repo = repo; this.token = token.trim();
    }
    /** Razón por la que un archivo no se puede publicar, o null si está bien. Revisa nombre y contenido. */
    public static String impedimento(String archivo, String licencia, File rom) throws IOException {
        String b = Catalogo.sinExtension(archivo.toLowerCase(Locale.ROOT));
        if (ArcadeDb.esBios(b)) return "Las BIOS no se publican: cada usuario carga la suya";
        if (!PACK.equals(licencia) && !Arrays.asList(LICENCIAS).contains(licencia)) return "Elige la licencia del juego";
        ArcadeDb.Set a = archivo.toLowerCase(Locale.ROOT).endsWith(".zip") ? ArcadeDb.buscar(b) : null;
        if (a != null) return a.titulo() + " es un juego comercial de " + a.fabricante;
        if (!Catalogo.esSnes(archivo)) return "Archivo no compatible: usa SFC o SMC";
        String c = Comerciales.snes(archivo, rom); return c == null ? null : c + " es un juego comercial";
    }
    private long rel = -1; private final Map<String, Long> activos = new HashMap<>();
    private void abrir() throws IOException {
        if (rel >= 0) return; activos.clear(); long r0 = release();
        for (int pag = 1; pag < 20; pag++) {
            Respuesta r = pedir("GET", API + "/repos/" + repo + "/releases/" + r0 + "/assets?per_page=100&page=" + pag, null, null, null); r.exigir("revisar los archivos"); List<Object> l = Json.list(Json.parse(r.texto));
            for (Object o : l) activos.put(Json.text(Json.obj(o), "name"), Json.num(Json.obj(o), "id")); if (l.size() < 100) break;
        }
        rel = r0;
    }
    /** Sube los archivos de un juego y devuelve su ficha, que se agrega después con agregar(). */
    public Map<String, Object> subirJuego(File rom, String nombre, String titulo, String licencia, File caratula, Red.Avance av) throws IOException {
        String no = impedimento(nombre, licencia, rom); if (no != null) throw new IllegalArgumentException(no); abrir();
        String limpio = nombre.replaceAll("[^A-Za-z0-9._()-]", "."), url = subir(limpio, rom, av), car = caratula == null ? "" : subir("caratula-" + Catalogo.sinExtension(limpio) + ".png", caratula, null);
        Map<String, Object> g = new LinkedHashMap<>(); g.put("name", titulo.isEmpty() ? Catalogo.sinExtension(nombre) : titulo); g.put("system", "snes"); g.put("rom", url); if (!car.isEmpty()) g.put("cover", car);
        g.put("size", rom.length()); g.put("sha256", Red.sha256(rom)); g.put("license", licencia); return g;
    }
    /** Agrega varias fichas con un solo cambio en el catálogo. */
    public void agregar(List<Map<String, Object>> fichas) throws IOException { if (!fichas.isEmpty()) cambiar(null, fichas); }
    public void publicar(File rom, String nombre, String titulo, String licencia, File caratula, Red.Avance av) throws IOException { agregar(Collections.singletonList(subirJuego(rom, nombre, titulo, licencia, caratula, av))); }
    public void quitar(String url) throws IOException { cambiar(url, Collections.<Map<String, Object>>emptyList()); }
    public List<Object> juegos() throws IOException { return Json.list(leerCatalogo()[0] == null ? null : Json.obj(leerCatalogo()[0]).get("games")); }

    private void cambiar(String quitar, List<Map<String, Object>> nuevos) throws IOException {
        for (int intento = 0; ; intento++) {
            Object[] c = leerCatalogo(); Map<String, Object> raiz = new LinkedHashMap<>(); raiz.put("version", 1L); if (c[0] != null) raiz.putAll(Json.obj(c[0]));
            Set<String> fuera = new HashSet<>(); if (quitar != null) fuera.add(quitar); for (Map<String, Object> n : nuevos) fuera.add(String.valueOf(n.get("rom")));
            List<Object> l = new ArrayList<>(); for (Object o : Json.list(raiz.get("games"))) if (!fuera.contains(Json.text(Json.obj(o), "rom"))) l.add(o);
            l.addAll(nuevos); raiz.put("games", l);
            Map<String, Object> p = new LinkedHashMap<>(); p.put("message", nuevos.isEmpty() ? "Quita un juego del catálogo" : nuevos.size() == 1 ? "Publica " + nuevos.get(0).get("name") : "Publica " + nuevos.size() + " juegos");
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
    private String subir(String nombre, File f, Red.Avance av) throws IOException {
        Long viejo = activos.remove(nombre); if (viejo != null) { Respuesta b = pedir("DELETE", API + "/repos/" + repo + "/releases/assets/" + viejo, null, null, null); if (b.codigo != 404) b.exigir("reemplazar el archivo"); }
        Respuesta r = pedir("POST", SUBIDAS + "/repos/" + repo + "/releases/" + rel + "/assets?name=" + URLEncoder.encode(nombre, "UTF-8"), null, f, av);
        if (r.codigo == 422) rel = -1; // quedó a medias en un intento anterior: se vuelve a leer la lista
        r.exigir("subir " + nombre); Map<String, Object> m = Json.obj(Json.parse(r.texto)); activos.put(nombre, Json.num(m, "id")); return Json.text(m, "browser_download_url");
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
