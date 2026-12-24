package cl.smartboxconnect.tienda

import android.util.Base64
import java.io.BufferedInputStream
import java.io.BufferedOutputStream
import java.io.ByteArrayOutputStream
import java.io.DataInputStream
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.net.InetSocketAddress
import java.net.Socket
import java.net.URI
import java.security.MessageDigest
import java.security.SecureRandom
import javax.net.ssl.HttpsURLConnection
import javax.net.ssl.SSLSocket
import javax.net.ssl.SSLSocketFactory

/**
 * Cliente WebSocket mínimo (RFC 6455), sin librerías externas.
 * Lo usan la Tienda SBC y la app SBC Técnico (soporte-tecnico-app lo incluye desde esta carpeta).
 * Soporta wss:// y ws://, mensajes de texto y binarios, ping/pong y cierre.
 *
 * conectar() se bloquea hasta que la conexión termina: hay que llamarlo desde un hilo propio.
 */
class SoporteWs(
    private val url: String,
    private val alAbrir: () -> Unit,
    private val alTexto: (String) -> Unit,
    private val alBinario: (ByteArray) -> Unit,
) {
    /** El servidor rechazó la conexión con este código HTTP (403, 410…). */
    class Rechazo(val codigo: Int) : IOException("El servidor rechazó la conexión ($codigo)")

    @Volatile private var socket: Socket? = null
    @Volatile private var salida: OutputStream? = null
    @Volatile var abierto = false
        private set
    private val azar = SecureRandom()

    fun conectar() {
        val u = URI(url)
        val seguro = u.scheme.equals("wss", true)
        val host = u.host ?: throw IOException("Dirección no válida")
        val puerto = if (u.port > 0) u.port else if (seguro) 443 else 80
        val ruta = (u.rawPath?.ifBlank { "/" } ?: "/") + (u.rawQuery?.let { "?$it" } ?: "")

        val plano = Socket()
        plano.connect(InetSocketAddress(host, puerto), 15000)
        val s: Socket = if (seguro) {
            val f = SSLSocketFactory.getDefault() as SSLSocketFactory
            val ssl = f.createSocket(plano, host, puerto, true) as SSLSocket
            // Que el certificado sea de ESTE servidor (Java lo revisa en el saludo TLS)
            try {
                val p = ssl.sslParameters
                p.endpointIdentificationAlgorithm = "HTTPS"
                ssl.sslParameters = p
            } catch (_: Exception) {}
            ssl.startHandshake()
            // En Android se revisa además con el verificador del sistema
            val android = System.getProperty("java.vendor")?.contains("Android", true) == true
            if (android && !HttpsURLConnection.getDefaultHostnameVerifier().verify(host, ssl.session)) {
                ssl.close(); throw IOException("Certificado del servidor no válido")
            }
            ssl
        } else plano
        s.soTimeout = 70000 // se manda un ping cada 25 s: si no llega nada en 70 s, la conexión murió
        s.tcpNoDelay = true
        socket = s

        val entrada = DataInputStream(BufferedInputStream(s.getInputStream(), 32 * 1024))
        val out = BufferedOutputStream(s.getOutputStream(), 64 * 1024)

        // Saludo HTTP → 101
        val claveB = ByteArray(16).also { azar.nextBytes(it) }
        val clave = Base64.encodeToString(claveB, Base64.NO_WRAP)
        val pedido = "GET $ruta HTTP/1.1\r\n" +
            "Host: $host${if (u.port > 0) ":${u.port}" else ""}\r\n" +
            "Upgrade: websocket\r\nConnection: Upgrade\r\n" +
            "Sec-WebSocket-Key: $clave\r\nSec-WebSocket-Version: 13\r\n" +
            "User-Agent: SmartBoxConnectTienda/Soporte\r\n\r\n"
        out.write(pedido.toByteArray(Charsets.US_ASCII)); out.flush()

        val estado = linea(entrada)
        val codigo = estado.split(' ').getOrNull(1)?.toIntOrNull() ?: 0
        var aceptado = ""
        while (true) {
            val l = linea(entrada)
            if (l.isEmpty()) break
            val i = l.indexOf(':')
            if (i > 0 && l.substring(0, i).trim().equals("Sec-WebSocket-Accept", true)) aceptado = l.substring(i + 1).trim()
        }
        if (codigo != 101) { cerrarSocket(); throw Rechazo(codigo) }
        val esperado = Base64.encodeToString(
            MessageDigest.getInstance("SHA-1").digest((clave + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11").toByteArray()), Base64.NO_WRAP)
        if (aceptado != esperado) { cerrarSocket(); throw IOException("Respuesta WebSocket no válida") }

        salida = out
        abierto = true
        try {
            alAbrir()
            leer(entrada)
        } finally {
            abierto = false
            cerrarSocket()
        }
    }

    private fun leer(e: DataInputStream) {
        val partes = ByteArrayOutputStream()
        var tipoPartes = 0
        while (true) {
            val b0 = e.readUnsignedByte()
            val b1 = e.readUnsignedByte()
            val fin = b0 and 0x80 != 0
            val op = b0 and 0x0F
            val conMascara = b1 and 0x80 != 0
            var largo = (b1 and 0x7F).toLong()
            if (largo == 126L) largo = e.readUnsignedShort().toLong()
            else if (largo == 127L) largo = e.readLong()
            if (largo < 0 || largo > 8L * 1024 * 1024) throw IOException("Mensaje demasiado grande")
            val mascara = if (conMascara) ByteArray(4).also { e.readFully(it) } else null
            val datos = ByteArray(largo.toInt())
            e.readFully(datos)
            if (mascara != null) for (i in datos.indices) datos[i] = (datos[i].toInt() xor mascara[i and 3].toInt()).toByte()

            when (op) {
                0x8 -> { try { enviarMarco(0x8, ByteArray(0)) } catch (_: Exception) {}; return } // cierre
                0x9 -> enviarMarco(0xA, datos) // ping → pong
                0xA -> {} // pong
                0x0, 0x1, 0x2 -> {
                    if (op != 0) { tipoPartes = op; partes.reset() }
                    partes.write(datos)
                    if (fin) {
                        val todo = partes.toByteArray(); partes.reset()
                        if (tipoPartes == 0x1) alTexto(String(todo, Charsets.UTF_8)) else alBinario(todo)
                    }
                }
            }
        }
    }

    private fun linea(e: InputStream): String {
        val sb = StringBuilder()
        while (true) {
            val c = e.read()
            if (c < 0) throw IOException("Conexión cerrada")
            if (c == '\n'.code) break
            if (c != '\r'.code) sb.append(c.toChar())
            if (sb.length > 8192) throw IOException("Respuesta no válida")
        }
        return sb.toString()
    }

    fun texto(t: String): Boolean = intentar { enviarMarco(0x1, t.toByteArray(Charsets.UTF_8)) }
    fun binario(b: ByteArray): Boolean = intentar { enviarMarco(0x2, b) }

    private inline fun intentar(f: () -> Unit): Boolean = try { if (abierto) { f(); true } else false } catch (e: Exception) { cerrar(); false }

    /** Los mensajes del cliente van siempre enmascarados (lo exige el protocolo). */
    private fun enviarMarco(op: Int, datos: ByteArray) {
        val out = salida ?: throw IOException("No conectado")
        synchronized(this) {
            out.write(0x80 or op)
            val n = datos.size
            when {
                n < 126 -> out.write(0x80 or n)
                n < 65536 -> { out.write(0x80 or 126); out.write(n shr 8 and 0xFF); out.write(n and 0xFF) }
                else -> { out.write(0x80 or 127); for (i in 7 downTo 0) out.write((n.toLong() shr (8 * i) and 0xFF).toInt()) }
            }
            val m = ByteArray(4).also { azar.nextBytes(it) }
            out.write(m)
            val buf = ByteArray(minOf(n, 16 * 1024).coerceAtLeast(1))
            var i = 0
            while (i < n) {
                val k = minOf(buf.size, n - i)
                for (j in 0 until k) buf[j] = (datos[i + j].toInt() xor m[(i + j) and 3].toInt()).toByte()
                out.write(buf, 0, k)
                i += k
            }
            out.flush()
        }
    }

    fun cerrar() {
        if (abierto) try { enviarMarco(0x8, ByteArray(0)) } catch (_: Exception) {}
        abierto = false
        cerrarSocket()
    }

    private fun cerrarSocket() {
        try { socket?.close() } catch (_: Exception) {}
    }
}
