package cl.smartboxconnect.retro.ui;

import java.util.*;

/** Letra de píxeles 5x7 e íconos 12x12 propios, sin archivos de fuente. */
public final class Pixel {
    private static final Map<Character, int[]> L = new HashMap<>();
    private static void d(char c, String filas) { String[] f = filas.split(" "); int[] v = new int[f.length]; for (int i = 0; i < v.length; i++) v[i] = Integer.parseInt(f[i], 16); L.put(c, v); }
    static {
        d('A', "0E 1B 11 1F 11 11 11"); d('B', "1E 11 11 1E 11 11 1E"); d('C', "0F 19 10 10 10 19 0F"); d('D', "1E 13 11 11 11 13 1E"); d('E', "1F 10 10 1E 10 10 1F");
        d('F', "1F 10 10 1E 10 10 10"); d('G', "0F 18 10 17 11 19 0F"); d('H', "11 11 11 1F 11 11 11"); d('I', "1F 04 04 04 04 04 1F"); d('J', "07 01 01 01 11 1B 0E");
        d('K', "11 13 16 1C 16 13 11"); d('L', "10 10 10 10 10 10 1F"); d('M', "11 1B 1F 15 11 11 11"); d('N', "11 19 1D 17 13 11 11"); d('O', "0E 1B 11 11 11 1B 0E");
        d('P', "1E 11 11 1E 10 10 10"); d('Q', "0E 1B 11 11 15 12 0D"); d('R', "1E 11 11 1E 16 13 11"); d('S', "0F 18 10 0E 01 03 1E"); d('T', "1F 04 04 04 04 04 04");
        d('U', "11 11 11 11 11 1B 0E"); d('V', "11 11 11 1B 0A 0E 04"); d('W', "11 11 11 15 1F 1B 11"); d('X', "11 1B 0E 04 0E 1B 11"); d('Y', "11 1B 0E 04 04 04 04"); d('Z', "1F 03 06 04 0C 18 1F");
        d('0', "0E 1B 13 15 19 1B 0E"); d('1', "04 0C 1C 04 04 04 1F"); d('2', "1E 03 01 0E 18 10 1F"); d('3', "1E 03 01 0E 01 03 1E"); d('4', "02 06 0E 1A 1F 02 02"); d('5', "1F 10 1E 03 01 13 1E");
        d('6', "0E 18 10 1E 11 1B 0E"); d('7', "1F 01 03 06 04 0C 0C"); d('8', "0E 1B 11 0E 11 1B 0E"); d('9', "0E 1B 11 0F 01 03 0E"); d('.', "00 00 00 00 00 0C 0C"); d('-', "00 00 00 0E 00 00 00");
        d('\'', "0C 0C 08 00 00 00 00"); d('!', "04 04 04 04 04 00 04"); d(':', "00 0C 0C 00 0C 0C 00"); d('/', "01 03 02 04 08 18 10"); d('&', "0C 12 14 08 15 12 0D"); d('+', "00 04 04 1F 04 04 00"); d('?', "0E 1B 01 06 04 00 04");
        d('Ñ', "0E 00 11 19 15 13 11"); d('Á', "02 04 0E 11 1F 11 11"); d('É', "02 04 1F 10 1E 10 1F"); d('Í', "02 04 1F 04 04 04 1F"); d('Ó', "02 04 0E 11 11 11 0E"); d('Ú', "02 04 11 11 11 11 0E");
    }
    public static float ancho(String s, float p) { float w = 0; for (char c : s.toUpperCase(Locale.ROOT).toCharArray()) w += (c == ' ' ? 3 : 6) * p; return Math.max(0, w - p); }
    /** p = tamaño del píxel. Con brillo dibuja el metal claro/azul de la marca y su sombra. */
    public static void texto(Lienzo g, String s, float x, float y, float p, int arriba, int abajo, int sombra) {
        float cx = x;
        for (char c : s.toUpperCase(Locale.ROOT).toCharArray()) {
            if (c == ' ') { cx += 3 * p; continue; }
            int[] f = L.get(c); if (f == null) f = L.get('-');
            for (int pasada = sombra == 0 ? 1 : 0; pasada < 2; pasada++) for (int r = 0; r < 7; r++) {
                int col = pasada == 0 ? sombra : mezcla(arriba, abajo, r / 6f); float o = pasada == 0 ? p * .55f : 0;
                for (int b = 0; b < 5; b++) if ((f[r] >> (4 - b) & 1) != 0) { int e = b; while (e < 4 && (f[r] >> (3 - e) & 1) != 0) e++; g.rect(cx + b * p + o, y + r * p + o, (e - b + 1) * p, p + .2f, col); b = e; }
            }
            cx += 6 * p;
        }
    }
    public static void texto(Lienzo g, String s, float x, float y, float p, int color) { texto(g, s, x, y, p, color, color, 0); }

    // Íconos 12x12: una cadena hexadecimal de 3 dígitos por fila.
    public static final String INICIO = "060 0F0 1F8 3FC 7FE FFF 3FC 39C 39C 39C 39C 000", NEOGEO = "000 3FC 7FE 606 6F6 696 6F6 606 7FE 3FC 0F0 3FC",
        ARCADE = "0E0 1F0 1F0 1F0 0E0 040 040 04C 7FE FFF FFF 7FE", SNES = "000 000 000 7FE FFF DFB 8F5 DFB FFF 7FE 000 000", CORAZON = "000 30C 79E FFF FFF FFF 7FE 3FC 1F8 0F0 060 000",
        AJUSTES = "0F0 6F6 7FE 39C 70E E07 E07 70E 39C 7FE 6F6 0F0", LUPA = "3C0 7E0 C30 C30 C30 C30 7E0 3F0 038 01C 00E 004", FLECHA = "000 0C0 0E0 0F0 0F8 0FC 0FC 0F8 0F0 0E0 0C0 000",
        BAJAR = "0F0 0F0 0F0 0F0 7FE 3FC 1F8 0F0 060 000 FFF FFF", MAS = "0F0 0F0 0F0 0F0 FFF FFF FFF FFF 0F0 0F0 0F0 0F0", MANDO = SNES, CHECK = "000 003 007 00E 01C 038 C70 EE0 7C0 380 100 000";
    public static void icono(Lienzo g, String ic, float x, float y, float tam, int color) {
        String[] f = ic.split(" "); float p = tam / 12f;
        for (int r = 0; r < 12; r++) { int v = Integer.parseInt(f[r], 16); for (int b = 0; b < 12; b++) if ((v >> (11 - b) & 1) != 0) { int e = b; while (e < 11 && (v >> (10 - e) & 1) != 0) e++; g.rect(x + b * p, y + r * p, (e - b + 1) * p, p + .15f, color); b = e; } }
    }
    public static int mezcla(int a, int b, float t) {
        t = Math.max(0, Math.min(1, t)); int r = 0;
        for (int k = 0; k < 32; k += 8) { int x = a >>> k & 255, y = b >>> k & 255; r |= Math.round(x + (y - x) * t) << k; } return r;
    }
    public static int alfa(int c, float a) { return c & 0xFFFFFF | Math.round((c >>> 24) * Math.max(0, Math.min(1, a))) << 24; }
}
