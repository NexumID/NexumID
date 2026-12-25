package com.smartboxconnect.launcher;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/** Fondo de los botones de la barra lateral. */
public final class RailSurface extends Drawable {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final boolean home;
    private final boolean focused;
    private final float density;
    private Shader fill;

    public RailSurface(boolean home, boolean focused, float density) {
        this.home = home;
        this.focused = focused;
        this.density = density;
    }

    @Override
    protected void onBoundsChange(Rect b) {
        fill = new LinearGradient(b.left, 0, b.right, 0,
                    new int[]{Color.argb(focused ? 160 : 100, 0, 109, 164), Color.argb(0, 0, 30, 60)},
                    null, Shader.TileMode.CLAMP);
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        if (home || focused) {
            p.setColor(Color.WHITE);
            p.setShader(fill);
            c.drawRect(b, p);
            p.setShader(null);
            p.setColor(Color.rgb(20, 213, 255));
            c.drawRoundRect(b.left, b.top, b.left + density * 3f, b.bottom,
                    density * 2f, density * 2f, p);
        }
        if (focused) {
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(density);
            p.setColor(Color.rgb(47, 201, 255));
            c.drawRect(b.left + 1, b.top + 1, b.right - 1, b.bottom - 1, p);
            p.setStyle(Paint.Style.FILL);
        }
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter filter) {
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
