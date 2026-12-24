package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/** Juegos que el motor arcade (MAME 0.174 reducido) puede ejecutar, extraídos del propio motor. */
public final class ArcadeDb {
    public static final class Set {
        public String nombre, padre, anio, fabricante, descripcion; public Sistema sistema;
        public boolean vertical, seisBotones, qsound;
        /** Título corto para mostrar. */
        public String titulo() {
            String t = descripcion;
            int p = t.indexOf(" ("); if (p > 0) t = t.substring(0, p);
            p = t.indexOf(" / "); if (p > 0) t = t.substring(0, p);
            return t.trim();
        }
    }
    private static Map<String, Set> todos;

    public static synchronized Map<String, Set> todos() {
        if (todos != null) return todos;
        Map<String, Set> m = new LinkedHashMap<>();
        try (BufferedReader r = new BufferedReader(new InputStreamReader(ArcadeDb.class.getResourceAsStream("/arcade.tsv"), StandardCharsets.UTF_8))) {
            for (String l; (l = r.readLine()) != null; ) {
                String[] c = l.split("\t", -1); if (c.length < 7) continue;
                Set s = new Set(); s.nombre = c[0]; s.sistema = Sistema.de(c[1]); s.padre = c[2]; s.anio = c[3]; s.fabricante = c[4];
                s.vertical = c[5].contains("V"); s.seisBotones = c[5].contains("6"); s.qsound = c[5].contains("Q"); s.descripcion = c[6];
                m.put(s.nombre, s);
            }
        } catch (IOException e) { throw new IllegalStateException(e); }
        return todos = m;
    }
    public static Set buscar(String set) { return set == null ? null : todos().get(set.toLowerCase(Locale.ROOT)); }
    public static boolean esBios(String set) { return "neogeo".equals(set) || "qsound".equals(set); }
}
