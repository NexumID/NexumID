package cl.smartboxconnect.retro;

import android.os.Process;
import android.view.Surface;
import java.nio.ByteBuffer;

/** Puente nativo de Smart Box Retro 3.3 (libsbc_retro.so). El nombre y las firmas no se pueden cambiar. */
public final class NativeCore {
    static { System.loadLibrary("sbc_retro"); }
    private NativeCore() { }
    public static native boolean open(String rom, String carpeta, Surface surface, String nucleo, boolean arcade);
    /** Ejecuta un cuadro y devuelve los bytes de audio PCM, o negativo si falló. */
    public static native int run(int jugador1, int jugador2, ByteBuffer audio);
    public static native boolean state(ByteBuffer datos, boolean cargar);
    public static native int stateSize();
    public static native double fps();
    public static native int sampleRate();
    public static native String error();
    public static native void close();
    static String identidad(boolean arcade) { return (arcade ? "mame2016-ae07c2f88ff2-v1" : "supafaust-642d1d1b6684-v1") + (Process.is64Bit() ? "-arm64" : "-armv7"); }
}
