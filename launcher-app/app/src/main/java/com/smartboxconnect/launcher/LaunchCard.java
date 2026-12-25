package com.smartboxconnect.launcher;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/** Fondo de las tarjetas de aplicaciones, con resplandor al tener el foco. */
public final class LaunchCard extends Drawable {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float density;
    private final boolean focused;
    private final RectF r = new RectF();
    private Shader fill;

    public LaunchCard(int accent, float density, boolean focused) {
        this.density = density;
        this.focused = focused;
    }

    /** El degradado se crea una vez por tamaño, no en cada cuadro. */
    @Override
    protected void onBoundsChange(Rect b) {
        float inset = focused ? density * 4f : 2f * density;
        r.set(b.left + inset, b.top + inset, b.right - inset, b.bottom - inset);
        fill = new LinearGradient(r.left, r.top, r.right, r.bottom,
                new int[]{focused ? Color.argb(245, 11, 53, 78) : Color.argb(242, 33, 41, 55),
                        Color.argb(247, 9, 17, 28)},
                null, Shader.TileMode.CLAMP);
    }

    @Override
    public void draw(Canvas c) {
        p.setColor(Color.WHITE);
        p.setStyle(Paint.Style.FILL);
        p.setShader(fill);
        c.drawRoundRect(r, density * 12f, density * 12f, p);
        p.setShader(null);
        p.setStyle(Paint.Style.STROKE);
        if (focused) {
            p.setStrokeWidth(density * 7f);
            p.setColor(Color.argb(40, 26, 189, 255));
            c.drawRoundRect(r, density * 12f, density * 12f, p);
            p.setStrokeWidth(density * 4f);
            p.setColor(Color.argb(65, 26, 189, 255));
            c.drawRoundRect(r, density * 12f, density * 12f, p);
        }
        p.setStrokeWidth((focused ? 2 : 1) * density);
        p.setColor(focused ? Color.rgb(73, 220, 255) : Color.rgb(87, 97, 107));
        c.drawRoundRect(r, density * 12f, density * 12f, p);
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
