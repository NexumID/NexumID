package com.smartboxconnect.launcher;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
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

    /** Banner de Android TV al tamaño exacto de la tarjeta, ya con las esquinas redondeadas. */
    static Drawable banner(Resources r, Drawable source, int w, int h, float radius) {
        Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        float sw = Math.max(1, source.getIntrinsicWidth());
        float sh = Math.max(1, source.getIntrinsicHeight());
        // Si la forma es casi la de la tarjeta la llena; si es muy distinta se ve completa, sin cortarla
        float fill = Math.max(w / sw, h / sh);
        float fit = Math.min(w / sw, h / sh);
        float scale = fill / fit < 1.15f ? fill : fit;
        int bw = Math.round(sw * scale);
        int bh = Math.round(sh * scale);
        source.setBounds((w - bw) / 2, (h - bh) / 2, (w - bw) / 2 + bw, (h - bh) / 2 + bh);
        source.draw(c);
        Bitmap mask = Bitmap.createBitmap(w, h, Bitmap.Config.ALPHA_8);
        new Canvas(mask).drawRoundRect(0, 0, w, h, radius, radius, new Paint(Paint.ANTI_ALIAS_FLAG));
        Paint cut = new Paint(Paint.ANTI_ALIAS_FLAG);
        cut.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        c.drawBitmap(mask, 0, 0, cut);
        mask.recycle();
        return new BitmapDrawable(r, b);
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
