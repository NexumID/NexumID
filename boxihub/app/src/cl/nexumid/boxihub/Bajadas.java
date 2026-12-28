package cl.nexumid.boxihub;

import android.Manifest;
import android.app.Activity;
import android.app.DownloadManager;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/** Baja archivos de la nube a Descargas: con el descargador de Android, o por la red integrada si hace falta. */
final class Bajadas {
    interface Aviso { void decir(String t); }
    static volatile boolean ocupado;

    static void bajar(Activity a, String url, String pedido, String tipo, String cabecera, String valor, Aviso v) {
        // Sin símbolos que Android no acepta en un nombre
        String n = pedido.replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "-"), mime = tipo == null || tipo.isEmpty() ? "application/octet-stream" : tipo;
        new Thread(() -> {
            try {
                // El descargador de Android es otra app y no pasa por la red integrada
                if (Conexion.yo.camino(url) != null) { aqui(a, url, n, mime, cabecera, valor); v.decir(n + " quedó en Descargas."); return; }
                DownloadManager.Request q = new DownloadManager.Request(Uri.parse(url)).setTitle(n).setMimeType(mime)
                    .setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED)
                    .setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, n);
                if (valor != null) q.addRequestHeader(cabecera, valor);
                ((DownloadManager) a.getSystemService(Context.DOWNLOAD_SERVICE)).enqueue(q);
            } catch (Exception e) {
                android.util.Log.w("BoxiHub", "Descarga", e);
                v.decir(e instanceof IOException && !(e instanceof Conexion.SinRed) ? "Se cortó la descarga." : e.getMessage() == null ? "No se pudo descargar." : e.getMessage());
            }
        }, "bajada").start();
    }

    private static HttpURLConnection abrir(String url, String cabecera, String valor) throws Exception {
        String equipo = new URL(url).getHost();
        for (int salto = 0; salto < 5; salto++) {
            HttpURLConnection c = Red.abrir("GET", url, null, 60000);
            c.setRequestProperty("Accept", "*/*");
            c.setRequestProperty("Accept-Encoding", "identity");
            if (valor != null) c.setRequestProperty(cabecera, valor);
            int e = Red.codigo(c);
            if (e == 200) return c;
            String otro = c.getHeaderField("Location");
            c.disconnect();
            if (e / 100 != 3 || otro == null) throw new Exception("Tu nube respondió con error " + e + ".");
            url = new URL(new URL(url), otro).toString();
            // La sesión no se manda a otro equipo
            if (!equipo.equals(new URL(url).getHost())) break;
        }
        throw new Exception("Tu nube mandó la descarga a otro sitio.");
    }

    private static void aqui(Activity a, String url, String nombre, String mime, String cabecera, String valor) throws Exception {
        if (Build.VERSION.SDK_INT < 29) throw new Exception("En este Android solo puedes bajarlo con el Wi-Fi de tu casa.");
        Principal p = CajaService.pantalla;
        synchronized (Bajadas.class) {
            if (ocupado || p != null && p.subiendo) throw new Exception("Espera a que termine lo que está en curso.");
            ocupado = true;
        }
        a.runOnUiThread(() -> {
            if (Build.VERSION.SDK_INT >= 33 && a.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED)
                a.requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 8);
            try { SubidaService.inicio(a.getApplicationContext(), "Bajando " + nombre); } catch (Exception e) { }
        });
        ContentResolver r = a.getApplicationContext().getContentResolver();
        Uri destino = null;
        HttpURLConnection c = null;
        boolean bien = false;
        try {
            c = abrir(url, cabecera, valor);
            ContentValues v = new ContentValues();
            v.put(MediaStore.MediaColumns.DISPLAY_NAME, nombre);
            v.put(MediaStore.MediaColumns.MIME_TYPE, mime);
            v.put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
            v.put(MediaStore.MediaColumns.IS_PENDING, 1);
            destino = r.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, v);
            if (destino == null) throw new Exception("El teléfono no pudo guardarlo.");
            long total = c.getContentLengthLong(), va = 0;
            int ultimo = -1;
            try (InputStream i = c.getInputStream(); OutputStream o = r.openOutputStream(destino)) {
                byte[] b = new byte[1 << 16];
                int n;
                while ((n = i.read(b)) > 0) {
                    o.write(b, 0, n);
                    va += n;
                    final int pct = total > 0 ? (int) (va * 20 / total) * 5 : 0; // de a 5: Android frena los avisos muy seguidos
                    if (pct != ultimo) { ultimo = pct; a.runOnUiThread(() -> SubidaService.progreso(pct)); }
                }
            }
            if (total > 0 && va < total) throw new IOException("cortada");
            v.clear();
            v.put(MediaStore.MediaColumns.IS_PENDING, 0);
            r.update(destino, v, null, null);
            bien = true;
        } finally {
            if (c != null) c.disconnect();
            if (!bien && destino != null) r.delete(destino, null, null);
            ocupado = false;
            final boolean ok = bien;
            a.runOnUiThread(() -> SubidaService.fin(a.getApplicationContext(), ok, ok ? nombre + " quedó en Descargas" : "No se pudo bajar " + nombre));
        }
    }
}
