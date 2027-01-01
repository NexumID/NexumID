package com.smartboxconnect.launcher;

import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;

/** Fondos del menú de arriba y de los botones redondeados. */
final class MenuPill {
    private MenuPill() {
    }

    private static GradientDrawable shape(int from, int to, int line, int lineWidth) {
        GradientDrawable d = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{from, to});
        d.setCornerRadius(2000f);
        if (lineWidth > 0) d.setStroke(lineWidth, line);
        return d;
    }

    /** La barra completa. */
    static GradientDrawable bar(float density) {
        return shape(Color.argb(205, 30, 41, 57), Color.argb(225, 12, 19, 31), Color.argb(150, 120, 146, 168), Math.max(1, Math.round(density)));
    }

    /** Donde está el selector. */
    static GradientDrawable focused(float density) {
        return shape(Color.rgb(0, 205, 238), Color.rgb(0, 104, 140), Color.rgb(150, 244, 255), Math.max(1, Math.round(density * 1.5f)));
    }

    /** La sección en la que uno está, con el selector en otra parte. */
    static GradientDrawable current() {
        return shape(Color.argb(150, 0, 146, 178), Color.argb(130, 0, 78, 108), 0, 0);
    }
}
