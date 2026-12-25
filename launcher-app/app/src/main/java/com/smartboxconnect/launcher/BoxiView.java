package com.smartboxconnect.launcher;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.provider.Settings;
import android.view.View;

/**
 * Boxi: quieto en reposo (no gasta procesador) y animado solo mientras tiene el foco.
 * El resplandor se calcula una vez por tamaño y todo se dibuja con la aceleración de video.
 */
public final class BoxiView extends View {
    private static final float GLOW = 6f;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final ValueAnimator breath = ValueAnimator.ofFloat(0f, 1f);
    private final ValueAnimator transition = new ValueAnimator();
    private final RectF rect = new RectF();
    private final int[] glowOffset = new int[2];
    private Bitmap idle;
    private Bitmap hello;
    private Bitmap helloGlow;
    private float visibleFraction = 1f;
    private float phase;
    private float blend;
    private boolean active;
    private boolean running;

    public BoxiView(Context context) {
        super(context);
        setFocusable(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        glow.setColor(Color.rgb(35, 205, 255));
        breath.setDuration(4200);
        breath.setRepeatCount(ValueAnimator.INFINITE);
        breath.addUpdateListener(a -> {
            phase = (Float) a.getAnimatedValue();
            invalidate();
        });
        transition.setDuration(180);
        transition.addUpdateListener(a -> {
            blend = (Float) a.getAnimatedValue();
            invalidate();
        });
    }

    private Bitmap read(String name) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inScaled = false;
        return BitmapFactory.decodeResource(getResources(),
                getResources().getIdentifier(name, "drawable", getContext().getPackageName()), o);
    }

    /** Respeta el ajuste del equipo que apaga las animaciones. */
    private boolean animations() {
        return Settings.Global.getFloat(getContext().getContentResolver(),
                Settings.Global.ANIMATOR_DURATION_SCALE, 1f) > 0f;
    }

    /** Muestra a Boxi solo hasta el escritorio (65 % de la imagen). */
    public void setDeskPortrait(boolean desk) {
        visibleFraction = desk ? 0.65f : 1f;
        prepare();
        invalidate();
    }

    public void setActive(boolean value) {
        if (active == value) return;
        active = value;
        transition.cancel();
        if (running && animations()) {
            transition.setFloatValues(blend, value ? 1f : 0f);
            transition.start();
        } else {
            blend = value ? 1f : 0f;
        }
        updateBreath();
        invalidate();
    }

    public void setRunning(boolean value) {
        running = value;
        if (!value) {
            transition.cancel();
            blend = active ? 1f : 0f;
        }
        updateBreath();
        invalidate();
    }

    private void updateBreath() {
        if (running && active && animations()) {
            if (!breath.isStarted()) breath.start();
        } else {
            breath.cancel();
            phase = 0f;
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        setRunning(false);
        super.onDetachedFromWindow();
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        prepare();
    }

    /** Deja las imágenes en el tamaño exacto en que se van a dibujar. */
    private void prepare() {
        if (getWidth() == 0 || getHeight() == 0) return;
        Bitmap source = read("boxi_idle");
        float scale = Math.min(Math.max(1f, getWidth() - 16f) / source.getWidth(),
                Math.max(1f, getHeight() - 16f) / (source.getHeight() * visibleFraction));
        int w = Math.max(1, Math.round(source.getWidth() * scale));
        int h = Math.max(1, Math.round(source.getHeight() * scale));
        idle = Bitmap.createScaledBitmap(source, w, h, true);
        hello = Bitmap.createScaledBitmap(read("boxi_hello"), w, h, true);
        Paint blur = new Paint();
        blur.setMaskFilter(new BlurMaskFilter(GLOW, BlurMaskFilter.Blur.NORMAL));
        helloGlow = hello.extractAlpha(blur, glowOffset);
        float left = (getWidth() - w) / 2f;
        float top = getHeight() - 8f - visibleFraction * h;
        rect.set(left, top, left + w, top + h);
    }

    @Override
    protected void onDraw(Canvas c) {
        super.onDraw(c);
        if (idle == null) return;
        if (blend > 0f) {
            glow.setAlpha((int) (blend * 180f));
            c.drawBitmap(helloGlow, rect.left + glowOffset[0], rect.top + glowOffset[1], glow);
        }
        pose(c, idle, (int) ((1f - blend) * 255f));
        pose(c, hello, (int) (blend * 255f));
    }

    /** La parte baja queda fija; la de arriba se estira apenas para simular la respiración. */
    private void pose(Canvas c, Bitmap image, int alpha) {
        if (alpha <= 0) return;
        paint.setAlpha(alpha);
        if (phase == 0f) {
            c.drawBitmap(image, rect.left, rect.top, paint);
            return;
        }
        float cut = rect.top + rect.height() * 0.4f;
        c.save();
        c.clipRect(rect.left, cut, rect.right, rect.bottom);
        c.drawBitmap(image, rect.left, rect.top, paint);
        c.restore();
        c.save();
        c.clipRect(rect.left, rect.top - 2f, rect.right, cut);
        c.scale(1f, (float) (1 - Math.cos(phase * Math.PI * 2)) * 0.5f * 0.004f + 1f, rect.centerX(), cut);
        c.drawBitmap(image, rect.left, rect.top, paint);
        c.restore();
    }
}
