package cl.smartboxconnect.retro.nucleo;

import java.io.*;
import java.nio.charset.StandardCharsets;

/** Reconoce juegos comerciales de SNES por el nombre del archivo y por el título grabado dentro del cartucho. */
public final class Comerciales {
    /** Título del juego comercial reconocido, o null. */
    public static String snes(String archivo, File rom) throws IOException {
        String t = Caratulas.tituloComercial(Catalogo.sinExtension(archivo)); if (t != null) return t;
        if (rom == null) return null; long base = rom.length() % 1024 == 512 ? 512 : 0;
        try (RandomAccessFile r = new RandomAccessFile(rom, "r")) {
            for (long p : new long[]{0x7FC0, 0xFFC0, 0x40FFC0}) {
                if (base + p + 21 > r.length()) continue; byte[] b = new byte[21]; r.seek(base + p); r.readFully(b); boolean legible = true; for (byte c : b) if (c < 32 || c > 126) legible = false; if (!legible) continue;
                t = Caratulas.tituloInterno(new String(b, StandardCharsets.US_ASCII).trim()); if (t != null) return t;
            }
        }
        return null;
    }
}
