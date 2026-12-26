package cl.smartboxconnect.retro.nucleo;

import java.net.URI;
import java.util.*;

/** Lista publicada en GitHub. Acepta los campos de la 3.3 (name, rom, cover) más system, license, sha256, size y packs. */
public final class Catalogo {
    public static final class Pack { public String nombre, url, sha256, licencia; public long bytes; }
    public final List<Juego> juegos = new ArrayList<>();
    public final List<Pack> packs = new ArrayList<>();
    public Pack biosNeoGeo;
    public int sinLicencia, noValidos;

    public static Catalogo leer(String json, String base) {
        Catalogo c = new Catalogo(); Map<String, Object> raiz = Json.obj(Json.parse(json));
        if (!raiz.containsKey("games") && !raiz.containsKey("packs")) throw new IllegalArgumentException("El catálogo no tiene la lista \"games\"");
        Set<String> vistos = new HashSet<>();
        for (Object o : Json.list(raiz.get("games"))) {
            Map<String, Object> m = Json.obj(o); Juego j = new Juego();
            try {
                j.url = resolver(base, Json.text(m, "rom"));
                String arch = nombreArchivo(j.url); String b = sinExtension(arch);
                ArcadeDb.Set set = arch.toLowerCase(Locale.ROOT).endsWith(".zip") ? ArcadeDb.buscar(b) : null;
                j.sistema = esSnes(arch) ? Sistema.SNES : set == null ? null : set.sistema;
                boolean ok = j.sistema != null;
                if (!ok) { c.noValidos++; continue; }
                if (j.sistema.esArcade()) b = b.toLowerCase(Locale.ROOT);
                j.id = Juego.id(j.sistema, b);
            } catch (IllegalArgumentException e) { c.noValidos++; continue; }
            j.licencia = Json.text(m, "license");
            if (j.licencia.isEmpty()) { c.sinLicencia++; continue; }
            j.titulo = Json.text(m, "name"); j.anio = Json.text(m, "year"); j.fabricante = Json.text(m, "maker");
            j.sha256 = Json.text(m, "sha256").toLowerCase(Locale.ROOT); j.bytes = Json.num(m, "size");
            String car = Json.text(m, "cover"); if (!car.isEmpty()) try { j.caratula = resolver(base, car); } catch (IllegalArgumentException ignored) { }
            j.enCatalogo = true;
            if (vistos.add(j.id)) c.juegos.add(j.completar());
        }
        for (Object o : Json.list(raiz.get("packs"))) {
            Map<String, Object> m = Json.obj(o); Pack p = new Pack();
            p.licencia = Json.text(m, "license"); if (p.licencia.isEmpty()) { c.sinLicencia++; continue; }
            try { p.url = resolver(base, Json.text(m, "url")); } catch (IllegalArgumentException e) { c.noValidos++; continue; }
            p.nombre = Json.text(m, "name"); if (p.nombre.isEmpty()) p.nombre = sinExtension(nombreArchivo(p.url));
            p.sha256 = Json.text(m, "sha256").toLowerCase(Locale.ROOT); p.bytes = Json.num(m, "size"); c.packs.add(p);
        }
        Map<String, Object> mBios = Json.obj(Json.obj(raiz.get("bios")).get("neogeo"));
        if (!mBios.isEmpty()) {
            try {
                Pack p = new Pack(); p.nombre = "BIOS Neo Geo"; p.licencia = Json.text(mBios, "license");
                p.url = resolver(base, Json.text(mBios, "url")); p.sha256 = Json.text(mBios, "sha256").toLowerCase(Locale.ROOT); p.bytes = Json.num(mBios, "size");
                if (!p.licencia.isEmpty() && p.sha256.matches("[0-9a-f]{64}") && p.bytes > 0 && p.bytes <= (16L << 20) && nombreArchivo(p.url).equals("neogeo.zip")) c.biosNeoGeo = p;
                else c.noValidos++;
            } catch (IllegalArgumentException e) { c.noValidos++; }
        }
        return c;
    }
    static String resolver(String base, String ruta) {
        if (ruta.isEmpty()) throw new IllegalArgumentException("sin enlace");
        String u = URI.create(base).resolve(ruta.replace(" ", "%20").replace("[", "%5B").replace("]", "%5D")).toString();
        if (!Red.permitido(u)) throw new IllegalArgumentException("enlace fuera de GitHub");
        return u;
    }
    public static String nombreArchivo(String url) { String p = URI.create(url).getPath(); return p.substring(p.lastIndexOf('/') + 1); }
    public static String sinExtension(String n) { int p = n.lastIndexOf('.'); return p > 0 ? n.substring(0, p) : n; }
    public static boolean esSnes(String n) { n = n.toLowerCase(Locale.ROOT); return n.endsWith(".sfc") || n.endsWith(".smc"); }
}
