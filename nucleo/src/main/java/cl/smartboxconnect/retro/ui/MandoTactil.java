package cl.smartboxconnect.retro.ui;

import cl.smartboxconnect.retro.nucleo.*;
import java.util.*;

/** Controles en pantalla. Los bits son los de RetroPad. El motor arcade usa: botón1=A, 2=B, 3=X, 4=Y, 5=L, 6=R. */
public final class MandoTactil {
    public static final int B = 1, Y = 2, SELECT = 4, START = 8, ARRIBA = 16, ABAJO = 32, IZQ = 64, DER = 128, A = 256, X = 512, L = 1024, R = 2048;
    public static final class Boton { public String texto; public float x, y, r, w, h; public int bits, color; }
    public final List<Boton> botones = new ArrayList<>(); public float cx, cy, cr; private final Map<Integer, Integer> dedos = new HashMap<>(); public Boton menu; private int palanca = -1;

    public void armar(Sistema s, boolean seis, float W, float H) {
        botones.clear(); boolean v = H > W; float k = v ? W / 390f : Math.min(1.05f, H / 390f);
        cr = 70 * k; cx = (v ? 88 : 104) * k; cy = v ? H - 190 * k : H - 108 * k; float bx = W - (v ? 88 : 106) * k, by = v ? H - 190 * k : H - 112 * k, r = 29 * k, d = 44 * k;
        if (s == Sistema.SNES) { cir("A", bx + d, by, r, A, 0xFFFF5A4F); cir("B", bx, by + d, r, B, 0xFFFFC23D); cir("X", bx, by - d, r, X, 0xFF3BA0FF); cir("Y", bx - d, by, r, Y, 0xFF35E0B0); caja("L", 14 * k, v ? H - 330 * k : 58 * k, 84 * k, 38 * k, L); caja("R", W - 98 * k, v ? H - 330 * k : 58 * k, 84 * k, 38 * k, R); }
        else if (s == Sistema.NEOGEO) { cir("A", bx - 49 * k, by + 40 * k, r, A, 0xFFFF5A4F); cir("B", bx - 14 * k, by - 16 * k, r, B, 0xFFFFC23D); cir("C", bx + 52 * k, by - 30 * k, r, X, 0xFF35E0B0); cir("D", bx + 42 * k, by + 38 * k, r, Y, 0xFF3BA0FF); }
        else if (seis) { r = 25 * k; float g = 55 * k; int[] b1 = {A, B, X}, b2 = {Y, L, R}; String[] t1 = {"P1", "P2", "P3"}, t2 = {"K1", "K2", "K3"}; for (int i = 0; i < 3; i++) { float e = (i == 0 ? 10 : 0) * k; cir(t1[i], bx + (i - 1) * g - 4 * k, by - 28 * k + e, r, b1[i], 0xFF3BA0FF); cir(t2[i], bx + (i - 1) * g - 4 * k, by + 28 * k + e, r, b2[i], 0xFFFF5A4F); } }
        else { r = 33 * k; cir("1", bx - 40 * k, by + 24 * k, r, A, 0xFFFF5A4F); cir("2", bx + 36 * k, by - 6 * k, r, B, 0xFF3BA0FF); cir("3", bx - 24 * k, by - 54 * k, 25 * k, X, 0xFF35E0B0); }
        float my = v ? H - 62 * k : H - 44 * k; caja(s == Sistema.SNES ? "SELECT" : "COIN", W / 2 - 86 * k, my, 78 * k, 34 * k, SELECT); caja("START", W / 2 + 8 * k, my, 78 * k, 34 * k, START);
        menu = new Boton(); menu.texto = "II"; menu.w = 44 * k; menu.h = 34 * k; menu.x = v ? W - 56 * k : W / 2 - 22 * k; menu.y = v ? 12 : 8;
    }
    private void cir(String t, float x, float y, float r, int bits, int c) { Boton b = new Boton(); b.texto = t; b.x = x; b.y = y; b.r = r; b.bits = bits; b.color = c; botones.add(b); }
    private void caja(String t, float x, float y, float w, float h, int bits) { Boton b = new Boton(); b.texto = t; b.x = x; b.y = y; b.w = w; b.h = h; b.bits = bits; b.color = Pantalla.CIAN; botones.add(b); }

