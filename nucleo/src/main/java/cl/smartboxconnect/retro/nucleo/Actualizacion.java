package cl.smartboxconnect.retro.nucleo;

import java.util.Map;

/** Aviso de versión nueva publicado en GitHub. */
public final class Actualizacion {
    public long codigo, bytes; public String version, url, sha256, novedades;
    /** Devuelve la actualización si es más nueva que la instalada, o null. Exige HTTPS de GitHub y huella SHA-256. */
    public static Actualizacion leer(String json, long instalada) {
        Map<String, Object> m = Json.obj(Json.parse(json)); Actualizacion a = new Actualizacion();
        a.codigo = Json.num(m, "versionCode"); a.version = Json.text(m, "version"); a.url = Json.text(m, "url"); a.sha256 = Json.text(m, "sha256").toLowerCase(java.util.Locale.ROOT); a.novedades = Json.text(m, "novedades"); a.bytes = Json.num(m, "tamano");
        if (a.codigo <= instalada) return null;
        if (!Red.permitido(a.url) || !a.sha256.matches("[0-9a-f]{64}")) throw new IllegalArgumentException("Aviso de actualización no válido");
        return a;
    }
}
