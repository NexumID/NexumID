package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.util.*;

/**
 * Dónde buscar la carátula: catálogo propio primero, luego la base pública de miniaturas de Libretro.
 * El índice de nombres viaja en la app, así que "Juego [Esp] v1.smc" encuentra "Juego (USA).png" sin consultar listas en internet.
 */
public final class Caratulas {
    private static final class Entrada { String nombre, archivo, tipo; }
    private static Map<String, List<Entrada>> snes; private static Map<String, String> mame;
    private static final String[] REGIONES = {"(USA", "(World", "(Europe", "(Spain", "(Japan"};

    public static List<String> enlaces(Juego j, boolean publica) {
        List<String> l = new ArrayList<>(); if (!j.caratula.isEmpty()) l.add(j.caratula); if (!publica) return l;
        String ruta = j.sistema.esArcade() ? arcade(j.base()) : snes(j.base()); if (ruta == null) return l;
        String carpeta = j.sistema.esArcade() ? "MAME" : "Nintendo - Super Nintendo Entertainment System", archivo = cod(ruta.substring(0, ruta.indexOf('/'))) + "/" + cod(ruta.substring(ruta.indexOf('/') + 1)) + ".png";
        l.add("https://thumbnails.libretro.com/" + cod(carpeta) + "/" + archivo);
        l.add("https://raw.githubusercontent.com/libretro-thumbnails/" + carpeta.replace(' ', '_') + "/master/" + archivo); // respaldo
        return l;
    }
    static synchronized String arcade(String set) {
        if (mame == null) { mame = new HashMap<>(); for (String[] c : filas("/caratulas-mame.tsv")) mame.put(c[0], c[1]); }
        return mame.get(set.toLowerCase(Locale.ROOT));
    }
    private static void cargarSnes() {
        if (snes == null) {
            snes = new HashMap<>();
            for (String[] c : filas("/caratulas-snes.tsv")) { Entrada e = new Entrada(); e.tipo = c[0].equals("B") ? "Named_Boxarts/" : "Named_Titles/"; e.nombre = c[1]; e.archivo = c.length > 2 && !c[2].isEmpty() ? c[2] : c[1]; String k = clave(c[1]); List<Entrada> l = snes.get(k); if (l == null) snes.put(k, l = new ArrayList<>()); l.add(e); }
        }
    }
    private static String comercial(List<Entrada> l) { if (l != null) for (Entrada e : l) if (!e.nombre.matches(".*\\((Aftermarket|Homebrew|PD|Demo|Program|Unl|Pirate)\\b.*")) return e.nombre.replaceAll("\\s*\\(.*", ""); return null; }
    static synchronized String tituloComercial(String archivo) { cargarSnes(); String k = clave(archivo); if (k.isEmpty()) return null; List<Entrada> l = snes.get(k); return comercial(l != null ? l : parecido(k)); }
    /** El título interno tiene 21 letras como máximo, así que puede venir cortado. */
    static synchronized String tituloInterno(String t) {
        cargarSnes(); String k = clave(t); if (k.replace(" ", "").length() < 4) return null; String r = comercial(snes.get(k)); if (r != null || t.length() < 20) return r; String j = k.replace(" ", "");
        for (java.util.Map.Entry<String, List<Entrada>> e : snes.entrySet()) if (e.getKey().replace(" ", "").startsWith(j) && (r = comercial(e.getValue())) != null) return r; return null;
    }
    static synchronized String snes(String archivo) {
        cargarSnes(); String k = clave(archivo); if (k.isEmpty()) return null; List<Entrada> l = snes.get(k); if (l == null) l = parecido(k); if (l == null) return null;
        Entrada mejor = null; int nota = Integer.MAX_VALUE; for (Entrada e : l) { int n = nota(e.nombre, archivo); if (n < nota) { nota = n; mejor = e; } } return mejor.tipo + mejor.archivo;
    }
    private static int nota(String n, String archivo) {
        if (n.equalsIgnoreCase(archivo)) return -1; int r = REGIONES.length; for (int i = REGIONES.length - 1; i >= 0; i--) if (n.contains(REGIONES[i])) r = i;
        return r * 1000 + (n.contains("Beta") || n.contains("Proto") || n.contains("Sample") || n.contains("Hack") || n.contains("Pirate") ? 10000 : 0) + n.length();
    }
    /** Mismo título escrito distinto. Exige los mismos números para no confundir una parte con su secuela. */
    private static List<Entrada> parecido(String k) {
        List<Entrada> r = null; double mejor = .84; String num = numeros(k), junto = k.replace(" ", "");
        for (Map.Entry<String, List<Entrada>> e : snes.entrySet()) {
            String o = e.getKey(); if (!num.equals(numeros(o))) continue; if (o.replace(" ", "").equals(junto)) return e.getValue();
            double s = similitud(junto, o.replace(" ", "")); if (s > mejor) { mejor = s; r = e.getValue(); }
        }
        return r;
    }
    private static String numeros(String k) { StringBuilder b = new StringBuilder(); for (String p : k.split(" ")) if (p.matches("\\d+")) b.append(p).append(' '); return b.toString(); }
    private static double similitud(String a, String b) {
        if (Math.abs(a.length() - b.length()) > Math.max(a.length(), b.length()) * .2 || a.length() < 5) return 0; Map<String, Integer> m = new HashMap<>(); int igual = 0;
        for (int i = 0; i + 1 < a.length(); i++) { String g = a.substring(i, i + 2); Integer n = m.get(g); m.put(g, n == null ? 1 : n + 1); }
        for (int i = 0; i + 1 < b.length(); i++) { Integer n = m.get(b.substring(i, i + 2)); if (n != null && n > 0) { igual++; m.put(b.substring(i, i + 2), n - 1); } }
        return 2.0 * igual / (a.length() + b.length() - 2);
    }
    private static final List<String> ROMANOS = Arrays.asList("", "i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix");
    static String clave(String s) {
        String t = s.replace('_', ' ').replaceFirst("^\\s*(\\[[^\\]]*\\]|\\([^\\)]*\\))\\s*", ""); int p = t.indexOf('('), q = t.indexOf('['); if (p < 0 || q >= 0 && q < p) p = q; if (p > 0) t = t.substring(0, p);
        t = Normalizer.normalize(t, Normalizer.Form.NFD).replaceAll("\\p{M}", "").toLowerCase(Locale.ROOT).replace("&", " and ").replaceAll("['’.]", "").replaceFirst("^(.*), (the|a)\\b", "$2 $1");
        t = t.replaceAll("[^a-z0-9]+", " ").trim().replaceFirst(" v\\d+$", "").replaceFirst(" (esp|espanol|spanish|castellano|usa|eur|jap)$", ""); StringBuilder b = new StringBuilder();
        String[] w = t.split(" "); for (int i = 0; i < w.length; i++) { if (w[i].equals("the") || w[i].isEmpty()) continue; int r = i > 0 && !w[i].equals("i") ? ROMANOS.indexOf(w[i]) : -1; b.append(b.length() > 0 ? " " : "").append(r > 1 ? "" + r : w[i]); } return b.toString();
    }
    private static List<String[]> filas(String recurso) {
        List<String[]> l = new ArrayList<>();
        try (BufferedReader r = new BufferedReader(new InputStreamReader(Caratulas.class.getResourceAsStream(recurso), StandardCharsets.UTF_8))) { for (String s; (s = r.readLine()) != null; ) if (!s.isEmpty()) l.add(s.split("\t", -1)); } catch (IOException e) { throw new IllegalStateException(e); }
        return l;
    }
    private static String cod(String s) { try { return URLEncoder.encode(s, "UTF-8").replace("+", "%20"); } catch (UnsupportedEncodingException e) { throw new IllegalStateException(e); } }
}