    /** Devuelve true si el toque pidió el menú. */
    public boolean dedo(int id, float x, float y, boolean nuevo) {
        if (nuevo && menu != null && en(menu, x, y, 8)) return true;
        float dx = x - cx, dy = y - cy; double dist = Math.hypot(dx, dy); if (nuevo && dist < cr * 1.5f) palanca = id;
        if (id == palanca) { int m = 0; if (dist > cr * .22f) { double an = Math.toDegrees(Math.atan2(dy, dx)); if (Math.abs(an) < 67.5) m |= DER; if (Math.abs(an) > 112.5) m |= IZQ; if (an > 22.5 && an < 157.5) m |= ABAJO; if (an < -22.5 && an > -157.5) m |= ARRIBA; } dedos.put(id, m); return false; }
        int m = 0; Boton cerca = null; double mejor = 9e9; for (Boton b : botones) { if (b.r == 0) { if (en(b, x, y, 6)) m |= b.bits; continue; } double q = Math.hypot(x - b.x, y - b.y) / b.r; if (q < 1.45 && q < mejor) { mejor = q; cerca = b; } }
        if (cerca != null) { m |= cerca.bits; for (Boton b : botones) if (b != cerca && b.r > 0 && Math.hypot(x - b.x, y - b.y) / b.r < 1.12) m |= b.bits; } // entre dos botones, ambos
        dedos.put(id, m); return false;
    }
    private static boolean en(Boton b, float x, float y, float m) { return x > b.x - m && x < b.x + b.w + m && y > b.y - m && y < b.y + b.h + m; }
    public void suelta(int id) { dedos.remove(id); if (id == palanca) palanca = -1; }
    public void soltarTodo() { dedos.clear(); palanca = -1; }
    public int bits() { int m = 0; for (int v : dedos.values()) m |= v; return m; }

    public void dibujar(Lienzo g, float op) {
        int m = bits(); g.circulo(cx, cy, cr, Pixel.alfa(0xFF0C1D40, op * .75f)); g.aro(cx, cy, cr, 2, Pixel.alfa(Pantalla.CIAN, op * .6f)); float q = cr * .30f, l = cr * .84f;
        cruz(g, cx - q, cy - l, q * 2, l - q, (m & ARRIBA) != 0, op); cruz(g, cx - q, cy + q, q * 2, l - q, (m & ABAJO) != 0, op); cruz(g, cx - l, cy - q, l - q, q * 2, (m & IZQ) != 0, op); cruz(g, cx + q, cy - q, l - q, q * 2, (m & DER) != 0, op); g.rect(cx - q, cy - q, q * 2, q * 2, Pixel.alfa(0xFF35598F, op));
        for (Boton b : botones) {
            boolean p = (m & b.bits) != 0;
            if (b.r > 0) { g.circulo(b.x, b.y, b.r, Pixel.alfa(p ? b.color : Pixel.mezcla(0xFF0C1D40, b.color, .28f), p ? Math.min(1, op + .3f) : op)); g.aro(b.x, b.y, b.r, 2, Pixel.alfa(b.color, Math.min(1, op + .15f))); float t = b.texto.length() > 1 ? b.r * .085f : b.r * .115f; Pixel.texto(g, b.texto, b.x - Pixel.ancho(b.texto, t) / 2, b.y - t * 3.5f, t, Pixel.alfa(0xFFFFFFFF, Math.min(1, op + .35f))); }
            else dibujaCaja(g, b, p, op);
        }
        dibujaCaja(g, menu, false, op);
    }
    private void cruz(Lienzo g, float x, float y, float w, float h, boolean p, float op) { g.redondo(x, y, w, h, 4, Pixel.alfa(p ? Pantalla.NEON : 0xFF35598F, p ? Math.min(1, op + .3f) : op)); }
    private void dibujaCaja(Lienzo g, Boton b, boolean p, float op) { g.redondo(b.x, b.y, b.w, b.h, b.h / 2, Pixel.alfa(p ? Pantalla.NEON : 0xFF0C1D40, p ? Math.min(1, op + .3f) : op)); g.borde(b.x, b.y, b.w, b.h, b.h / 2, 1.5f, Pixel.alfa(Pantalla.CIAN, op * .7f)); float t = Math.min(b.h * .058f, 2); Pixel.texto(g, b.texto, b.x + b.w / 2 - Pixel.ancho(b.texto, t) / 2, b.y + b.h / 2 - 3.5f * t, t, Pixel.alfa(0xFFFFFFFF, Math.min(1, op + .3f))); }
}
