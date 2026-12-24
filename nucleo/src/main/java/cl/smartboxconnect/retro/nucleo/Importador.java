package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.util.*;
import java.util.zip.*;

/**
 * Carga un juego suelto o un pack ZIP completo.
 * Un pack puede traer .sfc/.smc, ROMsets arcade (.zip sin descomprimir), carátulas y la BIOS que aporte el usuario, en cualquier carpeta.
 */
public final class Importador {
    public static final long MAX_SNES = 16L << 20, MAX_ARCADE = 512L << 20;
    public static final class Resultado {
        public final List<String> juegos = new ArrayList<>(), bios = new ArrayList<>(), omitidos = new ArrayList<>(); public int repetidos, caratulas;
        public String resumen() {
            StringBuilder b = new StringBuilder();
            b.append(juegos.size() == 1 ? "1 juego agregado" : juegos.size() + " juegos agregados");
            if (!bios.isEmpty()) b.append(" · BIOS lista");
            if (repetidos > 0) b.append(" · ").append(repetidos).append(repetidos == 1 ? " ya estaba" : " ya estaban");
            if (!omitidos.isEmpty()) b.append(" · ").append(omitidos.size()).append(omitidos.size() == 1 ? " no compatible" : " no compatibles");
            return b.toString();
        }
    }
    public interface Paso { void archivo(String nombre); }
    private final File arcade, snes, caratulas; private final Paso paso;
    public Importador(File arcade, File snes, File caratulas, Paso paso) { this.arcade = arcade; this.snes = snes; this.caratulas = caratulas; this.paso = paso; }

    public Resultado importar(InputStream in, String nombre) throws IOException {
        Resultado r = new Resultado(); nombre = limpio(nombre); String bajo = nombre.toLowerCase(Locale.ROOT);
        for (File f : new File[]{arcade, snes, caratulas}) if (!f.isDirectory() && !f.mkdirs()) throw new IOException("No se pudo crear la biblioteca");
        if (Catalogo.esSnes(bajo)) { guardarSnes(in, nombre, r); return r; }
        if (!bajo.endsWith(".zip")) throw new IOException("Usa un archivo ZIP, SFC o SMC");
        String set = Catalogo.sinExtension(bajo).replaceAll("\\s*\\(\\d+\\)$", "");
        if (ArcadeDb.buscar(set) != null || ArcadeDb.esBios(set)) { guardarArcade(in, set, r); return r; }
        pack(in, r, 0);
        if (r.juegos.isEmpty() && r.bios.isEmpty() && r.repetidos == 0)
            throw new IOException(r.omitidos.isEmpty() ? "El ZIP no contiene juegos" : "Ningún juego del ZIP es compatible");
        return r;
    }
    private void pack(InputStream in, Resultado r, int nivel) throws IOException {
        ZipInputStream z = new ZipInputStream(new BufferedInputStream(in, 65536)); int n = 0;
        for (ZipEntry e; (e = z.getNextEntry()) != null; ) {
            if (++n > 5000) throw new IOException("El pack tiene demasiados archivos");
            String nombre = limpio(e.getName()), bajo = nombre.toLowerCase(Locale.ROOT);
            if (e.isDirectory() || nombre.isEmpty() || nombre.startsWith(".") || e.getName().contains("__MACOSX")) continue;
            if (paso != null) paso.archivo(nombre);
            if (Catalogo.esSnes(bajo)) guardarSnes(z, nombre, r);
            else if (bajo.endsWith(".zip")) {
                String set = Catalogo.sinExtension(bajo);
                if (ArcadeDb.buscar(set) != null || ArcadeDb.esBios(set)) guardarArcade(z, set, r);
                else if (nivel < 2) { int antes = r.juegos.size() + r.repetidos + r.bios.size(); pack(noCierra(z), r, nivel + 1); if (r.juegos.size() + r.repetidos + r.bios.size() == antes) r.omitidos.add(nombre); }
                else r.omitidos.add(nombre);
            } else if (bajo.matches(".*\\.(png|jpg|jpeg|webp)")) { copiar(z, new File(caratulas, Catalogo.sinExtension(bajo) + ".img"), 4L << 20); r.caratulas++; }
        }
    }
    private static InputStream noCierra(InputStream in) { return new FilterInputStream(in) { @Override public void close() { } }; }

    private void guardarSnes(InputStream in, String nombre, Resultado r) throws IOException {
        File f = new File(snes, nombre); if (f.isFile()) { r.repetidos++; return; }
        copiar(in, f, MAX_SNES);
        if (f.length() < 32768) { f.delete(); r.omitidos.add(nombre); } else r.juegos.add(nombre);
    }
    private void guardarArcade(InputStream in, String set, Resultado r) throws IOException {
        boolean bios = ArcadeDb.esBios(set); File f = new File(arcade, set + ".zip");
        if (f.isFile() && !bios) { r.repetidos++; return; }
        File t = new File(arcade, set + ".revisar"); copiar(in, t, MAX_ARCADE);
        String error = "neogeo".equals(set) ? errorBiosNeoGeo(t) : errorZip(t);
        if (error != null) { t.delete(); if (bios) throw new IOException(error); r.omitidos.add(set + ".zip"); return; }
        Red.reemplazar(t, f); (bios ? r.bios : r.juegos).add(set);
    }
    static String errorZip(File f) {
        try (ZipFile z = new ZipFile(f)) { return z.size() == 0 ? "El ZIP está vacío" : null; } catch (IOException e) { return "El ZIP está dañado"; }
    }
    /** Comprueba por CRC las piezas que exige el motor; el usuario aporta el archivo. */
    public static String errorBiosNeoGeo(File f) {
        Set<Long> crc = new HashSet<>();
        try (ZipFile z = new ZipFile(f)) { for (Enumeration<? extends ZipEntry> e = z.entries(); e.hasMoreElements(); ) crc.add(e.nextElement().getCrc()); }
        catch (IOException e) { return "La BIOS está dañada"; }
        long[] piezas = {0x5a86cff2L, 0xc2ea0cfdL, 0x94416d67L}; for (long p : piezas) if (!crc.contains(p)) return "A la BIOS le faltan archivos";
        return crc.contains(0x9036d879L) ? null : "La BIOS no trae la versión europea (sp-s2)";
    }
    private static void copiar(InputStream in, File destino, long maximo) throws IOException {
        File t = new File(destino.getPath() + ".tmp"); boolean ok = false; long total = 0;
        try (OutputStream o = new FileOutputStream(t)) {
            byte[] b = new byte[65536];
            for (int n; (n = in.read(b)) > 0; ) { total += n; if (total > maximo) throw new IOException(destino.getName() + " es demasiado grande"); o.write(b, 0, n); }
            ok = true;
        } catch (IOException e) {
            if (destino.getParentFile().getUsableSpace() < (1 << 20)) throw new IOException("No hay espacio suficiente"); throw e;
        } finally { if (!ok) t.delete(); }
        Red.reemplazar(t, destino);
    }
    static String limpio(String n) {
        n = n.replace('\\', '/'); n = n.substring(n.lastIndexOf('/') + 1).replaceAll("[\\x00-\\x1f:*?\"<>|]", "").trim();
        return n.equals(".") || n.equals("..") ? "" : n;
    }
}
