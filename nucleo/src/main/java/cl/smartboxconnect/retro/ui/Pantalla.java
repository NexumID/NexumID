package cl.smartboxconnect.retro.ui;

import java.util.*;

/** Base común: elementos enfocables, navegación con control por cercanía, toques y desplazamiento. */
public abstract class Pantalla {
    public static final int FONDO = 0xFF040A18, PANEL = 0xFF0A1732, PANEL2 = 0xFF10234A, NEON = 0xFF1E9BFF, CIAN = 0xFF7FD4FF, TEXTO = 0xFFEAF4FF, SUAVE = 0xFF93A9CC, LINEA = 0xFF1B3463;
    public enum Tecla { ARRIBA, ABAJO, IZQ, DER, OK, ATRAS, EXTRA }
    public static final class Nodo {
        public final String id; public float x, y, w, h; public final Runnable accion; public Object dato; public boolean movil;
        Nodo(String id, float x, float y, float w, float h, Runnable a) { this.id = id; this.x = x; this.y = y; this.w = w; this.h = h; accion = a; }
    }
    public float W, H; protected final List<Nodo> nodos = new ArrayList<>(); public String foco = ""; protected boolean mostrarFoco;
    protected float desp, despMax, altoVisible, topeY; private float fx, fy, fw, fh; private boolean fListo; private float velocidad;
    private float tx, ty, inicioDesp; private boolean arrastra, tocando; public boolean animar = true;

    public void medida(float w, float h) { if (w != W || h != H) { W = w; H = h; fListo = false; armar(); } }
    /** Reconstruye nodos según el estado actual. */
    public abstract void armar();
    protected abstract boolean volver();
    protected void extra(Nodo n) { }
    protected void alEnfocar(Nodo n) { }

    protected Nodo nodo(String id, float x, float y, float w, float h, Runnable a) { Nodo n = new Nodo(id, x, y, w, h, a); nodos.add(n); return n; }
    public Nodo actual() { for (Nodo n : nodos) if (n.id.equals(foco)) return n; return null; }
    protected void asegurarFoco(String preferido) { if (actual() == null) { foco = preferido; if (actual() == null && !nodos.isEmpty()) foco = nodos.get(0).id; fListo = false; } }

    public boolean tecla(Tecla t) {
        if (t == Tecla.ATRAS) return volver();
        if (!mostrarFoco) { mostrarFoco = true; if (t != Tecla.OK) return true; }
        Nodo a = actual(); if (a == null) { asegurarFoco(""); return true; }
        if (t == Tecla.OK) { a.accion.run(); return true; } if (t == Tecla.EXTRA) { extra(a); return true; }
        Nodo m = null; float mejor = Float.MAX_VALUE; float ax = a.x + a.w / 2, ay = pantY(a) + a.h / 2;
        for (Nodo n : nodos) {
            if (n == a) continue; float dx = n.x + n.w / 2 - ax, dy = pantY(n) + n.h / 2 - ay, av, lado;
            if (t == Tecla.ARRIBA || t == Tecla.ABAJO) { av = t == Tecla.ABAJO ? dy : -dy; lado = Math.max(0, Math.abs(dx) - (a.w + n.w) / 2 * .9f); if (av < Math.min(a.h, n.h) * .5f) continue; if (lado > 0 && fijoDistinto(a, n)) continue; av += Math.abs(dx) * .1f; }
            else { av = t == Tecla.DER ? dx : -dx; lado = Math.max(0, Math.abs(dy) - (a.h + n.h) / 2 * .9f); if (av < Math.min(a.w, n.w) * .5f) continue; if (lado > 0 && !(fijoDistinto(a, n) && (a.movil ? n : a).id.startsWith("s:"))) continue; av += Math.abs(dy) * .1f; }
            float p = av + lado * 3; if (p < mejor) { mejor = p; m = n; }
        }
        m = destino(a, m, t); if (m == null) return true;
        foco = m.id; ver(m); alEnfocar(m); return true;
    }
    /** Permite recordar a dónde volver al pasar entre menú y juegos. */
    protected Nodo destino(Nodo de, Nodo a, Tecla t) { return a; }
    private boolean fijoDistinto(Nodo a, Nodo b) { return a.movil != b.movil; }
    private float pantY(Nodo n) { return n.movil ? n.y - desp : n.y; }
    protected void ver(Nodo n) { if (!n.movil) return; float m = 26; if (n.y - m < topeY + desp) desp = n.y - m - topeY; if (n.y + n.h + m > topeY + desp + altoVisible) desp = n.y + n.h + m - topeY - altoVisible; limitar(); }
    protected void limitar() { desp = Math.max(0, Math.min(desp, Math.max(0, despMax))); }

