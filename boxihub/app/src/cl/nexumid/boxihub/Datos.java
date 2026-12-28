package cl.nexumid.boxihub;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.util.Base64;
import java.security.KeyStore;
import java.util.Locale;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

/** Ajustes y sesiones. Las sesiones quedan cifradas con una llave que no sale del teléfono. */
final class Datos {
    static final String NUBE = "nube", GITHUB = "github";
    private final SharedPreferences p;

    Datos(Context c) { p = c.getSharedPreferences("boxihub", Context.MODE_PRIVATE); }

    String leer(String k) { return p.getString("a." + k, ""); }
    void guardar(String k, String v) { p.edit().putString("a." + k, v).apply(); }

    synchronized String secreto(String k) {
        try {
            String[] s = p.getString("s." + k, "").split(":");
            if (s.length != 2) return "";
            Cipher c = Cipher.getInstance("AES/GCM/NoPadding");
            c.init(Cipher.DECRYPT_MODE, llave(), new GCMParameterSpec(128, Base64.decode(s[0], Base64.NO_WRAP)));
            return new String(c.doFinal(Base64.decode(s[1], Base64.NO_WRAP)), "UTF-8");
        } catch (Exception e) { return ""; }
    }

    synchronized boolean guardarSecreto(String k, String v) {
        if (v == null || v.isEmpty()) return p.edit().remove("s." + k).commit();
        try {
            Cipher c = Cipher.getInstance("AES/GCM/NoPadding");
            c.init(Cipher.ENCRYPT_MODE, llave());
            byte[] t = c.doFinal(v.getBytes("UTF-8"));
            return p.edit().putString("s." + k, Base64.encodeToString(c.getIV(), Base64.NO_WRAP) + ":" + Base64.encodeToString(t, Base64.NO_WRAP)).commit();
        } catch (Exception e) { return false; }
    }

    synchronized void borrarSecretos(String prefijo) {
        SharedPreferences.Editor e = p.edit();
        for (String k : p.getAll().keySet()) if (k.startsWith("s." + prefijo)) e.remove(k);
        e.commit();
    }

    private static SecretKey llave() throws Exception {
        KeyStore ks = KeyStore.getInstance("AndroidKeyStore");
        ks.load(null);
        if (ks.containsAlias("boxihub")) return ((KeyStore.SecretKeyEntry) ks.getEntry("boxihub", null)).getSecretKey();
        KeyGenerator g = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore");
        g.init(new KeyGenParameterSpec.Builder("boxihub", KeyProperties.PURPOSE_ENCRYPT | KeyProperties.PURPOSE_DECRYPT)
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM).setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE).setKeySize(256).build());
        return g.generateKey();
    }

    /** Devuelve "http://host:3000" o lanza un error que se muestra a la persona. */
    static String direccion(String t) throws Exception {
        t = t.trim().toLowerCase(Locale.ROOT);
        if (!t.contains("://")) t = "http://" + t;
        Uri u = Uri.parse(t);
        String h = u.getHost(), e = u.getScheme();
        if (h == null || !h.matches("[a-z0-9.-]+") || !("http".equals(e) || "https".equals(e))) throw new Exception("La dirección debe ser como http://nube:3000");
        if ("http".equals(e) && !privada(h)) throw new Exception("Por internet la dirección debe empezar con https.");
        int puerto = u.getPort() > 0 ? u.getPort() : "https".equals(e) ? 443 : 3000;
        return e + "://" + h + ":" + puerto;
    }

    static boolean privada(String h) {
        if (h.matches("\\d+\\.\\d+\\.\\d+\\.\\d+")) {
            String[] x = h.split("\\.");
            int a = Integer.parseInt(x[0]), b = Integer.parseInt(x[1]);
            return a == 10 || a == 127 || (a == 192 && b == 168) || (a == 172 && b >= 16 && b < 32) || (a == 100 && b >= 64 && b < 128);
        }
        return !h.contains(".") || h.endsWith(".local") || h.endsWith(".lan") || h.endsWith(".ts.net");
    }

    /** Dirección de otro servicio del mismo servidor. */
    String servicio(int puerto) {
        String h = Uri.parse(leer("url")).getHost();
        return h == null ? "" : "http://" + h + ":" + puerto;
    }
}
