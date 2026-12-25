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
                if (c.ejecutar("id", 15000).contains("uid=0")) return c;
            } catch (IOException e) {
                // no existe su: se prueba la siguiente forma
            }
        }
        return null;
    }

    @Override public String ejecutar(String comando) throws IOException {
        return ejecutar(comando, 60000);
    }

    /** En algunos TV Box su no responde nunca, por eso siempre hay un limite de tiempo. */
    private String ejecutar(String comando, long limite) throws IOException {
        String[] args = estiloAosp
                ? new String[]{"su", "0", "sh", "-c", comando}
                : new String[]{"su", "-c", comando};
        Process p = new ProcessBuilder(args).redirectErrorStream(true).start();
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        Thread lector = new Thread(() -> {
            try {
                p.getOutputStream().close();
                InputStream in = p.getInputStream();
                byte[] b = new byte[4096];
                int n;
                while ((n = in.read(b)) > 0) out.write(b, 0, n);
            } catch (IOException e) {
                // proceso cortado: se usa lo que alcanzo a responder
            }
        });
        lector.setDaemon(true);
        lector.start();
        try {
            lector.join(limite);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        if (lector.isAlive()) {
            p.destroy();
            throw new IOException("root no responde");
        }
        return out.toString("UTF-8");
    }

    @Override public void close() { }
}
