package cl.smartboxconnect.limpiador;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

/** Consola para TV Box con root. */
final class ConsolaRoot implements Consola {
    private final boolean estiloAosp;

    private ConsolaRoot(boolean estiloAosp) { this.estiloAosp = estiloAosp; }

    /** Devuelve null si no hay root. */
    static ConsolaRoot abrir() {
        for (boolean aosp : new boolean[]{false, true}) {
            ConsolaRoot c = new ConsolaRoot(aosp);
            try {
                if (c.ejecutar("id").contains("uid=0")) return c;
            } catch (IOException e) {
                // no existe su: se prueba la siguiente forma
            }
        }
        return null;
    }

    @Override public String ejecutar(String comando) throws IOException {
        String[] args = estiloAosp
                ? new String[]{"su", "0", "sh", "-c", comando}
                : new String[]{"su", "-c", comando};
        Process p = new ProcessBuilder(args).redirectErrorStream(true).start();
        p.getOutputStream().close();
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        InputStream in = p.getInputStream();
        byte[] b = new byte[4096];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
        return out.toString("UTF-8");
    }

    @Override public void close() { }
}
