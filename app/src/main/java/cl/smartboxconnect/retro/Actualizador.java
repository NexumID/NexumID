package cl.smartboxconnect.retro;

import android.app.PendingIntent;
import android.content.*;
import android.content.pm.*;
import android.os.Build;
import android.widget.Toast;
import cl.smartboxconnect.retro.nucleo.*;
import java.io.*;

/** Instala la versión nueva encima de la actual. Android comprueba que la firma sea la misma. */
public final class Actualizador extends BroadcastReceiver {
    static final String AVISO = "https://raw.githubusercontent.com/NexumID/NexumID/smart-box-retro-4/publicado/actualizacion.json";
    @SuppressWarnings("deprecation") static long instalada(Context c) { try { PackageInfo p = c.getPackageManager().getPackageInfo(c.getPackageName(), 0); return Build.VERSION.SDK_INT >= 28 ? p.getLongVersionCode() : p.versionCode; } catch (PackageManager.NameNotFoundException e) { return 0; } }

    /** Se llama fuera del hilo principal, con la APK ya descargada y verificada por SHA-256. */
    @SuppressWarnings("deprecation") static void instalar(Context c, File apk, Actualizacion a) throws IOException {
        PackageInfo p = c.getPackageManager().getPackageArchiveInfo(apk.getPath(), 0);
        if (p == null || !c.getPackageName().equals(p.packageName) || p.versionCode != a.codigo) throw new IOException("La actualización descargada no corresponde");
        PackageInstaller pi = c.getPackageManager().getPackageInstaller(); PackageInstaller.SessionParams s = new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL); s.setAppPackageName(c.getPackageName()); s.setSize(apk.length());
        if (Build.VERSION.SDK_INT >= 31) s.setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED);
        int id = pi.createSession(s); PackageInstaller.Session x = pi.openSession(id); boolean ok = false;
        try {
            try (InputStream i = new FileInputStream(apk); OutputStream o = x.openWrite("retro", 0, apk.length())) { byte[] b = new byte[65536]; for (int n; (n = i.read(b)) > 0; ) o.write(b, 0, n); x.fsync(o); }
            int f = PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 31 ? PendingIntent.FLAG_MUTABLE : 0);
            x.commit(PendingIntent.getBroadcast(c, id, new Intent(c, Actualizador.class), f).getIntentSender()); ok = true;
        } finally { if (!ok) x.abandon(); x.close(); }
    }
    @SuppressWarnings("deprecation") @Override public void onReceive(Context c, Intent i) {
        int e = i.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
        if (e == PackageInstaller.STATUS_PENDING_USER_ACTION) { Intent k = i.getParcelableExtra(Intent.EXTRA_INTENT); if (k != null) try { c.startActivity(k.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); } catch (ActivityNotFoundException x) { Toast.makeText(c, "Este equipo no permite instalar actualizaciones", Toast.LENGTH_LONG).show(); } return; }
        if (e == PackageInstaller.STATUS_SUCCESS || e == PackageInstaller.STATUS_FAILURE_ABORTED) return;
        Toast.makeText(c, e == PackageInstaller.STATUS_FAILURE_STORAGE ? "No hay espacio para actualizar" : e == PackageInstaller.STATUS_FAILURE_CONFLICT ? "La versión instalada tiene otra firma: desinstálala una vez" : "No se pudo instalar la actualización", Toast.LENGTH_LONG).show();
    }
}
