package cl.nexumid.boxihub;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;

/** Baja un APK de la tienda: retoma si se corta y solo lo acepta si es idéntico al publicado. */
final class Bajada {
    static boolean permitida(String url) {
        return url.matches("(?i)https://(raw\\.githubusercontent\\.com/NexumID/|github\\.com/NexumID/[^/]+/releases/download/).+");
    }

    static File bajar(String url, String sha, File destino, Adb.Avance v) throws Exception {
        if (!permitida(url)) throw new Exception("Su enlace no es de tu tienda");
        if (destino.exists() && sha.equalsIgnoreCase(sha256(destino))) return destino;
        destino.delete();
        File parte = new File(destino.getPath() + "." + sha.substring(0, 12));
        for (int intento = 1; ; intento++) try {
            traer(url, parte, v);
            break;
        } catch (IOException e) {
            if (intento == 4) throw e;
            Thread.sleep(2000L * intento);
        }
        if (!sha.equalsIgnoreCase(sha256(parte))) { parte.delete(); throw new Exception("La descarga llegó dañada"); }
        if (!parte.renameTo(destino)) throw new Exception("El teléfono no pudo guardarla");
        return destino;
    }

    private static void traer(String url, File parte, Adb.Avance v) throws Exception {
        long hay = parte.length();
        HttpURLConnection h = abrir(url, hay);
        // Los archivos de Releases viven en otro servidor de GitHub
        if (h.getResponseCode() / 100 == 3) {
            String u = h.getHeaderField("Location");
            h.disconnect();
            if (u == null || !u.startsWith("https://") || !new URL(u).getHost().endsWith(".githubusercontent.com")) throw new Exception("GitHub mandó a un sitio desconocido");
            h = abrir(u, hay);
        }
        try {
            int e = h.getResponseCode();
            if (e == 416) { if (hay > 0) return; throw new IOException("416"); } // ya estaba entera: lo decide la huella
            if (e >= 500) throw new IOException("error " + e);
            if (e != 200 && e != 206) throw new Exception("No se pudo bajar (error " + e + ")");
            if (e == 200) hay = 0;
            long total = hay + h.getContentLengthLong(), va = hay;
            File carpeta = parte.getAbsoluteFile().getParentFile();
            if (total - hay > carpeta.getUsableSpace() - (50 << 20)) throw new Exception("Falta espacio en este teléfono");
            int ultimo = -1;
            try (InputStream i = h.getInputStream(); OutputStream s = new FileOutputStream(parte, hay > 0)) {
                byte[] b = new byte[1 << 16];
                int n;
                while ((n = i.read(b)) > 0) {
                    s.write(b, 0, n);
                    va += n;
                    int p = total > 0 ? (int) (va * 100 / total) : 0;
                    if (v != null && p != ultimo) v.va(ultimo = p);
                }
            }
            if (total > 0 && va < total) throw new IOException("Se cortó la descarga");
        } finally { h.disconnect(); }
    }

    private static HttpURLConnection abrir(String url, long desde) throws IOException {
        HttpURLConnection h = Red.abrir("GET", url, null, 60000);
        h.setRequestProperty("Accept", "*/*");
        h.setRequestProperty("Accept-Encoding", "identity");
        if (desde > 0) h.setRequestProperty("Range", "bytes=" + desde + "-");
        return h;
    }

    static String sha256(File f) throws Exception {
        MessageDigest m = MessageDigest.getInstance("SHA-256");
        try (InputStream i = new FileInputStream(f)) {
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = i.read(b)) > 0) m.update(b, 0, n);
        }
        StringBuilder s = new StringBuilder();
        for (byte x : m.digest()) s.append(String.format("%02x", x));
        return s.toString();
    }
}
