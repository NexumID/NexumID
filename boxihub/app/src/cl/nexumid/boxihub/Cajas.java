package cl.nexumid.boxihub;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.util.Collections;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/** Conexión con las cajas y descargas de la tienda, igual para la pantalla y para el servicio. */
final class Cajas {
    private final Context c;
    private final Datos datos;
    private final Runnable pide;
    private final boolean pruebas;

    Cajas(Context c, Datos datos, Runnable pide) {
        this.c = c; this.datos = datos; this.pide = pide;
        pruebas = (c.getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) != 0;
    }

    static String falla(java.io.IOException e) {
        if (e instanceof java.net.ConnectException || e instanceof java.net.NoRouteToHostException) return "La caja no tiene la depuración por red abierta.";
        if (e instanceof java.net.SocketTimeoutException) return "La caja no contestó. Si apareció el aviso, acéptalo con el control e intenta otra vez.";
        if (e instanceof java.io.EOFException || e instanceof java.net.SocketException) return "Se cortó la conexión con la caja. Puedes repetir: no se pierde nada.";
        return e.getMessage() == null ? "No pude hablar con la caja." : e.getMessage();
    }

    Adb conectar(String ip) throws Exception {
        // 127.0.0.1 sería este mismo teléfono: solo se permite en la versión de pruebas
        if (!ip.matches("(192\\.168|10\\.\\d{1,3}|172\\.(1[6-9]|2\\d|3[01]))(\\.\\d{1,3}){2}") && !(pruebas && ip.equals("127.0.0.1"))) throw new Exception("Escribe la IP de la caja, por ejemplo 192.168.1.50.");
        for (java.net.NetworkInterface i : Collections.list(java.net.NetworkInterface.getNetworkInterfaces()))
            for (java.net.InetAddress d : Collections.list(i.getInetAddresses()))
                if (ip.equals(d.getHostAddress()) && !pruebas) throw new Exception("Esa IP es de este teléfono, no de la caja.");
        return Adb.abrir(ip, 5555, llave(), 5000, pide);
    }

    /** La misma llave siempre, para que cada caja la autorice una sola vez. */
    Adb.Llave llave() throws Exception {
        synchronized (Cajas.class) {
        String s = datos.secreto("adb");
        if (s.isEmpty()) {
            java.security.KeyPairGenerator g = java.security.KeyPairGenerator.getInstance("RSA");
            g.initialize(2048);
            java.security.KeyPair k = g.generateKeyPair();
            java.security.interfaces.RSAPublicKey u = (java.security.interfaces.RSAPublicKey) k.getPublic();
            s = u.getModulus().toString(16) + " " + u.getPublicExponent().toString(16) + " " + ((java.security.interfaces.RSAPrivateKey) k.getPrivate()).getPrivateExponent().toString(16);
            if (!datos.guardarSecreto("adb", s)) throw new Exception("El teléfono no pudo guardar su llave.");
        }
        String[] p = s.split(" ");
        return new Adb.Llave(new java.math.BigInteger(p[0], 16), new java.math.BigInteger(p[1], 16), new java.math.BigInteger(p[2], 16));
        }
    }

    /** Baja el APK publicado en la tienda y comprueba que sea exactamente ese. */
    File bajar(String paquete) throws Exception {
        String nombre = paquete.equals(Preparador.TIENDA) ? "la tienda" : "el launcher";
        try {
            Red.Respuesta r = Red.pedir("GET", "https://raw.githubusercontent.com/NexumID/NexumID/main/tienda/apps.json", null, null, 15000);
            if (r.estado != 200) throw new Exception("No pude leer tu tienda (error " + r.estado + ").");
            JSONArray l = new JSONObject(r.texto()).getJSONArray("apps");
            for (int i = 0; i < l.length(); i++) {
                JSONObject o = l.getJSONObject(i);
                if (!paquete.equals(o.optString("paquete"))) continue;
                String url = o.getString("url"), sha = o.getString("sha256").toLowerCase(Locale.ROOT);
                if (!url.startsWith("https://raw.githubusercontent.com/NexumID/")) throw new Exception("El enlace de " + nombre + " no es de tu tienda.");
                File f = new File(c.getCacheDir(), "prep-" + paquete + ".apk");
                if (f.exists() && sha.equals(sha256(f))) return f;
                HttpURLConnection h = Red.abrir("GET", url, null, 60000);
                try {
                    if (h.getResponseCode() != 200) throw new Exception("No pude bajar " + nombre + " (error " + h.getResponseCode() + ").");
                    try (InputStream e = h.getInputStream(); OutputStream s = new FileOutputStream(f)) {
                        byte[] b = new byte[1 << 16];
                        int n;
                        while ((n = e.read(b)) > 0) s.write(b, 0, n);
                    }
                } finally { h.disconnect(); }
                if (!sha.equals(sha256(f))) { f.delete(); throw new Exception("La descarga de " + nombre + " llegó dañada. Intenta otra vez."); }
                return f;
            }
        } catch (java.io.IOException e) { throw new Exception("Sin internet para bajar " + nombre + ". No se tocó la caja."); }
        throw new Exception("No encontré " + nombre + " en tu tienda.");
    }

    static String sha256(File f) throws Exception {
        java.security.MessageDigest m = java.security.MessageDigest.getInstance("SHA-256");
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
