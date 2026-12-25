package com.smartboxconnect.launcher;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * Actualiza el propio launcher, sin pasar por la tienda. Android siempre le pide confirmar al cliente,
 * y solo acepta la instalación si viene firmada con la misma llave de Smart Box Connect.
 */
final class Updater {
    static final String ACTION = "com.smartboxconnect.launcher.INSTALACION";
    private static final long MAX = 60L * 1024 * 1024;

    interface Progress {
        void at(int percent);
    }

    private Updater() {
    }

    /** Desde Android 8 cada app necesita permiso para instalar. */
    static boolean allowed(Context c) {
        return Build.VERSION.SDK_INT < 26 || c.getPackageManager().canRequestPackageInstalls();
    }

    static Intent permission(Context c) {
        return new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + c.getPackageName()));
    }

    /** Baja y revisa la versión nueva. Fuera del hilo principal. */
    @SuppressWarnings("deprecation")
    static File download(Context c, Progress progress) throws IOException {
        String url = News.updateUrl(c);
        if (url == null) throw new IOException("Sin dirección");
        File file = new File(c.getCacheDir(), "launcher-nuevo.apk");
        file.delete();
        if (c.getCacheDir().getUsableSpace() < 60L * 1024 * 1024) throw new IOException("Falta espacio");
        News.download(c, url, file, MAX, News.APK, progress);
        PackageInfo info = c.getPackageManager().getPackageArchiveInfo(file.getPath(), 0);
        if (info == null || !c.getPackageName().equals(info.packageName) || info.versionCode <= BuildConfig.VERSION_CODE) {
            file.delete();
            throw new IOException("No es una versión nueva del launcher");
        }
        return file;
    }

    /** Se la entrega a Android, que muestra su propia confirmación. */
    static void install(Context c, File file) throws IOException {
        PackageInstaller installer = c.getPackageManager().getPackageInstaller();
        for (PackageInstaller.SessionInfo old : installer.getMySessions()) {
            try {
                installer.abandonSession(old.getSessionId());
            } catch (SecurityException ignored) {
                // Ya se cerró sola
            }
        }
        PackageInstaller.SessionParams params =
                new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        params.setAppPackageName(c.getPackageName());
        params.setSize(file.length());
        int id = installer.createSession(params);
        try (PackageInstaller.Session session = installer.openSession(id)) {
            try (InputStream in = new FileInputStream(file);
                 OutputStream out = session.openWrite("launcher", 0, file.length())) {
                byte[] buffer = new byte[65536];
                int n;
                while ((n = in.read(buffer)) > 0) out.write(buffer, 0, n);
                session.fsync(out);
            }
            Intent result = new Intent(ACTION).setPackage(c.getPackageName());
            int flags = PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 31 ? PendingIntent.FLAG_MUTABLE : 0);
            session.commit(PendingIntent.getBroadcast(c, id, result, flags).getIntentSender());
        } finally {
            file.delete();
        }
    }
}
