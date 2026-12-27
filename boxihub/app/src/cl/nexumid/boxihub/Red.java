package cl.nexumid.boxihub;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

final class Red {
    static final class Respuesta {
        int estado; byte[] cuerpo; String tipo, vence;
        String texto() { try { return new String(cuerpo, "UTF-8"); } catch (Exception e) { return ""; } }
    }

    static HttpURLConnection abrir(String metodo, String url, String autoriza, int espera) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(8000);
        c.setReadTimeout(espera);
        c.setInstanceFollowRedirects(false); // una redirección no se lleva la sesión a otro sitio
        c.setRequestMethod(metodo);
        c.setRequestProperty("Accept", "application/json");
        c.setRequestProperty("User-Agent", "BoxiHub");
        if (autoriza != null && !autoriza.isEmpty()) c.setRequestProperty("Authorization", autoriza);
        return c;
    }

    static void escribir(HttpURLConnection c, String json) throws IOException {
        if (json == null || json.isEmpty()) return;
        byte[] b = json.getBytes("UTF-8");
        c.setDoOutput(true);
        c.setRequestProperty("Content-Type", "application/json");
        c.setFixedLengthStreamingMode(b.length);
        try (OutputStream o = c.getOutputStream()) { o.write(b); }
    }

    static Respuesta pedir(String metodo, String url, String autoriza, String json, int espera) throws IOException {
        HttpURLConnection c = abrir(metodo, url, autoriza, espera);
        try {
            escribir(c, json);
            return leer(c, 8 << 20);
        } finally { c.disconnect(); }
    }

    static Respuesta leer(HttpURLConnection c, int max) throws IOException {
        Respuesta r = new Respuesta();
        r.estado = c.getResponseCode();
        r.tipo = c.getContentType();
        r.vence = c.getHeaderField("github-authentication-token-expiration"); // solo la manda GitHub
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        InputStream i = r.estado >= 400 ? c.getErrorStream() : c.getInputStream();
        if (i != null) try (InputStream x = i) {
            byte[] b = new byte[16384];
            int n;
            while ((n = x.read(b)) > 0) { o.write(b, 0, n); if (o.size() > max) throw new IOException("Respuesta demasiado grande"); }
        }
        r.cuerpo = o.toByteArray();
        return r;
    }
}
