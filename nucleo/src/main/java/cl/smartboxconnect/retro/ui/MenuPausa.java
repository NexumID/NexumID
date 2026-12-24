package cl.smartboxconnect.retro.ui;

import cl.smartboxconnect.retro.nucleo.Juego;

/** Menú de pausa sobre el juego. */
public final class MenuPausa extends Pantalla {
    public interface Acciones { void continuar(); void guardar(); void cargar(); void salir(); void imagen(); void lineas(); }
    private final Acciones a; private final Juego j; public boolean puedeGuardar, hayPartida; public String imagen = "Original", lineas = "No", mensaje = "";
    public MenuPausa(Acciones a, Juego j, boolean tv) { this.a = a; this.j = j; mostrarFoco = tv; }
    public void abrir(boolean foco) { this.foco = "continuar"; mostrarFoco = foco; mensaje = ""; armar(); }
    private float x, w;
    @Override public void armar() {
        nodos.clear(); if (W == 0) return; w = Math.min(380, W * .92f); x = H > W ? (W - w) / 2 : 0; int n = puedeGuardar ? hayPartida ? 6 : 5 : 4; float alto = Math.min(52, (H - 130) / n), y = H > W ? H * .30f : Math.max(104, (H - n * alto) / 2 + 34);
        y = fila("continuar", y, alto, a::continuar); if (puedeGuardar) { y = fila("guardar", y, alto, a::guardar); if (hayPartida) y = fila("cargar", y, alto, a::cargar); }
        y = fila("imagen", y, alto, a::imagen); y = fila("lineas", y, alto, a::lineas); fila("salir", y, alto, a::salir); asegurarFoco("continuar");
    }
    private float fila(String id, float y, float alto, Runnable r) { nodo(id, x + 22, y, w - 44, alto - 8, r); return y + alto; }
    @Override protected boolean volver() { a.continuar(); return true; }
    public boolean dibujar(Lienzo g) {
        boolean s = moverFoco(); g.rect(0, 0, W, H, 0x90030813); if (H > W) g.redondo(x, H * .30f - 100, w, H * .30f, 12, 0xF0081530); else g.degradado(0, 0, w + 60, H, 0, 0xFA0A1836, 0x000A1836, false);
        float ty = nodos.get(0).y - 72; Pixel.texto(g, "Pausa", x + 24, ty, 4, 0xFFFFFFFF, Pixel.mezcla(0xFFC9DDF5, j.sistema.color, .5f), Pixel.mezcla(0xFF050B1A, j.sistema.color, .45f)); g.texto(corta(g, mensaje.isEmpty() ? j.titulo : mensaje, 15, false, w - 48), x + 24, ty + 52, 15, mensaje.isEmpty() ? SUAVE : CIAN, false, Lienzo.IZQ);
        for (Nodo n : nodos) switch (n.id) {
            case "continuar": boton(g, n, Pixel.FLECHA, "Seguir jugando", null, true); break; case "guardar": boton(g, n, Pixel.CHECK, "Guardar partida", null, false); break; case "cargar": boton(g, n, Pixel.BAJAR, "Cargar partida", null, false); break;
            case "imagen": boton(g, n, null, "Imagen", imagen, false); break; case "lineas": boton(g, n, null, "Líneas de TV", lineas, false); break; default: boton(g, n, null, "Salir a la biblioteca", null, false);
        }
        marco(g, 8); return s;
    }
}
