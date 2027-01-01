package com.smartboxconnect.launcher;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;

/**
 * Icono de una app como esfera de vidrio. El volumen y los brillos se pintan una sola vez;
 * en pantalla solo se dibuja la imagen lista, así no le cuesta nada al equipo.
 */
final class Orb {
    private Orb() {
    }

    static Bitmap make(Drawable source, int size) {
        Bitmap art = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(art);
        if (Build.VERSION.SDK_INT >= 26 && source instanceof AdaptiveIconDrawable) {
            // Los iconos modernos traen fondo propio y un margen de sobra: ese margen llena el círculo
            AdaptiveIconDrawable icon = (AdaptiveIconDrawable) source;
            int extra = Math.round(size * 0.25f);
            c.drawColor(Color.rgb(20, 30, 46));
            for (Drawable layer : new Drawable[]{icon.getBackground(), icon.getForeground()}) {
                if (layer == null) continue;
                layer.setBounds(-extra, -extra, size + extra, size + extra);
                layer.draw(c);
            }
        } else if (source != null) {
            classic(c, source, size);
        } else {
            c.drawColor(Color.rgb(20, 34, 52));
        }
        Bitmap ball = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        glass(new Canvas(ball), art, size);
        art.recycle();
        return ball;
    }

    /** Icono antiguo: si es un cuadro lleno se agranda hasta cubrir el círculo; si es una figura suelta va entera sobre un fondo de su color. */
    private static void classic(Canvas c, Drawable source, int size) {
        int n = 96;
        Bitmap probe = Bitmap.createBitmap(n, n, Bitmap.Config.ARGB_8888);
        float w = Math.max(1, source.getIntrinsicWidth());
        float h = Math.max(1, source.getIntrinsicHeight());
        float fit = n / Math.max(w, h);
        float pw = w * fit;
        float ph = h * fit;
        place(source, new Canvas(probe), (n - pw) / 2, (n - ph) / 2, pw, ph);
        int[] px = new int[n * n];
        probe.getPixels(px, 0, n, 0, 0, n, n);
        probe.recycle();
        int left = n, top = n, right = -1, bottom = -1;
        long r = 0, g = 0, b = 0, count = 0;
        for (int i = 0; i < px.length; i++) {
            if (Color.alpha(px[i]) < 128) continue;
            int x = i % n;
            int y = i / n;
            left = Math.min(left, x);
            right = Math.max(right, x);
            top = Math.min(top, y);
            bottom = Math.max(bottom, y);
            r += Color.red(px[i]);
            g += Color.green(px[i]);
            b += Color.blue(px[i]);
            count++;
        }
        if (count == 0) {
            c.drawColor(Color.rgb(20, 34, 52));
            return;
        }
        float bw = right - left + 1;
        float bh = bottom - top + 1;
        float cx = (left + right + 1) / 2f;
        float cy = (top + bottom + 1) / 2f;
        float radius = Math.min(bw, bh) / 2f;
        int inside = 0;
        int solid = 0;
        for (int i = 0; i < px.length; i++) {
            float dx = i % n + 0.5f - cx;
            float dy = i / n + 0.5f - cy;
            if (dx * dx + dy * dy > radius * radius * 0.94f) continue;
            inside++;
            if (Color.alpha(px[i]) >= 200) solid++;
        }
        boolean full = Math.max(bw, bh) / Math.min(bw, bh) < 1.12f && solid >= inside * 0.98f;
        float scale;
        if (full) {
            scale = size * 1.03f / Math.min(bw, bh);
        } else {
            // Fondo oscuro con el tono del icono, para que se lea cualquiera
            c.drawColor(Color.rgb((int) (r / count * 0.28f) + 14, (int) (g / count * 0.28f) + 20, (int) (b / count * 0.28f) + 32));
            scale = size * 0.80f / (float) Math.hypot(bw, bh) * 1.12f;
        }
        place(source, c, size / 2f - (cx - (n - pw) / 2) * scale, size / 2f - (cy - (n - ph) / 2) * scale, pw * scale, ph * scale);
    }

    private static void place(Drawable d, Canvas c, float x, float y, float w, float h) {
        d.setBounds(Math.round(x), Math.round(y), Math.round(x + w), Math.round(y + h));
        d.draw(c);
    }

    private static void glass(Canvas c, Bitmap art, int size) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        float m = size / 2f;
        float radius = m - 1f;
        c.drawCircle(m, m, radius, p);
        p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        c.drawBitmap(art, 0, 0, p);
        // Desde aquí todo cae solo dentro del círculo
        p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
        // Volumen: más oscuro hacia el borde de abajo
        p.setShader(new RadialGradient(m, size * 0.40f, size * 0.64f,
                new int[]{0, 0, Color.argb(70, 0, 6, 18), Color.argb(175, 0, 6, 18)},
                new float[]{0f, 0.58f, 0.82f, 1f}, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, size, size, p);
        // Luz que rebota abajo
        p.setShader(new RadialGradient(m, size * 1.02f, size * 0.36f,
                Color.argb(80, 120, 220, 255), Color.argb(0, 120, 220, 255), Shader.TileMode.CLAMP));
        c.drawRect(0, 0, size, size, p);
        // Brillo de vidrio arriba
        RectF shine = new RectF(size * 0.15f, size * 0.035f, size * 0.85f, size * 0.47f);
        p.setShader(new LinearGradient(0, shine.top, 0, shine.bottom,
                Color.argb(140, 255, 255, 255), Color.argb(8, 255, 255, 255), Shader.TileMode.CLAMP));
        c.drawOval(shine, p);
        // Borde del vidrio
        p.setXfermode(null);
        p.setStyle(Paint.Style.STROKE);
        float line = Math.max(1f, size * 0.014f);
        p.setStrokeWidth(line);
        p.setShader(new LinearGradient(0, 0, 0, size, new int[]{Color.argb(210, 235, 248, 255),
                Color.argb(70, 150, 190, 220), Color.argb(130, 90, 170, 215)}, null, Shader.TileMode.CLAMP));
        c.drawCircle(m, m, radius - line / 2, p);
    }

    /** Franja de luz en diagonal, para el reflejo de espejo. Se mueve cambiando la matriz. */
    static LinearGradient mirror(float size) {
        float w = size * 0.42f;
        return new LinearGradient(0, 0, w, w * 0.45f,
                new int[]{0x00FFFFFF, 0x30FFFFFF, 0xC8FFFFFF, 0x38FFFFFF, 0x00FFFFFF},
                new float[]{0f, 0.28f, 0.5f, 0.66f, 1f}, Shader.TileMode.CLAMP);
    }

    static void move(Matrix matrix, LinearGradient mirror, float size, float progress) {
        matrix.setTranslate(-size * 0.75f + progress * size * 1.9f, 0);
        mirror.setLocalMatrix(matrix);
    }
}
