package cl.smartboxconnect.limpiador;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Build;
import android.provider.Settings;
import android.view.inputmethod.InputMethodInfo;
import android.view.inputmethod.InputMethodManager;
import android.webkit.WebView;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Decide que apps se pueden quitar sin dejar inutilizable el TV Box. */
final class Apps {
    static final class App {
        String paquete, nombre;
        boolean fabrica;
    }

    private static final Set<String> FIJAS = new HashSet<>(Arrays.asList(
            "android", "com.android.vending", "com.google.android.gms",
            "com.google.android.katniss", "com.google.android.tvrecommendations"));
    private static final String[] PARTES = {"packageinstaller", "permissioncontroller", "webview",
            "documentsui", "settings", "setupwizard", "provision", "bluetooth", "systemui",
            "com.google.android.gsf", "com.droidlogic.", "supersu", "superuser", "magisk"};

    static List<App> listar(Context c) {
        PackageManager pm = c.getPackageManager();
        Set<String> inicio = resolver(pm, new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME));
        Set<String> ajustes = resolver(pm, new Intent(Settings.ACTION_SETTINGS));
        List<App> r = new ArrayList<>();
        // Sin launcher o Ajustes detectados no es seguro ofrecer nada.
        if (inicio.isEmpty() || ajustes.isEmpty()) return r;

        Set<String> cuidar = new HashSet<>(FIJAS);
        cuidar.addAll(inicio);
        cuidar.addAll(ajustes);
        cuidar.add(c.getPackageName());
        InputMethodManager imm = (InputMethodManager) c.getSystemService(Context.INPUT_METHOD_SERVICE);
        for (InputMethodInfo i : imm.getInputMethodList()) cuidar.add(i.getPackageName());
        if (Build.VERSION.SDK_INT >= 26 && WebView.getCurrentWebViewPackage() != null) {
            cuidar.add(WebView.getCurrentWebViewPackage().packageName);
        } else if (Build.VERSION.SDK_INT < 26) {
            cuidar.add("com.android.chrome"); // puede ser el WebView en Android 7
        }

        Set<String> conIcono = resolver(pm, new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER));
        conIcono.addAll(resolver(pm, new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LEANBACK_LAUNCHER)));
        for (String p : conIcono) {
            if (cuidar.contains(p) || contieneParte(p)) continue;
            try {
                ApplicationInfo ai = pm.getApplicationInfo(p, 0);
                App a = new App();
                a.paquete = p;
                a.nombre = String.valueOf(pm.getApplicationLabel(ai));
                a.fabrica = (ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0;
                r.add(a);
            } catch (PackageManager.NameNotFoundException e) {
                // se desinstalo mientras tanto
            }
        }
        Collections.sort(r, (x, y) -> x.fabrica != y.fabrica
                ? (x.fabrica ? -1 : 1) : x.nombre.compareToIgnoreCase(y.nombre));
        return r;
    }

    private static boolean contieneParte(String p) {
        for (String s : PARTES) if (p.contains(s)) return true;
        return false;
    }

    private static Set<String> resolver(PackageManager pm, Intent i) {
        Set<String> r = new HashSet<>();
        for (ResolveInfo x : pm.queryIntentActivities(i, 0)) r.add(x.activityInfo.packageName);
        return r;
    }
}
