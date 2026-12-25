package com.smartboxconnect.launcher;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;

/** Imágenes al tamaño justo: menos memoria y menos trabajo para el equipo. */
final class Pictures {
    private Pictures() {
    }

    static Bitmap decode(Resources r, int id, int targetWidth) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inScaled = false;
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeResource(r, id, o);
        int sample = 1;
        while (o.outWidth / (sample * 2) >= targetWidth) sample *= 2;
        o.inSampleSize = sample;
        o.inJustDecodeBounds = false;
        // En Android 8+ la imagen vive solo en la memoria de video
        if (Build.VERSION.SDK_INT >= 26) o.inPreferredConfig = Bitmap.Config.HARDWARE;
        Bitmap b = BitmapFactory.decodeResource(r, id, o);
        if (b == null && Build.VERSION.SDK_INT >= 26) {
            o.inPreferredConfig = Bitmap.Config.ARGB_8888;
            b = BitmapFactory.decodeResource(r, id, o);
        }
        return b;
    }

    static Bitmap decodeFile(String path, int targetWidth) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(path, o);
        int sample = 1;
        while (o.outWidth / (sample * 2) >= targetWidth) sample *= 2;
        o.inSampleSize = sample;
        o.inJustDecodeBounds = false;
        return BitmapFactory.decodeFile(path, o);
    }

    /** Convierte el icono (a veces enorme o por capas) en una imagen chica lista para dibujar. */
    static Drawable icon(Resources r, Drawable source, int size) {
        int w = Math.max(1, source.getIntrinsicWidth());
        int h = Math.max(1, source.getIntrinsicHeight());
        float scale = size / (float) Math.max(w, h);
        w = Math.max(1, Math.round(w * scale));
        h = Math.max(1, Math.round(h * scale));
        Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        source.setBounds(0, 0, w, h);
        source.draw(new Canvas(b));
        return new BitmapDrawable(r, b);
    }
}
