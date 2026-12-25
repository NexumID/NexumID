package cl.smartboxconnect.limpiador;

import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.math.BigInteger;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** Cliente ADB minimo: se conecta al propio TV Box, sin PC ni root. */
final class ConsolaAdb implements Consola {
    /** El TV Box no tiene la depuracion de red abierta. */
    static final class SinDepuracion extends IOException {
        SinDepuracion(String m) { super(m); }
    }

    interface Aviso { void pedirAutorizacion(); }

    private static final int CNXN = 0x4e584e43, AUTH = 0x48545541, OPEN = 0x4e45504f,
            OKAY = 0x59414b4f, CLSE = 0x45534c43, WRTE = 0x45545257, STLS = 0x534c5453;
    private static final int MAX = 4096;
    // Cabecera DigestInfo de SHA-1 que exige adbd
    private static final byte[] SHA1 = {0x30, 0x21, 0x30, 0x09, 0x06, 0x05, 0x2b, 0x0e,
            0x03, 0x02, 0x1a, 0x05, 0x00, 0x04, 0x14};

    private final Socket socket = new Socket();
    private DataInputStream in;
    private OutputStream out;
    private int id = 0;

    private int cmd, arg0, arg1;
    private byte[] datos;

    static ConsolaAdb abrir(int puerto, BigInteger n, BigInteger e, BigInteger d, Aviso aviso)
            throws IOException {
        ConsolaAdb c = new ConsolaAdb();
        try {
            c.conectar(puerto, n, e, d, aviso);
            return c;
        } catch (IOException x) {
            c.close();
            throw x;
        }
    }

    private void conectar(int puerto, BigInteger n, BigInteger e, BigInteger d, Aviso aviso)
            throws IOException {
        try {
            socket.connect(new InetSocketAddress("127.0.0.1", puerto), 3000);
        } catch (IOException x) {
            throw new SinDepuracion("Puerto " + puerto + " cerrado");
        }
        socket.setTcpNoDelay(true);
        socket.setSoTimeout(15000);
        in = new DataInputStream(socket.getInputStream());
        out = socket.getOutputStream();
        enviar(CNXN, 0x01000000, MAX, "host::\0".getBytes("UTF-8"));
        boolean firmado = false, clave = false;
        while (true) {
            recibir();
            if (cmd == CNXN) break;
            if (cmd == STLS) throw new SinDepuracion("Solo admite depuracion inalambrica con codigo");
            if (cmd != AUTH || arg0 != 1) continue;
            if (!firmado) {
                enviar(AUTH, 2, 0, firmar(datos, n, d));
                firmado = true;
            } else if (!clave) {
                enviar(AUTH, 3, 0, clavePublica(n, e));
                clave = true;
                socket.setSoTimeout(90000); // tiempo para aceptar el aviso en pantalla
                aviso.pedirAutorizacion();
            }
        }
        socket.setSoTimeout(60000);
    }

    @Override public String ejecutar(String comando) throws IOException {
        int local = ++id, remoto = 0;
        enviar(OPEN, local, 0, ("shell:" + comando + "\0").getBytes("UTF-8"));
        ByteArrayOutputStream r = new ByteArrayOutputStream();
        while (true) {
            recibir();
            if (arg1 != local) continue; // paquete de un comando anterior
            if (cmd == OKAY) {
                remoto = arg0;
            } else if (cmd == WRTE) {
                remoto = arg0;
                r.write(datos);
                enviar(OKAY, local, remoto, new byte[0]);
            } else if (cmd == CLSE) {
                if (remoto == 0) throw new IOException("El sistema rechazo el comando");
                enviar(CLSE, local, remoto, new byte[0]);
                return r.toString("UTF-8");
            }
        }
    }

    private void enviar(int c, int a0, int a1, byte[] d) throws IOException {
        int suma = 0;
        for (byte b : d) suma += b & 0xff;
        ByteBuffer b = ByteBuffer.allocate(24 + d.length).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(c).putInt(a0).putInt(a1).putInt(d.length).putInt(suma).putInt(~c).put(d);
        out.write(b.array());
        out.flush();
    }

    private void recibir() throws IOException {
        byte[] h = new byte[24];
        in.readFully(h);
        ByteBuffer b = ByteBuffer.wrap(h).order(ByteOrder.LITTLE_ENDIAN);
        cmd = b.getInt();
        arg0 = b.getInt();
        arg1 = b.getInt();
        int largo = b.getInt();
        b.getInt();
        if (b.getInt() != ~cmd || largo < 0 || largo > 1 << 20) throw new IOException("Respuesta ADB invalida");
        datos = new byte[largo];
        in.readFully(datos);
    }

    static byte[] firmar(byte[] token, BigInteger n, BigInteger d) {
        byte[] m = new byte[256];
        java.util.Arrays.fill(m, (byte) 0xff);
        int fin = 256 - token.length - SHA1.length;
        m[0] = 0;
        m[1] = 1;
        m[fin - 1] = 0;
        System.arraycopy(SHA1, 0, m, fin, SHA1.length);
        System.arraycopy(token, 0, m, fin + SHA1.length, token.length);
        byte[] le = littleEndian(new BigInteger(1, m).modPow(d, n));
        byte[] r = new byte[256];
        for (int i = 0; i < 256; i++) r[i] = le[255 - i];
        return r;
    }

    /** Clave publica en el formato propio de Android (RSA 2048). */
    static byte[] clavePublica(BigInteger n, BigInteger e) throws IOException {
        BigInteger r32 = BigInteger.ONE.shiftLeft(32);
        ByteBuffer b = ByteBuffer.allocate(524).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(64);
        b.putInt(r32.subtract(n.modInverse(r32)).intValue());
        b.put(littleEndian(n));
        b.put(littleEndian(BigInteger.ONE.shiftLeft(4096).mod(n)));
        b.putInt(e.intValue());
        return (base64(b.array()) + " limpiador@smartbox\0").getBytes("UTF-8");
    }

    private static byte[] littleEndian(BigInteger v) {
        byte[] be = v.toByteArray(), r = new byte[256];
        for (int i = 0; i < 256 && i < be.length; i++) r[i] = be[be.length - 1 - i];
        return r;
    }

    private static String base64(byte[] d) {
        String abc = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < d.length; i += 3) {
            int v = (d[i] & 0xff) << 16 | (i + 1 < d.length ? (d[i + 1] & 0xff) << 8 : 0)
                    | (i + 2 < d.length ? d[i + 2] & 0xff : 0);
            s.append(abc.charAt(v >> 18)).append(abc.charAt(v >> 12 & 63))
                    .append(i + 1 < d.length ? abc.charAt(v >> 6 & 63) : '=')
                    .append(i + 2 < d.length ? abc.charAt(v & 63) : '=');
        }
        return s.toString();
    }

    @Override public void close() {
        try { socket.close(); } catch (IOException e) { /* ya estaba cerrado */ }
    }
}
