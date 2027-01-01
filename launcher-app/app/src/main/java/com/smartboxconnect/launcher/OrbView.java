package com.smartboxconnect.launcher;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.provider.Settings;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;

/** Círculo de una app. Al llegar el selector lo cruza un reflejo de espejo, una sola vez, y queda encendido. */
final class OrbView extends View {
    /** Espacio alrededor del círculo para el resplandor, como parte del diámetro. */
    static final float MARGIN = 0.07f;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final Paint mirrorPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint litPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Matrix matrix = new Matrix();
    private final ValueAnimator sweep = ValueAnimator.ofFloat(0f, 1f);
    private final Bitmap ball;
    private final boolean plus;
    private LinearGradient mirror;
    private float progress = 1f;
    private boolean lit;

    OrbView(Context context, Bitmap ball, boolean plus) {
        super(context);
        this.ball = ball;
        this.plus = plus;
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        sweep.setDuration(720);
        sweep.setInterpolator(new AccelerateDecelerateInterpolator());
        sweep.addUpdateListener(a -> {
            progress = (Float) a.getAnimatedValue();
            invalidate();
        });
    }

    void setLit(boolean value) {
        if (lit == value) return;
        lit = value;
        sweep.cancel();
        progress = 1f;
        if (value && Settings.Global.getFloat(getContext().getContentResolver(),
                Settings.Global.ANIMATOR_DURATION_SCALE, 1f) > 0f) {
            sweep.start();
        }
        invalidate();
    }

    @Override
    protected void onDetachedFromWindow() {
        sweep.cancel();
        progress = 1f;
        super.onDetachedFromWindow();
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        float size = ball.getWidth();
        mirror = Orb.mirror(size);
        mirrorPaint.setShader(mirror);
        litPaint.setShader(new RadialGradient(size / 2, size * 0.10f, size * 0.55f,
                Color.argb(92, 255, 255, 255), Color.argb(0, 255, 255, 255), Shader.TileMode.CLAMP));
    }

    @Override
    protected void onDraw(Canvas c) {
        float size = ball.getWidth();
        float radius = size / 2f;
        c.translate((getWidth() - size) / 2f, (getHeight() - size) / 2f);
        if (lit) {
            paint.setStyle(Paint.Style.STROKE);
            float unit = size * 0.02f;
            paint.setColor(Color.argb(38, 26, 200, 255));
            paint.setStrokeWidth(unit * 6.4f);
            c.drawCircle(radius, radius, radius, paint);
            paint.setColor(Color.argb(80, 26, 200, 255));
            paint.setStrokeWidth(unit * 3.6f);
            c.drawCircle(radius, radius, radius, paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(Color.WHITE);
        }
        c.drawBitmap(ball, 0, 0, paint);
        if (plus) {
            paint.setColor(Color.WHITE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeWidth(size * 0.035f);
            c.drawLine(radius - size * 0.14f, radius, radius + size * 0.14f, radius, paint);
            c.drawLine(radius, radius - size * 0.14f, radius, radius + size * 0.14f, paint);
        }
        if (!lit) return;
        c.drawCircle(radius, radius, radius - 1, litPaint);
        if (progress > 0f && progress < 1f) {
            Orb.move(matrix, mirror, size, progress);
            // Volver a poner el degradado hace que Android note el cambio de posición
            mirrorPaint.setShader(mirror);
            c.drawCircle(radius, radius, radius - 1, mirrorPaint);
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setColor(Color.rgb(64, 228, 255));
        paint.setStrokeWidth(size * 0.024f);
        c.drawCircle(radius, radius, radius, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.WHITE);
    }
}
