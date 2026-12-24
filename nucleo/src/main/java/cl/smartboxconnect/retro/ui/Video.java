package cl.smartboxconnect.retro.ui;

/** Calcula el rectángulo del juego en la pantalla (píxeles reales). */
public final class Video {
    public static int[] cuadro(int W, int H, boolean vertical, String modo, boolean tactil, int altoJuego) {
        boolean parado = H > W; int disp = parado && tactil ? (int) (H * .56f) : H; float asp = vertical ? 3f / 4 : 4f / 3; int w, h;
        if ("Pantalla completa".equals(modo) && !parado) { w = W; h = H; }
        else { h = disp; w = Math.round(h * asp); if (w > W) { w = W; h = Math.round(w / asp); } if ("Píxel exacto".equals(modo) && altoJuego > 0 && h >= altoJuego) { h = h / altoJuego * altoJuego; w = Math.round(h * asp); } }
        return new int[]{(W - w) / 2, parado && tactil ? Math.max(0, (disp - h) / 2) : (H - h) / 2, w, h};
    }
}
