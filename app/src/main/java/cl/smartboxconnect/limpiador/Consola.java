package cl.smartboxconnect.limpiador;

import java.io.Closeable;
import java.io.IOException;

/** Ejecuta comandos con permisos suficientes para quitar apps. */
interface Consola extends Closeable {
    String ejecutar(String comando) throws IOException;
}
