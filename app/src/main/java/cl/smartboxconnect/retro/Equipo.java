package cl.smartboxconnect.retro;

import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.os.*;
import android.view.*;

final class Equipo {
    /** TV declarada, sin pantalla táctil o sin batería: muchos TV Box baratos se presentan como celular. */
    static boolean esTv(Context c) {
        UiModeManager u = (UiModeManager) c.getSystemService(Context.UI_MODE_SERVICE); if (u != null && u.getCurrentModeType() == Configuration.UI_MODE_TYPE_TELEVISION) return true;
        PackageManager p = c.getPackageManager(); if (p.hasSystemFeature("android.software.leanback") || !p.hasSystemFeature("android.hardware.touchscreen")) return true;
        Intent b = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED)); return b != null && !b.getBooleanExtra(BatteryManager.EXTRA_PRESENT, true);
    }
    static boolean limitado(Context c) { ActivityManager a = (ActivityManager) c.getSystemService(Context.ACTIVITY_SERVICE); ActivityManager.MemoryInfo m = new ActivityManager.MemoryInfo(); a.getMemoryInfo(m); return a.isLowRamDevice() || m.totalMem < 1300L << 20; }
    @SuppressWarnings("deprecation") static void inmersivo(Window w) {
        w.getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        if (Build.VERSION.SDK_INT >= 28) { WindowManager.LayoutParams p = w.getAttributes(); p.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES; w.setAttributes(p); }
    }
    /** Unidades lógicas: 540 de alto en horizontal, 390 de ancho en vertical. */
    static float escala(int w, int h, float densidad, boolean tv) { if (h > w) return w / 390f; return tv ? h / 540f : Math.max(h / 540f, Math.min(densidad, h / 340f)); }
}
