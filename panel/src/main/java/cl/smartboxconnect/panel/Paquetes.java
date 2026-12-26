package cl.smartboxconnect.panel;

import java.io.*;
import java.util.*;
import java.util.zip.*;

/** Extrae a archivos temporales sin utilizar rutas del pack. No publica nada. */
final class Paquetes implements Closeable {
    static final long MAX_PACK = 1024L * 1024 * 1024;
    static final long MAX_ROM = 16L * 1024 * 1024;
    private static final long MAX_TOTAL = 2L * MAX_PACK;
    private static final int MAX_ENTRADAS = 10000, MAX_JUEGOS = 300, MAX_NIVEL = 2;
    static final class Rom {
        final String nombre; final File archivo;
        Rom(String n, File f) { nombre = n; archivo = f; }
    }
    final List<Rom> roms = new ArrayList<>();
    private final List<File> temporales = new ArrayList<>();
    private final File dir;
    private int entradas;
    private long extraidos, declarados;
    Paquetes(File dir) throws IOException {
        this.dir = dir;
        if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("No hay espacio para preparar el pack");
    }
    static boolean esPack(String n) { String s = n.toLowerCase(Locale.ROOT); return s.endsWith(".zip") || s.endsWith(".rar"); }
    static String nombre(String ruta) {
        if (ruta == null) return "";
        String s = ruta.replace('\\', '/');
        if (s.startsWith("/") || s.indexOf(':') >= 0 || s.indexOf('\0') >= 0) return "";
        for (String p : s.split("/")) if (p.equals("..") || p.equals(".")) return "";
        return s.substring(s.lastIndexOf('/') + 1);
    }
    File preparar(InputStream i) throws IOException {
        if (i == null) throw new IOException("No se pudo abrir el archivo");
        File f = temporal();
        copiar(i, f, MAX_PACK, false);
        return f;
    }
    void contar(long tam) throws IOException {
        if (++entradas > MAX_ENTRADAS) throw new IOException("El pack tiene demasiadas entradas");
        if (tam > 0) {
            if (tam > MAX_TOTAL - declarados) throw new IOException("El pack supera 2 GB descomprimidos");
            declarados += tam;
        }
        if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException("Carga interrumpida");
    }
    boolean acepta(String ruta, int nivel) {
        String s = nombre(ruta).toLowerCase(Locale.ROOT);
        return s.endsWith(".sfc") || s.endsWith(".smc") || nivel < MAX_NIVEL && s.endsWith(".zip");
    }
    void zip(File f, int nivel) throws IOException {
        try (ZipFile z = new ZipFile(f)) {
            Enumeration<? extends ZipEntry> es = z.entries();
            while (es.hasMoreElements()) {
                ZipEntry e = es.nextElement();
                contar(e.getSize());
                if (!e.isDirectory() && acepta(e.getName(), nivel)) {
                    try (InputStream i = z.getInputStream(e)) { entrada(e.getName(), e.getSize(), i, nivel); }
                }
            }
        }
    }
    void entrada(String ruta, long tam, InputStream i, int nivel) throws IOException {
        if (!acepta(ruta, nivel)) return;
        String n = nombre(ruta);
        boolean zip = n.toLowerCase(Locale.ROOT).endsWith(".zip");
        long max = zip ? MAX_PACK : MAX_ROM;
        if (tam > max) throw new IOException("Archivo demasiado grande: " + n);
        if (!zip && roms.size() >= MAX_JUEGOS) throw new IOException("Máximo 300 juegos por pack");
        File f = temporal();
        copiar(i, f, max, true);
        if (zip) {
            // Los ZIP de arcade contienen datos que no se publican como ROM de SNES.
            zip(f, nivel + 1);
            f.delete();
        } else if (f.length() > 0) {
            roms.add(new Rom(n, f));
        }
    }
    private File temporal() throws IOException { File f = File.createTempFile("pack", ".dat", dir); temporales.add(f); return f; }
    private void copiar(InputStream i, File f, long max, boolean contar) throws IOException {
        try (OutputStream o = new FileOutputStream(f)) {
            byte[] b = new byte[65536]; long total = 0;
            for (int n; (n = i.read(b)) != -1; ) {
                if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException("Carga interrumpida");
                if (n > max - total || contar && n > MAX_TOTAL - extraidos) throw new IOException("El pack supera el límite de tamaño");
                o.write(b, 0, n); total += n; if (contar) extraidos += n;
            }
        }
    }
    @Override public void close() { for (File f : temporales) f.delete(); }
}
