package com.smartboxconnect.launcher;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;

/** Conexión con la Tienda SBC, que es la que trae el soporte remoto. */
final class Store {
    static final String PACKAGE = "cl.smartboxconnect.tienda";
    /** Abre directo la pantalla "Soporte remoto" (tiendas que ya traen esta entrada). */
    private static final String ACTION_SUPPORT = "cl.smartboxconnect.tienda.SOPORTE";

    private Store() {
    }

    /** El soporte remoto llegó en la versión 19 (1.0.19). */
    @SuppressWarnings("deprecation")
    static int version(Context c) {
        try {
            return c.getPackageManager().getPackageInfo(PACKAGE, 0).versionCode;
        } catch (PackageManager.NameNotFoundException e) {
            return 0;
        }
    }

    /** Devuelve null si la tienda instalada todavía no permite entrar directo al soporte. */
    static Intent support(Context c) {
        Intent intent = new Intent(ACTION_SUPPORT).setPackage(PACKAGE).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        return c.getPackageManager().resolveActivity(intent, 0) != null ? intent : null;
    }
}
