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
import android.view.animation.LinearInterpolator;

/**
 * Boxi: quieto en reposo (no gasta procesador) y animado solo mientras tiene el foco.
 * Al elegirlo da un saltito y saluda con la cabeza; después sigue moviéndose suave.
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
    /** Malla para inclinar la cabeza sin cortes: el cuerpo y el escritorio quedan fijos. */
    private static final int COLS = 6;
    private static final int ROWS = 20;
    private final float[] mesh = new float[(COLS + 1) * (ROWS + 1) * 2];
    private final ValueAnimator greeting = ValueAnimator.ofFloat(0f, 1f);
    private float greet = 1f;
    private float visibleFraction = 1f;
    private float phase;
    private float blend;
    private boolean active;
    private boolean running;

    public BoxiView(Context context) {
        super(context);
        setFocusable(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        breath.setDuration(3000);
        breath.setInterpolator(new LinearInterpolator());
        breath.setRepeatCount(ValueAnimator.INFINITE);
        breath.addUpdateListener(a -> {
            phase = (Float) a.getAnimatedValue();
            invalidate();
        });
        greeting.setDuration(1300);
        greeting.setInterpolator(new LinearInterpolator());
        greeting.addUpdateListener(a -> {
            greet = (Float) a.getAnimatedValue();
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
            if (!breath.isStarted()) {
                breath.start();
                greeting.start();
            }
        } else {
            breath.cancel();
            greeting.cancel();
            phase = 0f;
            greet = 1f;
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
        scale *= 0.95f; // lugar para el salto y para mover la cabeza
        int w = Math.max(1, Math.round(source.getWidth() * scale));
        int h = Math.max(1, Math.round(source.getHeight() * scale));
        idle = Bitmap.createScaledBitmap(source, w, h, true);
        hello = Bitmap.createScaledBitmap(read("boxi_hello"), w, h, true);
        Paint blur = new Paint();
        blur.setMaskFilter(new BlurMaskFilter(GLOW, BlurMaskFilter.Blur.NORMAL));
        Bitmap halo = hello.extractAlpha(blur, glowOffset);
        helloGlow = Bitmap.createBitmap(halo.getWidth(), halo.getHeight(), Bitmap.Config.ARGB_8888);
        Paint tint = new Paint();
        tint.setColor(Color.rgb(35, 205, 255));
        new Canvas(helloGlow).drawBitmap(halo, 0, 0, tint);
        halo.recycle();
        float left = (getWidth() - w) / 2f;
        float top = getHeight() - 8f - visibleFraction * h;
        rect.set(left, top, left + w, top + h);
    }

    @Override
    protected void onDraw(Canvas c) {
        super.onDraw(c);
        if (idle == null) return;
        float grow = 1f + 0.035f * blend;
        if (greet < 1f) {
            // Saltito al llegar: sube y baja una vez
            float t = Math.min(1f, greet / 0.32f);
            grow += (float) Math.sin(t * Math.PI) * 0.03f;
        }
        c.save();
        c.scale(grow, grow, rect.centerX(), getHeight());
        if (blend > 0f) {
            float pulse = 0.72f + 0.28f * (float) Math.cos(phase * Math.PI * 2);
            glow.setAlpha((int) (blend * 220f * pulse));
            draw(c, helloGlow, rect.left + glowOffset[0], rect.top + glowOffset[1], glow);
        }
        pose(c, idle, (int) ((1f - blend) * 255f));
        pose(c, hello, (int) (blend * 255f));
        c.restore();
    }

    private void pose(Canvas c, Bitmap image, int alpha) {
        if (alpha <= 0) return;
        paint.setAlpha(alpha);
        draw(c, image, rect.left, rect.top, paint);
    }

    /** Inclinación de la cabeza en radianes: saludo fuerte al llegar y vaivén suave después. */
    private float tilt() {
        float soft = (float) Math.sin(phase * Math.PI * 2) * 0.055f;
        if (greet >= 1f) return soft;
        return soft * greet + (float) Math.sin(greet * Math.PI * 4) * 0.13f * (1f - greet);
    }

    private void draw(Canvas c, Bitmap image, float left, float top, Paint p) {
        if (!breath.isStarted()) {
            c.drawBitmap(image, left, top, p);
            return;
        }
        float h = rect.height();
        float pivotX = rect.left + rect.width() * 0.53f;
        float pivotY = rect.top + h * 0.345f;
        float angle = tilt();
        float breathe = (float) (1 - Math.cos(phase * Math.PI * 2)) * 0.5f * h * 0.010f;
        int k = 0;
        for (int row = 0; row <= ROWS; row++) {
            float y = top + image.getHeight() * row / (float) ROWS;
            // 1 en la cabeza, 0 desde el pecho hacia abajo
            float weight = Math.max(0f, Math.min(1f, (rect.top + h * 0.415f - y) / (h * 0.11f)));
            weight = weight * weight * (3 - 2 * weight);
            float cos = (float) Math.cos(angle * weight);
            float sin = (float) Math.sin(angle * weight);
            for (int col = 0; col <= COLS; col++) {
                float dx = left + image.getWidth() * col / (float) COLS - pivotX;
                float dy = y - pivotY;
                mesh[k++] = pivotX + dx * cos - dy * sin;
                mesh[k++] = pivotY + dx * sin + dy * cos - breathe * weight;
            }
        }
        c.drawBitmapMesh(image, COLS, ROWS, mesh, 0, null, 0, p);
    }
}
