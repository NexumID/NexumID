package cl.smartboxconnect.retro.ui;

import cl.smartboxconnect.retro.nucleo.Juego;
import java.util.*;

/** Carátula generada cuando el juego no tiene imagen: un sprite simétrico único por juego. */
final class Portada {
    static void pintar(Lienzo g, Juego j, float w, float h) {
        int c = j.sistema.color; long s = 1125899906842597L; for (char k : j.id.toCharArray()) s = 31 * s + k; Random r = new Random(s);
        g.degradado(0, 0, w, h, 8, Pixel.mezcla(0xFF0A1630, c, .30f), 0xFF0F2144, true);
        float p = w / 15f, ox = w / 2 - 4.5f * p, oy = h * .15f; // sprite de 9x9
        g.recortar(0, 0, w, h);
        for (int i = 0; i < 7; i++) g.rect(0, oy + 9 * p + i * p * .9f, w, p * (.10f + i * .07f), Pixel.alfa(c, .10f + i * .035f)); // horizonte de barras
        for (int y = 0; y < 9; y++) for (int x = 0; x < 5; x++) {
            float centro = 1 - (Math.abs(y - 4) + (4 - x)) / 9f; if (r.nextFloat() > .22f + centro * .75f) continue;
            int col = r.nextFloat() < .25f ? 0xFFEAF4FF : Pixel.mezcla(c, 0xFF0A1630, y / 14f);
            g.rect(ox + x * p, oy + y * p, p + .2f, p + .2f, col); if (x < 4) g.rect(ox + (8 - x) * p, oy + y * p, p + .2f, p + .2f, col);
        }
        float t = Math.max(9.5f, w * .105f); List<String> l = Pantalla.lineas(g, j.titulo, t, true, w - 16, 3); float y = h - 12 - (l.size() - 1) * t * 1.15f;
        g.degradado(0, y - t * 2.2f, w, h - y + t * 2.2f, 0, 0x000F2144, 0xFF0F2144, true);
        for (String x : l) { g.texto(x, 9, y, t, Pantalla.TEXTO, true, Lienzo.IZQ); y += t * 1.15f; }
        g.rect(0, 0, w, 3, c);
    }
}
