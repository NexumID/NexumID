package cl.smartboxconnect.retro.nucleo;

import java.util.*;

/** JSON mínimo (sin dependencias): Map, List, String, Double/Long, Boolean, null. */
public final class Json {
    private final String s; private int i;
    private Json(String s) { this.s = s; }

    public static Object parse(String text) {
        Json j = new Json(text.startsWith("\uFEFF") ? text.substring(1) : text);
        Object v = j.value(0); j.ws();
        if (j.i != j.s.length()) throw j.bad();
        return v;
    }
    private IllegalArgumentException bad() { return new IllegalArgumentException("JSON inválido en la posición " + i); }
    private void ws() { while (i < s.length() && " \t\r\n".indexOf(s.charAt(i)) >= 0) i++; }
    private char next() { if (i >= s.length()) throw bad(); return s.charAt(i++); }

    private Object value(int depth) {
        if (depth > 32) throw bad();
        ws(); char c = next();
        if (c == '{') {
            Map<String, Object> m = new LinkedHashMap<>(); ws();
            if (i < s.length() && s.charAt(i) == '}') { i++; return m; }
            while (true) {
                ws(); if (next() != '"') throw bad();
                String k = string(); ws(); if (next() != ':') throw bad();
                m.put(k, value(depth + 1)); ws(); c = next();
                if (c == '}') return m; if (c != ',') throw bad();
            }
        }
        if (c == '[') {
            List<Object> l = new ArrayList<>(); ws();
            if (i < s.length() && s.charAt(i) == ']') { i++; return l; }
            while (true) { l.add(value(depth + 1)); ws(); c = next(); if (c == ']') return l; if (c != ',') throw bad(); }
        }
        if (c == '"') return string();
        i--;
        if (s.startsWith("true", i)) { i += 4; return true; }
        if (s.startsWith("false", i)) { i += 5; return false; }
        if (s.startsWith("null", i)) { i += 4; return null; }
        int a = i; while (i < s.length() && "+-0123456789.eE".indexOf(s.charAt(i)) >= 0) i++;
        String n = s.substring(a, i);
        try { if (n.matches("-?\\d{1,18}")) return Long.parseLong(n); return Double.parseDouble(n); }
        catch (NumberFormatException e) { throw bad(); }
    }
    private String string() {
        StringBuilder b = new StringBuilder();
        while (true) {
            char c = next();
            if (c == '"') return b.toString();
            if (c == '\\') {
                c = next();
                switch (c) {
                    case 'n': b.append('\n'); break; case 't': b.append('\t'); break; case 'r': b.append('\r'); break;
                    case 'b': b.append('\b'); break; case 'f': b.append('\f'); break;
                    case 'u': if (i + 4 > s.length()) throw bad();
                        try { b.append((char) Integer.parseInt(s.substring(i, i + 4), 16)); } catch (NumberFormatException e) { throw bad(); }
                        i += 4; break;
                    default: b.append(c);
                }
            } else b.append(c);
        }
    }

    public static String write(Object v) { StringBuilder b = new StringBuilder(); write(b, v, 0); return b.append('\n').toString(); }
    private static void pad(StringBuilder b, int n) { b.append('\n'); for (int k = 0; k < n; k++) b.append("  "); }
    private static void write(StringBuilder b, Object v, int d) {
        if (v instanceof Map) {
            b.append('{'); boolean f = true;
            for (Map.Entry<?, ?> e : ((Map<?, ?>) v).entrySet()) {
                if (!f) b.append(','); f = false; pad(b, d + 1); str(b, String.valueOf(e.getKey())); b.append(": "); write(b, e.getValue(), d + 1);
            }
            if (!f) pad(b, d); b.append('}');
        } else if (v instanceof Collection) {
            b.append('['); boolean f = true;
            for (Object o : (Collection<?>) v) { if (!f) b.append(','); f = false; pad(b, d + 1); write(b, o, d + 1); }
            if (!f) pad(b, d); b.append(']');
        } else if (v instanceof Number || v instanceof Boolean || v == null) b.append(v);
        else str(b, v.toString());
    }
    private static void str(StringBuilder b, String s) {
        b.append('"');
        for (char c : s.toCharArray()) {
            if (c == '"' || c == '\\') b.append('\\').append(c);
            else if (c == '\n') b.append("\\n");
            else if (c < 32) b.append(String.format("\\u%04x", (int) c));
            else b.append(c);
        }
        b.append('"');
    }

    @SuppressWarnings("unchecked") public static Map<String, Object> obj(Object o) { return o instanceof Map ? (Map<String, Object>) o : Collections.<String, Object>emptyMap(); }
    @SuppressWarnings("unchecked") public static List<Object> list(Object o) { return o instanceof List ? (List<Object>) o : Collections.emptyList(); }
    public static String text(Map<String, Object> m, String k) { Object o = m.get(k); return o == null ? "" : o.toString().trim(); }
    public static long num(Map<String, Object> m, String k) { Object o = m.get(k); return o instanceof Number ? ((Number) o).longValue() : 0; }
}
