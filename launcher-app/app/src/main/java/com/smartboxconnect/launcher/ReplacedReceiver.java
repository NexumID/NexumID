package com.smartboxconnect.launcher;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;

/** Al terminar de actualizarse vuelve a la pantalla, si es la de inicio: si no, quedaría a la vista la de fábrica. */
public final class ReplacedReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (!Intent.ACTION_MY_PACKAGE_REPLACED.equals(intent.getAction())) return;
        Intent home = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME);
        ResolveInfo current = context.getPackageManager().resolveActivity(home, PackageManager.MATCH_DEFAULT_ONLY);
        if (current == null || current.activityInfo == null
                || !context.getPackageName().equals(current.activityInfo.packageName)) return;
        try {
            context.startActivity(home.setClass(context, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (RuntimeException ignored) {
            // Este Android no lo permite: vuelve con el botón Inicio
        }
    }
}