    public void toque(int accion, float x, float y) { // 0 baja, 1 mueve, 2 suelta, 3 cancela
        if (accion == 0) { tx = x; ty = y; inicioDesp = desp; arrastra = false; tocando = true; velocidad = 0; mostrarFoco = false; }
        else if (accion == 1 && tocando) { if (Math.abs(y - ty) > 8) arrastra = true; if (arrastra) { float antes = desp; desp = inicioDesp + ty - y; limitar(); velocidad = desp - antes; } }
        else if (accion == 3) tocando = false;
        else if (accion == 2 && tocando) {
            tocando = false; if (arrastra) return;
            for (int i = nodos.size() - 1; i >= 0; i--) { Nodo n = nodos.get(i); float ny = pantY(n); if (x >= n.x && x < n.x + n.w && y >= ny && y < ny + n.h && (!n.movil || y > topeY && y < topeY + altoVisible)) { foco = n.id; alEnfocar(n); n.accion.run(); return; } }
            fuera();
        }
    }
    protected void fuera() { }

    /** Mueve el marco de foco con suavidad. Devuelve true mientras haga falta otro cuadro. */
    protected boolean moverFoco() {
        boolean sigue = false; if (!tocando && Math.abs(velocidad) > .5f) { desp += velocidad; velocidad *= .93f; limitar(); sigue = true; }
        Nodo n = actual(); if (n == null) return sigue; float ny = pantY(n);
        if (!fListo || !animar) { fx = n.x; fy = ny; fw = n.w; fh = n.h; fListo = true; return sigue; }
        float k = .38f; fx += (n.x - fx) * k; fy += (ny - fy) * k; fw += (n.w - fw) * k; fh += (n.h - fh) * k;
        if (Math.abs(fx - n.x) + Math.abs(fy - ny) + Math.abs(fw - n.w) + Math.abs(fh - n.h) < 1) { fx = n.x; fy = ny; fw = n.w; fh = n.h; return sigue; } return true;
    }
    protected void marco(Lienzo g, float radio) {
        if (!mostrarFoco || actual() == null) return;
        g.borde(fx - 6, fy - 6, fw + 12, fh + 12, radio + 6, 3, 0x401E9BFF); g.borde(fx - 3, fy - 3, fw + 6, fh + 6, radio + 3, 2.5f, CIAN);
    }
    protected boolean enfocado(Nodo n) { return mostrarFoco && n.id.equals(foco); }

    protected void boton(Lienzo g, Nodo n, String icono, String t, String der, boolean principal) {
        boolean f = enfocado(n); int c = principal ? NEON : PANEL2;
        if (principal) g.degradado(n.x, n.y, n.w, n.h, 8, 0xFF3BB0FF, 0xFF0B6FD6, true); else g.redondo(n.x, n.y, n.w, n.h, 8, f ? Pixel.mezcla(c, NEON, .35f) : c);
        float x = n.x + 16; if (icono != null) { Pixel.icono(g, icono, x, n.y + n.h / 2 - 9, 18, principal ? 0xFFFFFFFF : CIAN); x += 30; }
        float dw = der == null ? 0 : g.ancho(der, 14, false) + 20;
        g.texto(corta(g, t, 16, true, n.x + n.w - 12 - dw - x), x, n.y + n.h / 2 + 5.5f, 16, principal ? 0xFFFFFFFF : TEXTO, true, Lienzo.IZQ);
        if (der != null) g.texto(der, n.x + n.w - 16, n.y + n.h / 2 + 5, 14, principal ? 0xFFE3F3FF : CIAN, false, Lienzo.DER);
    }
    public static String corta(Lienzo g, String s, float tam, boolean fuerte, float max) {
        if (g.ancho(s, tam, fuerte) <= max) return s; int n = s.length(); while (n > 1 && g.ancho(s.substring(0, n).trim() + "…", tam, fuerte) > max) n--; return s.substring(0, n).trim() + "…";
    }
    public static List<String> lineas(Lienzo g, String s, float tam, boolean fuerte, float max, int maxLineas) {
        List<String> l = new ArrayList<>(); String a = "";
        for (String p : s.split(" ")) { String c = a.isEmpty() ? p : a + " " + p; if (g.ancho(c, tam, fuerte) <= max || a.isEmpty()) a = c; else { l.add(a); a = p; } }
        if (!a.isEmpty()) l.add(a); if (l.size() > maxLineas) { StringBuilder rb = new StringBuilder(); for (String q : l.subList(maxLineas - 1, l.size())) rb.append(rb.length() > 0 ? " " : "").append(q); String r = rb.toString(); l = new ArrayList<>(l.subList(0, maxLineas - 1)); l.add(corta(g, r, tam, fuerte, max)); }
        for (int i = 0; i < l.size(); i++) l.set(i, corta(g, l.get(i), tam, fuerte, max)); return l;
    }
}
