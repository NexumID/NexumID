package cl.smartboxconnect.retro.nucleo;

import java.io.File;

public final class Juego {
    public String id, titulo, anio = "", fabricante = "", url = "", sha256 = "", caratula = "", licencia = "";
    public Sistema sistema; public long bytes;
    /** Archivo instalado, o null si solo está en el catálogo. */
    public File archivo;
    public boolean favorito, vertical, seisBotones, qsound, enCatalogo; public long ultimaVez;

    public boolean instalado() { return archivo != null; }
    /** Nombre de archivo sin extensión: identifica el ROMset arcade o el cartucho. */
    public String base() { return id.substring(id.indexOf('/') + 1); }
    public static String id(Sistema s, String base) { return (s == Sistema.SNES ? "snes/" : "arcade/") + base; }

    /** Completa los datos que falten con la base del motor. */
    public Juego completar() {
        ArcadeDb.Set a = sistema != null && sistema.esArcade() ? ArcadeDb.buscar(base()) : null;
        if (a != null) {
            sistema = a.sistema; vertical = a.vertical; seisBotones = a.seisBotones; qsound = a.qsound;
            if (titulo == null || titulo.isEmpty()) titulo = a.titulo();
            if (anio.isEmpty()) anio = a.anio;
            if (fabricante.isEmpty()) fabricante = a.fabricante;
        }
        if (titulo == null || titulo.isEmpty()) titulo = base().replaceAll("\\s*[\\(\\[].*", "").replace('_', ' ').trim();
        if (titulo.isEmpty()) titulo = base();
        return this;
    }
}
