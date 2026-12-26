package cl.smartboxconnect.panel;

import java.io.*;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import me.zhanghai.android.libarchive.Archive;
import me.zhanghai.android.libarchive.ArchiveEntry;

/** Lee RAR4 y RAR5 con libarchive. Nunca extrae enlaces ni rutas del archivo. */
final class RarRoms {
    static void leer(File f, Paquetes p) throws IOException {
        long a = Archive.readNew();
        try {
            Archive.readSupportFilterNone(a);
            Archive.readSupportFormatRar(a);
            Archive.readSupportFormatRar5(a);
            Archive.readOpenFileName(a, f.getAbsolutePath().getBytes(StandardCharsets.UTF_8), 65536);
            for (long e; (e = Archive.readNextHeader(a)) != 0; ) {
                long tam = ArchiveEntry.size(e);
                p.contar(tam);
                if (ArchiveEntry.filetype(e) != ArchiveEntry.AE_IFREG) continue;
                String n = ArchiveEntry.pathnameUtf8(e);
                if (n == null) {
                    byte[] nombre = ArchiveEntry.pathname(e);
                    if (nombre != null) n = new String(nombre, StandardCharsets.UTF_8);
                }
                if (!p.acepta(n, 0)) continue;
                p.entrada(n, tam, new Entrada(a), 0);
            }
        } finally { Archive.readFree(a); }
    }
    private static final class Entrada extends InputStream {
        private final long archivo;
        Entrada(long a) { archivo = a; }
        @Override public int read() throws IOException { byte[] b = new byte[1]; return read(b, 0, 1) < 0 ? -1 : b[0] & 255; }
        @Override public int read(byte[] b, int off, int len) throws IOException {
            if (len == 0) return 0;
            ByteBuffer buf = ByteBuffer.wrap(b, off, len);
            Archive.readData(archivo, buf);
            int n = buf.position() - off;
            return n == 0 ? -1 : n;
        }
    }
}
