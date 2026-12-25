package com.smartboxconnect.launcher;

import android.Manifest;
import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Environment;
import android.os.StatFs;
import android.provider.Settings;

import java.util.Collection;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/**
 * Fluidez del equipo, solo con lo que Android permite sin root.
 *
 * Cierra apps que quedaron en segundo plano. Android nunca cierra por esta vía lo que está en uso
 * (la app en pantalla, música, VPN o soporte con aviso fijo), y tampoco borra datos ni sesiones.
 */
final class Turbo {
    /** Desde Android 14 una app ya no puede cerrar a las demás. */
    static final boolean CAN_FREE = Build.VERSION.SDK_INT < 34;

    private static final long MB = 1024L * 1024L;
    private static final String[] SCALES = {
            Settings.Global.WINDOW_ANIMATION_SCALE,
            Settings.Global.TRANSITION_ANIMATION_SCALE,
            Settings.Global.ANIMATOR_DURATION_SCALE};

    private Turbo() {
    }

    static ActivityManager.MemoryInfo memory(Context c) {
        ActivityManager.MemoryInfo info = new ActivityManager.MemoryInfo();
        ((ActivityManager) c.getSystemService(Context.ACTIVITY_SERVICE)).getMemoryInfo(info);
        return info;
    }

    /** Poca memoria: Android avisa, o queda libre menos de la cuarta parte. */
    static boolean tight(Context c) {
        ActivityManager.MemoryInfo info = memory(c);
        return info.lowMemory || info.availMem < info.totalMem / 4;
    }

    /** Cierra las apps en segundo plano, menos "keep" y las protegidas. Se llama fuera del hilo principal. */
    static void free(Context c, Collection<String> packages, String keep) {
        if (!CAN_FREE) return;
        ActivityManager manager = (ActivityManager) c.getSystemService(Context.ACTIVITY_SERVICE);
        Set<String> safe = protectedPackages(c);
        for (String pkg : packages) {
            if (pkg.equals(keep) || safe.contains(pkg)) continue;
            try {
                manager.killBackgroundProcesses(pkg);
            } catch (RuntimeException ignored) {
                // Algunos equipos protegen apps propias: se sigue con la siguiente
            }
        }
    }

    /** El launcher, la tienda (soporte), el teclado y las apps de accesibilidad. */
    private static Set<String> protectedPackages(Context c) {
        Set<String> safe = new HashSet<>();
        safe.add(c.getPackageName());
        safe.add(Store.PACKAGE);
        addComponents(safe, Settings.Secure.getString(c.getContentResolver(),
                Settings.Secure.DEFAULT_INPUT_METHOD));
        addComponents(safe, Settings.Secure.getString(c.getContentResolver(),
                Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES));
        return safe;
    }

    private static void addComponents(Set<String> out, String list) {
        if (list == null) return;
        for (String item : list.split(":")) {
            ComponentName name = ComponentName.unflattenFromString(item);
            if (name != null) out.add(name.getPackageName());
        }
    }

    // ---------------------------------------------------------------- opciones

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("launcher", Context.MODE_PRIVATE);
    }

    static boolean auto(Context c) {
        return prefs(c).getBoolean("turbo_auto", true);
    }

    static void setAuto(Context c, boolean value) {
        prefs(c).edit().putBoolean("turbo_auto", value).apply();
    }

    /** Este permiso solo se puede dar una vez por ADB. */
    static boolean canSetAnimations(Context c) {
        return c.checkCallingOrSelfPermission(Manifest.permission.WRITE_SECURE_SETTINGS)
                == PackageManager.PERMISSION_GRANTED;
    }

    static boolean fastAnimations(Context c) {
        return Settings.Global.getFloat(c.getContentResolver(), SCALES[0], 1f) < 1f;
    }

    static void setFastAnimations(Context c, boolean fast) {
        for (String key : SCALES) Settings.Global.putFloat(c.getContentResolver(), key, fast ? 0.5f : 1f);
    }

    // ---------------------------------------------------------------- textos

    static StatFs storage() {
        return new StatFs(Environment.getDataDirectory().getPath());
    }

    /** Un almacenamiento casi lleno vuelve lento a todo el equipo. */
    static boolean storageFull() {
        StatFs s = storage();
        return s.getAvailableBytes() < s.getTotalBytes() / 10;
    }

    static String size(long bytes) {
        long mb = bytes / MB;
        if (mb < 1000) return mb + " MB";
        return String.format(new Locale("es", "CL"), "%.1f GB", mb / 1024f);
    }
}
