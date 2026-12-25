package cl.smartboxconnect.retro;

import android.content.Context;
import android.graphics.*;
import android.util.LruCache;
import cl.smartboxconnect.retro.nucleo.Juego;
import cl.smartboxconnect.retro.ui.Lienzo;

final class LienzoAndroid implements Lienzo {
    private Canvas c; private final float escala; private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG), imagen = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF q = new RectF(); private final Typeface normal = Typeface.create("sans-serif", Typeface.NORMAL), fuerte = Typeface.create("sans-serif-medium", Typeface.NORMAL);
    private final LruCache<String, Bitmap> cache; private final Caratulador caratulas; private final Bitmap boxi;

    LienzoAndroid(Context x, float escala, Caratulador caratulas) {
        this.escala = escala; this.caratulas = caratulas; boxi = BitmapFactory.decodeResource(x.getResources(), R.drawable.boxi);
        int max = (int) Math.min(24L << 20, Runtime.getRuntime().maxMemory() / 8);
        cache = new LruCache<String, Bitmap>(max) { @Override protected int sizeOf(String k, Bitmap b) { return b.getByteCount(); } };
    }
    LienzoAndroid en(Canvas canvas) { c = canvas; c.save(); c.scale(escala, escala); return this; }
    void fin() { c.restore(); }
    void liberar() { cache.evictAll(); }
    private Paint lleno(int color) { p.setShader(null); p.setStyle(Paint.Style.FILL); p.setColor(color); return p; }
    @Override public void rect(float x, float y, float w, float h, int color) { Paint k = lleno(color); k.setAntiAlias(false); c.drawRect(x, y, x + w, y + h, k); k.setAntiAlias(true); }
    @Override public void degradado(float x, float y, float w, float h, float r, int a, int b, boolean v) {
        if (w <= 0 || h <= 0) return; lleno(0xFFFFFFFF).setShader(new LinearGradient(x, y, v ? x : x + w, v ? y + h : y, a, b, Shader.TileMode.CLAMP)); q.set(x, y, x + w, y + h); if (r > 0) c.drawRoundRect(q, r, r, p); else c.drawRect(q, p); p.setShader(null);
    }
    @Override public void redondo(float x, float y, float w, float h, float r, int color) { q.set(x, y, x + w, y + h); c.drawRoundRect(q, r, r, lleno(color)); }
    @Override public void borde(float x, float y, float w, float h, float r, float g, int color) { Paint k = lleno(color); k.setStyle(Paint.Style.STROKE); k.setStrokeWidth(g); q.set(x, y, x + w, y + h); c.drawRoundRect(q, r, r, k); }
    @Override public void circulo(float x, float y, float r, int color) { c.drawCircle(x, y, r, lleno(color)); }
    @Override public void aro(float x, float y, float r, float g, int color) { Paint k = lleno(color); k.setStyle(Paint.Style.STROKE); k.setStrokeWidth(g); c.drawCircle(x, y, r, k); }
    @Override public void texto(String s, float x, float y, float t, int color, boolean f, int al) { Paint k = lleno(color); k.setTypeface(f ? fuerte : normal); k.setTextSize(t); k.setTextAlign(al == IZQ ? Paint.Align.LEFT : al == CENTRO ? Paint.Align.CENTER : Paint.Align.RIGHT); c.drawText(s, x, y, k); }
    @Override public float ancho(String s, float t, boolean f) { p.setTypeface(f ? fuerte : normal); p.setTextSize(t); return p.measureText(s); }
    @Override public void guardar() { c.save(); } @Override public void restaurar() { c.restore(); }
    @Override public void recortar(float x, float y, float w, float h) { c.clipRect(x, y, x + w, y + h); } @Override public void mover(float x, float y) { c.translate(x, y); }
    @Override public void enCache(String clave, float x, float y, float w, float h, Pintor pintor) {
        Bitmap b = cache.get(clave); int bw = Math.max(1, Math.round(w * escala)), bh = Math.max(1, Math.round(h * escala));
        if (b == null) {
            b = Bitmap.createBitmap(bw, bh, Bitmap.Config.RGB_565); Canvas antes = c; c = new Canvas(b); c.scale(escala, escala); pintor.pintar(this, w, h); c = antes; cache.put(clave, b);
        }
        dibujar(b, x, y, w, h, 8);
    }
    /** Imagen recortada al centro con esquinas redondas. */
    private void dibujar(Bitmap b, float x, float y, float w, float h, float r) {
        float k = Math.max(w / b.getWidth(), h / b.getHeight()); Matrix m = new Matrix(); m.setScale(k, k); m.postTranslate(x + (w - b.getWidth() * k) / 2, y + (h - b.getHeight() * k) / 2);
        BitmapShader s = new BitmapShader(b, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP); s.setLocalMatrix(m); imagen.setShader(s); q.set(x, y, x + w, y + h); c.drawRoundRect(q, r, r, imagen); imagen.setShader(null);
    }
    @Override public boolean caratula(Juego j, float x, float y, float w, float h, float r) { Bitmap b = caratulas == null ? null : caratulas.obtener(j); if (b == null) return false; dibujar(b, x, y, w, h, r); return true; }
    @Override public void recurso(String n, float x, float y, float w, float h) { q.set(x, y, x + w, y + h); c.drawBitmap(boxi, null, q, imagen); }
}
