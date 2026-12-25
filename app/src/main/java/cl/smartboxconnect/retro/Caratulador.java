package cl.smartboxconnect.retro;

import android.graphics.*;
import android.util.LruCache;
import cl.smartboxconnect.retro.nucleo.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;

/** Carga carátulas en segundo plano: equipo, catálogo propio y, si está activado, base pública. */
final class Caratulador {
    private final Biblioteca bib; private final Runnable listo; private final ExecutorService hilo = Executors.newFixedThreadPool(1); private final Set<String> vistas = Collections.synchronizedSet(new HashSet<String>());
    private final LruCache<String, Bitmap> cache = new LruCache<String, Bitmap>((int) Math.min(20L << 20, Runtime.getRuntime().maxMemory() / 8)) { @Override protected int sizeOf(String k, Bitmap b) { return b.getByteCount(); } };
    volatile boolean publica = true; private final Map<String, Long> pausas = new ConcurrentHashMap<>();
    Caratulador(Biblioteca b, Runnable listo) { bib = b; this.listo = listo; }

    Bitmap obtener(final Juego j) {
        if (pausa) return null; Bitmap b = cache.get(j.id); if (b != null) return b;
        Long p = pausas.get(j.id); if (p != null && android.os.SystemClock.uptimeMillis() < p) return null;
        if (vistas.add(j.id)) try { hilo.execute(new Runnable() { @Override public void run() { buscar(j); } }); } catch (RejectedExecutionException ignored) { }
        return null;
    }
    /** Mientras se juega no descarga nada y devuelve la memoria al juego. */
    volatile boolean pausa;
    void liberar() { pausa = true; cache.evictAll(); vistas.clear(); }
    void reiniciar() { vistas.clear(); pausas.clear(); }
    void cerrar() { hilo.shutdownNow(); }

    private void buscar(Juego j) {
        if (pausa) { vistas.remove(j.id); return; }
        File f = bib.caratulaLocal(j), no = new File(f.getPath() + (publica ? ".sin2" : ".sinpropia2")); Bitmap b = f.isFile() ? abrir(f) : null;
        if (b == null && System.currentTimeMillis() - no.lastModified() > 7L * 86400000) {
            boolean red = true;
            for (String u : Caratulas.enlaces(j, publica)) try {
                byte[] d = Red.bytes(u, 4 << 20); File t = new File(f.getPath() + ".tmp"); try (FileOutputStream o = new FileOutputStream(t)) { o.write(d); }
                b = abrir(t); t.delete(); if (b == null) continue;
                try (FileOutputStream o = new FileOutputStream(f)) { b.compress(Bitmap.CompressFormat.JPEG, 88, o); } break; // se guarda ya reducida
            } catch (FileNotFoundException e) { /* probar la siguiente */ } catch (IOException e) { red = false; /* el respaldo puede responder */ }
            if (b == null && red) try { new FileOutputStream(no).close(); } catch (IOException ignored) { }
            if (b == null && !red) { pausas.put(j.id, android.os.SystemClock.uptimeMillis() + 45000); vistas.remove(j.id); return; } // sin conexión: reintenta luego
        }
        if (b != null && !pausa) { cache.put(j.id, b); vistas.remove(j.id); listo.run(); }
    }
    private static Bitmap abrir(File f) {
        BitmapFactory.Options o = new BitmapFactory.Options(); o.inJustDecodeBounds = true; BitmapFactory.decodeFile(f.getPath(), o); if (o.outWidth <= 0) return null;
        o.inSampleSize = 1; while (o.outWidth / (o.inSampleSize * 2) >= 220) o.inSampleSize *= 2; o.inJustDecodeBounds = false; o.inPreferredConfig = Bitmap.Config.RGB_565;
        try { return BitmapFactory.decodeFile(f.getPath(), o); } catch (OutOfMemoryError e) { return null; }
    }
}
