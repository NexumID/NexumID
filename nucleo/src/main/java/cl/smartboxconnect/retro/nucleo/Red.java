package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.net.*;
import java.security.*;
import java.util.*;

/** Descargas seguras: solo HTTPS y servidores conocidos, con reanudación y verificación SHA-256. */
public final class Red {
    public interface Avance { /** total es 0 si no se conoce. Devuelve false para cancelar. */ boolean paso(long hechos, long total); }
    private static final Set<String> SERVIDORES = new HashSet<>(Arrays.asList("raw.githubusercontent.com", "github.com",
            "objects.githubusercontent.com", "release-assets.githubusercontent.com", "thumbnails.libretro.com"));
    /** Solo para pruebas. */
    static String servidorDePrueba;

    static boolean permitido(String url) {
        try {
            URI u = URI.create(url);
            if (servidorDePrueba != null && url.startsWith(servidorDePrueba)) return true;
            return "https".equals(u.getScheme()) && u.getUserInfo() == null && (u.getPort() == -1 || u.getPort() == 443)
                    && u.getHost() != null && SERVIDORES.contains(u.getHost().toLowerCase(Locale.ROOT));
        } catch (IllegalArgumentException e) { return false; }
    }
    private static HttpURLConnection abrir(String url, long desde) throws IOException {
        for (int salto = 0; salto < 6; salto++) {
            if (!permitido(url)) throw new IOException("Enlace no permitido");
            HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
            c.setInstanceFollowRedirects(false); c.setConnectTimeout(12000); c.setReadTimeout(20000);
            c.setRequestProperty("User-Agent", "SmartBoxRetro/4"); c.setRequestProperty("Accept-Encoding", "identity");
            if (desde > 0) c.setRequestProperty("Range", "bytes=" + desde + "-");
            int r = c.getResponseCode();
            if (r == 301 || r == 302 || r == 303 || r == 307 || r == 308) {
                String l = c.getHeaderField("Location"); c.disconnect();
                if (l == null) throw new IOException("Redirección sin destino");
                url = URI.create(url).resolve(l).toString(); continue;
            }
            return c;
        }
        throw new IOException("Demasiadas redirecciones");
    }
    public static byte[] bytes(String url, int maximo) throws IOException {
        HttpURLConnection c = abrir(url, 0);
        try {
            if (c.getResponseCode() == 404) throw new FileNotFoundException("No existe en GitHub");
            if (c.getResponseCode() != 200) throw new IOException("El servidor respondió " + c.getResponseCode());
            try (InputStream in = c.getInputStream()) { return leer(in, maximo); }
        } finally { c.disconnect(); }
    }
    static byte[] leer(InputStream in, int maximo) throws IOException {
        ByteArrayOutputStream o = new ByteArrayOutputStream(); byte[] b = new byte[16384];
        for (int n; (n = in.read(b)) > 0; ) { if (o.size() + n > maximo) throw new IOException("Archivo demasiado grande"); o.write(b, 0, n); }
        return o.toByteArray();
    }
    /** Descarga a destino. Si se corta, el .parcial queda y la próxima vez continúa. */
    public static void archivo(String url, File destino, long bytes, String sha256, Avance av) throws IOException {
        File parcial = new File(destino.getPath() + ".parcial"); long hechos = parcial.length();
        if (bytes > 0 && hechos > bytes) { parcial.delete(); hechos = 0; }
        if (!(bytes > 0 && hechos == bytes)) {
            HttpURLConnection c = abrir(url, hechos);
            try {
                int r = c.getResponseCode();
                if (r == 416) { parcial.delete(); throw new IOException("Descarga reiniciada, intenta otra vez"); }
                if (r == 200) hechos = 0; else if (r != 206) throw new IOException(r == 404 ? "El juego ya no está en GitHub" : "El servidor respondió " + r);
                String cl = c.getHeaderField("Content-Length"); long resto = cl == null ? 0 : Long.parseLong(cl); long total = bytes > 0 ? bytes : resto > 0 ? hechos + resto : 0;
                if (total > 0 && destino.getParentFile().getUsableSpace() < total - hechos + (8 << 20)) throw new IOException("No hay espacio suficiente");
                try (InputStream in = c.getInputStream(); OutputStream o = new FileOutputStream(parcial, hechos > 0)) {
                    byte[] b = new byte[65536];
                    for (int n; (n = in.read(b)) > 0; ) {
                        o.write(b, 0, n); hechos += n;
                        if (av != null && !av.paso(hechos, total)) throw new InterruptedIOException("Descarga cancelada");
                    }
                }
                if (total > 0 && hechos != total) throw new IOException("Descarga incompleta, intenta otra vez");
            } finally { c.disconnect(); }
        }
        if (!sha256.isEmpty() && !sha256.equalsIgnoreCase(sha256(parcial))) { parcial.delete(); throw new IOException("El archivo llegó dañado, intenta otra vez"); }
        reemplazar(parcial, destino);
    }
    static void reemplazar(File de, File a) throws IOException {
        if (!de.renameTo(a)) { a.delete(); if (!de.renameTo(a)) throw new IOException("No se pudo guardar el archivo"); }
    }
    public static String sha256(File f) throws IOException {
        try (InputStream in = new FileInputStream(f)) {
            MessageDigest d = MessageDigest.getInstance("SHA-256"); byte[] b = new byte[65536];
            for (int n; (n = in.read(b)) > 0; ) d.update(b, 0, n);
            StringBuilder s = new StringBuilder(); for (byte x : d.digest()) s.append(String.format("%02x", x & 255)); return s.toString();
        } catch (NoSuchAlgorithmException e) { throw new IOException(e); }
    }
}
