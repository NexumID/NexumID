package cl.smartboxconnect.retro.ui;

import cl.smartboxconnect.retro.nucleo.Juego;

/** Superficie de dibujo. En Android es un Canvas; en las pruebas, una imagen. Las medidas son en unidades lógicas. */
public interface Lienzo {
    int IZQ = 0, CENTRO = 1, DER = 2;
    interface Pintor { void pintar(Lienzo g, float w, float h); }
    void rect(float x, float y, float w, float h, int color);
    void degradado(float x, float y, float w, float h, float radio, int c1, int c2, boolean vertical);
    void redondo(float x, float y, float w, float h, float radio, int color);
    void borde(float x, float y, float w, float h, float radio, float grosor, int color);
    void circulo(float cx, float cy, float r, int color);
    void aro(float cx, float cy, float r, float grosor, int color);
    /** y es la línea base. */
    void texto(String s, float x, float y, float tam, int color, boolean fuerte, int alinear);
    float ancho(String s, float tam, boolean fuerte);
    void guardar(); void restaurar(); void recortar(float x, float y, float w, float h); void mover(float dx, float dy);
    /** Dibuja una vez y reutiliza la imagen: barato en equipos lentos. */
    void enCache(String clave, float x, float y, float w, float h, Pintor p);
    /** false si la carátula aún no está; quien implementa la pide en segundo plano. */
    boolean caratula(Juego j, float x, float y, float w, float h, float radio);
    void recurso(String nombre, float x, float y, float w, float h);
}
