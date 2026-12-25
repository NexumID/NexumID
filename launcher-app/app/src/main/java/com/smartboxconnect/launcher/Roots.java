package com.smartboxconnect.launcher;

import android.content.Context;
import android.os.Build;

import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.security.GeneralSecurityException;
import java.security.KeyStore;
import java.security.cert.Certificate;
import java.security.cert.CertificateFactory;
import java.util.Collections;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManagerFactory;

/**
 * Android 7 y anteriores no conocen las entidades que hoy firman los sitios de GitHub.
 * Se suman a las del equipo las mismas que usa la tienda; la conexión se verifica igual que siempre.
 */
final class Roots {
    private static final int[] EXTRA = {R.raw.isrg_root_x1, R.raw.isrg_root_x2, R.raw.digicert_global_g2,
            R.raw.digicert_global_g3, R.raw.usertrust_rsa, R.raw.usertrust_ecc, R.raw.sslcom_rsa, R.raw.sslcom_ecc,
            R.raw.gts_root_r1, R.raw.gts_root_r3, R.raw.gts_root_r4};
    private static SSLSocketFactory factory;

    private Roots() {
    }

    static synchronized void apply(Context c, HttpURLConnection http) throws IOException {
        if (Build.VERSION.SDK_INT >= 26 || !(http instanceof HttpsURLConnection)) return;
        try {
            if (factory == null) factory = create(c);
            ((HttpsURLConnection) http).setSSLSocketFactory(factory);
        } catch (GeneralSecurityException e) {
            throw new IOException(e);
        }
    }

    private static SSLSocketFactory create(Context c) throws GeneralSecurityException, IOException {
        KeyStore all = KeyStore.getInstance(KeyStore.getDefaultType());
        all.load(null, null);
        KeyStore system = KeyStore.getInstance("AndroidCAStore");
        system.load(null, null);
        for (String alias : Collections.list(system.aliases())) {
            Certificate certificate = system.getCertificate(alias);
            if (certificate != null) all.setCertificateEntry(alias, certificate);
        }
        CertificateFactory reader = CertificateFactory.getInstance("X.509");
        for (int id : EXTRA) {
            try (InputStream in = c.getResources().openRawResource(id)) {
                all.setCertificateEntry("sbc-" + id, reader.generateCertificate(in));
            }
        }
        TrustManagerFactory trust = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trust.init(all);
        SSLContext tls = SSLContext.getInstance("TLS");
        tls.init(null, trust.getTrustManagers(), null);
        return tls.getSocketFactory();
    }
}
