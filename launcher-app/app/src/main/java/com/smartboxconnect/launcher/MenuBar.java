package com.smartboxconnect.launcher;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.View;
import android.widget.LinearLayout;

/** Menú de arriba: una sección encendida a la vez y una línea fina entre las demás. */
final class MenuBar extends LinearLayout {
    private final Paint line = new Paint();
    private final float density;

    MenuBar(Context context) {
        super(context);
        density = getResources().getDisplayMetrics().density;
        setBackground(MenuPill.bar(density));
        setWillNotDraw(false);
        line.setColor(Color.argb(130, 150, 176, 196));
        line.setStrokeWidth(Math.max(1f, density));
    }

    /** Inicio queda encendida mientras el selector no esté en otra sección. */
    void refresh() {
        int on = 0;
        for (int i = 0; i < getChildCount(); i++) {
            if (getChildAt(i).isFocused()) on = i;
        }
        for (int i = 0; i < getChildCount(); i++) {
            View tab = getChildAt(i);
            tab.setBackground(i != on ? null : tab.isFocused() ? MenuPill.focused(density) : MenuPill.current(density));
        }
        setTag(on);
        invalidate();
    }

    @Override
    protected void onDraw(Canvas c) {
        super.onDraw(c);
        int on = getTag() instanceof Integer ? (Integer) getTag() : 0;
        for (int i = 1; i < getChildCount(); i++) {
            if (i == on || i - 1 == on) continue;
            float x = getChildAt(i).getLeft();
            c.drawLine(x, getHeight() * 0.26f, x, getHeight() * 0.74f, line);
        }
    }
}
