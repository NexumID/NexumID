package cl.nexumid.boxihub;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import java.io.File;
import java.util.Collections;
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

    private JSONArray catalogo;

    /** Lo que está publicado ahora mismo en la tienda. */
    JSONArray catalogo() throws Exception {
        if (catalogo != null) return catalogo;
        Red.Respuesta r;
        try { r = Red.pedir("GET", "https://raw.githubusercontent.com/NexumID/NexumID/main/tienda/apps.json", null, null, 15000); }
        catch (java.io.IOException e) { throw new Exception("Sin internet para leer tu tienda."); }
        if (r.estado != 200) throw new Exception("No pude leer tu tienda (error " + r.estado + ").");
        JSONArray l = new JSONObject(r.texto()).getJSONArray("apps"), si = new JSONArray();
        for (int i = 0; i < l.length(); i++) {
            JSONObject o = l.getJSONObject(i);
            // Sin huella o sin paquete no hay cómo saber si se instaló lo correcto
            if (o.optString("paquete").matches("[A-Za-z]\\w*(\\.\\w+)+") && o.optString("sha256").matches("[0-9a-fA-F]{64}") && Bajada.permitida(o.optString("url"))) si.put(o);
        }
        return catalogo = si;
    }

    JSONObject app(String paquete) throws Exception {
        JSONArray l = catalogo();
        for (int i = 0; i < l.length(); i++) if (paquete.equals(l.getJSONObject(i).getString("paquete"))) return l.getJSONObject(i);
        return null;
    }

    File bajar(String paquete, Adb.Avance v) throws Exception {
        JSONObject o = app(paquete);
        if (o == null) throw new Exception("Ya no está en tu tienda");
        try { return Bajada.bajar(o.getString("url"), o.getString("sha256"), new File(c.getCacheDir(), "prep-" + paquete + ".apk"), v); }
        catch (java.io.IOException e) { throw new Exception("Se cortó internet al bajarla"); }
    }

    /** Lo bajado queda para la próxima caja; se borra lo que ya no se usa. */
    void limpiar(java.util.Set<String> usados) {
        File[] l = c.getCacheDir().listFiles();
        if (l != null) for (File f : l) {
            String n = f.getName();
            if (n.startsWith("prep-") && !(n.endsWith(".apk") && usados.contains(n.substring(5, n.length() - 4)))) f.delete();
        }
    }
}
