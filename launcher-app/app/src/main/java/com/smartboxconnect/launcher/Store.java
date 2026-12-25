package com.smartboxconnect.launcher;

import android.content.Context;
import android.content.Intent;

/** Conexión con la Tienda SBC, que es la que trae el soporte remoto. */
final class Store {
    static final String PACKAGE = "cl.smartboxconnect.tienda";
    /** Abre directo la pantalla "Soporte remoto" (tiendas que ya traen esta entrada). */
    private static final String ACTION_SUPPORT = "cl.smartboxconnect.tienda.SOPORTE";

    private Store() {
    }

    /** Devuelve null si la tienda instalada todavía no permite entrar directo al soporte. */
    static Intent support(Context c) {
        Intent intent = new Intent(ACTION_SUPPORT).setPackage(PACKAGE).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        return c.getPackageManager().resolveActivity(intent, 0) != null ? intent : null;
    }
}
