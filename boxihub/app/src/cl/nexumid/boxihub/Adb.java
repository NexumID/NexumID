package cl.nexumid.boxihub;

import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.DataInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.math.BigInteger;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.Base64;

/** Cliente ADB mínimo por la red, sin PC ni root. Nace del de SBC Limpiador. */
final class Adb implements Closeable {
    /** La caja todavía no autoriza a este teléfono. */
    static final class SinPermiso extends IOException { SinPermiso() { super("Falta autorizar este teléfono en la caja."); } }

    /** Llave RSA de este teléfono. */
    static final class Llave {
        final BigInteger n, e, d;
        Llave(BigInteger n, BigInteger e, BigInteger d) { this.n = n; this.e = e; this.d = d; }
    }

    interface Avance { void va(int pct); }

    private static final int CNXN = 0x4e584e43, AUTH = 0x48545541, OPEN = 0x4e45504f, OKAY = 0x59414b4f, CLSE = 0x45534c43, WRTE = 0x45545257, STLS = 0x534c5453;
    // Cabecera DigestInfo de SHA-1 que exige adbd
    private static final byte[] SHA1 = {0x30, 0x21, 0x30, 0x09, 0x06, 0x05, 0x2b, 0x0e, 0x03, 0x02, 0x1a, 0x05, 0x00, 0x04, 0x14};

    private final Socket socket = new Socket();
    private DataInputStream in;
    private OutputStream out;
    private int id, cmd, arg0, arg1, max = 4096;
    private byte[] datos;

    /** Con "pide" nulo solo prueba: nunca hace aparecer el aviso de autorización en la caja. */
    static Adb abrir(String ip, int puerto, Llave k, int espera, Runnable pide) throws IOException {
        Adb a = new Adb();
        try { a.conectar(ip, puerto, k, espera, pide); return a; }
        catch (IOException | RuntimeException x) { a.close(); throw x; }
    }

    private void conectar(String ip, int puerto, Llave k, int espera, Runnable pide) throws IOException {
        socket.connect(new InetSocketAddress(ip, puerto), espera);
        socket.setTcpNoDelay(true);
        socket.setSoTimeout(8000);
        in = new DataInputStream(socket.getInputStream());
        out = socket.getOutputStream();
        enviar(CNXN, 0x01000000, 1 << 18, "host::\0".getBytes("UTF-8"));
        boolean firmado = false, clave = false;
        while (true) {
            recibir();
            if (cmd == CNXN) break;
            if (cmd == STLS) throw new IOException("Esta caja solo acepta depuración con código.");
            if (cmd != AUTH || arg0 != 1) continue;
            if (!firmado) {
                enviar(AUTH, 2, 0, firmar(datos, k));
                firmado = true;
            } else if (!clave) {
                if (pide == null) throw new SinPermiso();
                enviar(AUTH, 3, 0, publica(k));
                clave = true;
                socket.setSoTimeout(90000); // tiempo para aceptar con el control
                pide.run();
            }
        }
        max = Math.max(4096, Math.min(arg1, 1 << 16));
        socket.setSoTimeout(120000);
    }

    void espera(int ms) throws IOException { socket.setSoTimeout(ms); }

    String shell(String comando) throws IOException { return pedir("shell:" + comando, null, null); }

    /** Instala enviando el APK directo al instalador, sin dejar copias en la caja (Android 7 en adelante). */
    String instalar(File apk, Avance v) throws IOException {
        socket.setSoTimeout(400000); // una app grande en una caja lenta
        try { return pedir("exec:cmd package install -r -S " + apk.length(), apk, v); }
        finally { socket.setSoTimeout(120000); }
    }

    private String pedir(String servicio, File archivo, Avance v) throws IOException {
        int local = ++id, remoto = 0, ultimo = -1;
        long va = 0;
        enviar(OPEN, local, 0, (servicio + "\0").getBytes("UTF-8"));
        ByteArrayOutputStream r = new ByteArrayOutputStream();
        byte[] b = new byte[max];
        try (InputStream f = archivo == null ? null : new FileInputStream(archivo)) {
            while (true) {
                recibir();
                if (arg1 != local) continue; // paquete de un comando anterior
                if (cmd == OKAY) {
                    remoto = arg0;
                    int n = f == null ? -1 : f.read(b);
                    if (n > 0) {
                        enviar(WRTE, local, remoto, Arrays.copyOf(b, n));
                        va += n;
                        int p = (int) (va * 100 / archivo.length());
                        if (v != null && p != ultimo) v.va(ultimo = p);
                    }
                } else if (cmd == WRTE) {
                    remoto = arg0;
                    r.write(datos);
                    enviar(OKAY, local, remoto, new byte[0]);
                } else if (cmd == CLSE) {
                    if (remoto == 0) throw new IOException("La caja rechazó el comando.");
                    enviar(CLSE, local, remoto, new byte[0]);
                    return r.toString("UTF-8").replace("\r", "");
                }
            }
        }
    }

    private void enviar(int c, int a0, int a1, byte[] d) throws IOException {
        int suma = 0;
        for (byte x : d) suma += x & 0xff;
        ByteBuffer b = ByteBuffer.allocate(24 + d.length).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(c).putInt(a0).putInt(a1).putInt(d.length).putInt(suma).putInt(~c).put(d);
        out.write(b.array());
        out.flush();
    }

    private void recibir() throws IOException {
        byte[] h = new byte[24];
        in.readFully(h);
        ByteBuffer b = ByteBuffer.wrap(h).order(ByteOrder.LITTLE_ENDIAN);
        cmd = b.getInt(); arg0 = b.getInt(); arg1 = b.getInt();
        int largo = b.getInt();
        b.getInt();
        if (b.getInt() != ~cmd || largo < 0 || largo > 1 << 20) throw new IOException("Respuesta ADB inválida.");
        datos = new byte[largo];
        in.readFully(datos);
    }

    private static byte[] firmar(byte[] token, Llave k) {
        byte[] m = new byte[256];
        Arrays.fill(m, (byte) 0xff);
        int fin = 256 - token.length - SHA1.length;
        m[0] = 0; m[1] = 1; m[fin - 1] = 0;
        System.arraycopy(SHA1, 0, m, fin, SHA1.length);
        System.arraycopy(token, 0, m, fin + SHA1.length, token.length);
        byte[] le = alReves(new BigInteger(1, m).modPow(k.d, k.n)), r = new byte[256];
        for (int i = 0; i < 256; i++) r[i] = le[255 - i];
        return r;
    }

    /** Llave pública en el formato propio de Android (RSA 2048). */
    private static byte[] publica(Llave k) throws IOException {
        BigInteger r32 = BigInteger.ONE.shiftLeft(32);
        ByteBuffer b = ByteBuffer.allocate(524).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(64);
        b.putInt(r32.subtract(k.n.modInverse(r32)).intValue());
        b.put(alReves(k.n));
        b.put(alReves(BigInteger.ONE.shiftLeft(4096).mod(k.n)));
        b.putInt(k.e.intValue());
        return (Base64.getEncoder().encodeToString(b.array()) + " BoxiHub@smartbox\0").getBytes("UTF-8");
    }

    private static byte[] alReves(BigInteger v) {
        byte[] be = v.toByteArray(), r = new byte[256];
        for (int i = 0; i < 256 && i < be.length; i++) r[i] = be[be.length - 1 - i];
        return r;
    }

    @Override public void close() { try { socket.close(); } catch (IOException e) { } }
}
