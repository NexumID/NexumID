package com.smartboxconnect.launcher;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/** Iconos de línea dibujados por código sobre una grilla de 24 x 24. */
public final class NavIcon extends Drawable {
    public static final int APPS = 0;
    public static final int STAR = 1;
    public static final int SUPPORT = 2;
    public static final int SETTINGS = 3;
    public static final int HOME = 4;
    public static final int WIFI = 5;
    public static final int BLUETOOTH = 6;
    public static final int BOLT = 7;
    public static final int STORE = 8;
    public static final int IMAGE = 9;
    public static final int BACK = 10;

    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int kind;
    private final int color;

    public NavIcon(int kind) {
        this(kind, Color.rgb(183, 193, 207));
    }

    public NavIcon(int kind, int color) {
        this.kind = kind;
        this.color = color;
    }

    @Override
    public void draw(Canvas c) {
        c.save();
        Rect b = getBounds();
        c.translate(b.left, b.top);
        c.scale(b.width() / 24f, b.height() / 24f);
        p.setColor(color);
        p.setStrokeWidth(1.8f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setStyle(Paint.Style.STROKE);
        if (kind == APPS) {
            for (int x = 3; x < 20; x += 11) {
                for (int y = 3; y < 20; y += 11) {
                    c.drawRoundRect(x, y, x + 7, y + 7, 1f, 1f, p);
                }
            }
        } else if (kind == STAR) {
            Path path = new Path();
            for (int i = 0; i < 10; i++) {
                double a = i * Math.PI / 5 - Math.PI / 2;
                float radius = i % 2 == 0 ? 10f : 4.5f;
                float x = (float) Math.cos(a) * radius + 12f;
                float y = (float) Math.sin(a) * radius + 12f;
                if (i == 0) {
                    path.moveTo(x, y);
                } else {
                    path.lineTo(x, y);
                }
            }
            path.close();
            c.drawPath(path, p);
        } else if (kind == SUPPORT) {
            c.drawArc(3f, 3f, 21f, 21f, 180f, 180f, false, p);
            c.drawRoundRect(2f, 11f, 6f, 19f, 1f, 1f, p);
            c.drawRoundRect(18f, 11f, 21f, 19f, 1f, 1f, p);
            c.drawLine(19f, 19f, 15f, 22f, p);
            c.drawLine(15f, 22f, 12f, 22f, p);
        } else if (kind == SETTINGS) {
            // Engranaje: ocho dientes anchos y el hoyo del centro
            Path path = new Path();
            for (int i = 0; i < 8; i++) {
                double a = i * Math.PI / 4;
                for (double[] corner : new double[][]{{-0.27, 7.3}, {-0.17, 10}, {0.17, 10}, {0.27, 7.3}}) {
                    float x = (float) (Math.cos(a + corner[0]) * corner[1]) + 12f;
                    float y = (float) (Math.sin(a + corner[0]) * corner[1]) + 12f;
                    if (i == 0 && corner[0] == -0.27) {
                        path.moveTo(x, y);
                    } else {
                        path.lineTo(x, y);
                    }
                }
            }
            path.close();
            c.drawPath(path, p);
            c.drawCircle(12f, 12f, 3.2f, p);
        } else if (kind == WIFI) {
            c.drawArc(2f, 2f, 22f, 22f, 225f, 90f, false, p);
            c.drawArc(5f, 7f, 19f, 21f, 225f, 90f, false, p);
            c.drawArc(8f, 12f, 16f, 20f, 225f, 90f, false, p);
            p.setStyle(Paint.Style.FILL);
            c.drawCircle(12f, 20f, 1.2f, p);
        } else if (kind == BLUETOOTH) {
            Path path = new Path();
            path.moveTo(12f, 2f);
            path.lineTo(18f, 7f);
            path.lineTo(6f, 17f);
            path.moveTo(6f, 7f);
            path.lineTo(18f, 17f);
            path.lineTo(12f, 22f);
            path.lineTo(12f, 2f);
            c.drawPath(path, p);
        } else if (kind == STORE) {
            Path path = new Path();
            path.moveTo(5f, 8f);
            path.lineTo(19f, 8f);
            path.lineTo(20f, 21f);
            path.lineTo(4f, 21f);
            path.close();
            c.drawPath(path, p);
            c.drawArc(8f, 3f, 16f, 13f, 180f, 180f, false, p);
        } else if (kind == IMAGE) {
            c.drawRoundRect(3f, 4f, 21f, 20f, 2.5f, 2.5f, p);
            c.drawCircle(8.5f, 9f, 1.6f, p);
            Path path = new Path();
            path.moveTo(3.5f, 17f);
            path.lineTo(9f, 13f);
            path.lineTo(12f, 15.5f);
            path.lineTo(16f, 11f);
            path.lineTo(20.5f, 15.5f);
            c.drawPath(path, p);
        } else if (kind == BACK) {
            c.drawArc(4f, 4f, 20f, 20f, 200f, 300f, false, p);
            Path path = new Path();
            path.moveTo(4f, 4f);
            path.lineTo(4f, 9.5f);
            path.lineTo(9.5f, 9.5f);
            c.drawPath(path, p);
        } else if (kind == BOLT) {
            Path path = new Path();
            path.moveTo(13f, 2f);
            path.lineTo(4f, 14f);
            path.lineTo(11f, 14f);
            path.lineTo(10f, 22f);
            path.lineTo(20f, 9f);
            path.lineTo(13f, 9f);
            path.close();
            c.drawPath(path, p);
        } else {
            Path path = new Path();
            path.moveTo(2f, 11f);
            path.lineTo(12f, 3f);
            path.lineTo(22f, 11f);
            path.moveTo(5f, 10f);
            path.lineTo(5f, 21f);
            path.lineTo(10f, 21f);
            path.lineTo(10f, 15f);
            path.lineTo(14f, 15f);
            path.lineTo(14f, 21f);
            path.lineTo(19f, 21f);
            path.lineTo(19f, 10f);
            c.drawPath(path, p);
        }
        c.restore();
    }

    @Override
    public void setAlpha(int alpha) {
        p.setAlpha(alpha);
    }

    @Override
    public void setColorFilter(ColorFilter filter) {
        p.setColorFilter(filter);
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
