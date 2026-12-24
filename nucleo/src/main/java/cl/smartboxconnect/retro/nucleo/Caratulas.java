package cl.smartboxconnect.retro.nucleo;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.*;

/** Dónde buscar la carátula: catálogo propio primero, luego la base pública de miniaturas de Libretro. */
public final class Caratulas {
    static final String BASE = "https://thumbnails.libretro.com/";
    public static List<String> enlaces(Juego j, boolean publica) {
        List<String> l = new ArrayList<>(); if (!j.caratula.isEmpty()) l.add(j.caratula); if (!publica) return l;
        String carpeta, nombre;
        if (j.sistema.esArcade()) {
            ArcadeDb.Set a = ArcadeDb.buscar(j.base()); if (a == null) return l; carpeta = "MAME"; nombre = a.descripcion;
        } else { carpeta = "Nintendo - Super Nintendo Entertainment System"; nombre = j.base(); }
        nombre = nombre.replaceAll("[&*/:`<>?\\\\|\"]", "_");
        for (String tipo : new String[]{"Named_Boxarts", "Named_Titles", "Named_Snaps"}) l.add(BASE + cod(carpeta) + "/" + tipo + "/" + cod(nombre) + ".png");
        return l;
    }
    private static String cod(String s) { try { return URLEncoder.encode(s, "UTF-8").replace("+", "%20"); } catch (UnsupportedEncodingException e) { throw new IllegalStateException(e); } }
}
