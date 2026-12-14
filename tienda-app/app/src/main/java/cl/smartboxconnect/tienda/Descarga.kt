package cl.smartboxconnect.tienda

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.io.IOException
import java.io.InterruptedIOException
import java.net.SocketTimeoutException
import java.net.UnknownHostException
import java.security.MessageDigest

/**
 * Descarga un APK con progreso y cancelación.
 * - Si se corta, reintenta solo (hasta 4 veces) y retoma desde donde iba.
 * - Si se cierra la tienda a mitad, la próxima vez sigue desde ese punto.
 * - Al terminar comprueba que sea un APK completo (y su huella SHA-256 si el catálogo la trae).
 */
class Descarga(private val ctx: Context) {
    @Volatile
    var cancelada = false
        private set
    private val main = Handler(Looper.getMainLooper())

    fun cancelar() {
        cancelada = true
    }

    fun iniciar(
        url: String,
        base: String,
        sha256: String = "",
        progreso: (Long, Long) -> Unit,
        estado: (String) -> Unit = {},
        listo: (File) -> Unit,
        error: (String) -> Unit
    ) {
        Thread {
            val carpeta = Instalador.carpeta(ctx)
            val nombre = base.lowercase().replace(Regex("[^a-z0-9._-]+"), "_").take(60).ifBlank { "app" } + ".apk"
            val tmp = File(carpeta, "$nombre.part")
            val destino = File(carpeta, nombre)
            // Los TV Box tienen poco espacio: se borra todo menos la descarga a medias de este mismo APK
            carpeta.listFiles()?.filter { it.name != tmp.name }?.forEach { it.delete() }
            // La URL con token cambia en cada sesión: la descarga a medias se reconoce por el nombre
            var intento = 0
            while (true) {
                try {
                    bajar(url, tmp, progreso)
                    if (!esApk(tmp)) {
                        tmp.delete()
                        throw IOException("El enlace no entrega un APK directo (parece una página web). Avísale a Smart Box Connect.")
                    }
                    if (sha256.isNotBlank()) {
                        main.post { estado("Comprobando el archivo…") }
                        if (!huella(tmp).equals(sha256.trim(), ignoreCase = true)) {
                            tmp.delete()
                            throw IOException("El archivo llegó dañado. Intenta de nuevo.")
                        }
                    }
                    destino.delete()
                    if (!tmp.renameTo(destino)) throw IOException("No se pudo guardar el archivo")
                    main.post { listo(destino) }
                    return@Thread
                } catch (e: Exception) {
                    if (cancelada) return@Thread // se conserva lo descargado para retomar después
                    val definitivo = e is Red.ErrorHttp && e.codigo in 400..499 && e.codigo != 408 && e.codigo != 416 ||
                        e.message?.startsWith("El enlace no entrega") == true || e.message?.startsWith("El archivo llegó dañado") == true ||
                        e.message?.startsWith("No hay espacio") == true
                    if (e is Red.ErrorHttp && e.codigo == 416) tmp.delete() // lo guardado no calza: empezar de cero
                    if (definitivo || ++intento > 4) {
                        val msg = when (e) {
                            is UnknownHostException -> "Sin internet o el servidor no existe."
                            is SocketTimeoutException -> "La conexión tardó demasiado. Intenta de nuevo; la descarga seguirá donde quedó."
                            else -> e.message ?: "Error desconocido"
                        }
                        main.post { error(msg) }
                        return@Thread
                    }
                    main.post { estado("Se cortó la conexión. Reintentando ($intento de 4)…") }
                    SystemClock.sleep(2000L * intento)
                }
            }
        }.start()
    }

    /** Descarga a tmp, retomando lo que ya exista (cabecera Range). */
    private fun bajar(url: String, tmp: File, progreso: (Long, Long) -> Unit) {
        val previo = if (tmp.exists()) tmp.length() else 0L
        val c = Red.conectar(url, 30000, if (previo > 0) mapOf("Range" to "bytes=$previo-") else emptyMap())
        try {
            val parcial = c.responseCode == 206
            val inicio = if (parcial) previo else 0L
            val resto = c.getHeaderField("Content-Length")?.toLongOrNull() ?: -1L
            val total = if (resto > 0) inicio + resto else -1L
            if (resto > 0 && Instalador.carpeta(ctx).usableSpace < resto + 5L * 1024 * 1024) {
                throw IOException("No hay espacio suficiente en el equipo. Libera espacio e intenta de nuevo.")
            }
            c.inputStream.use { entrada ->
                FileOutputStream(tmp, parcial).use { salida ->
                    val buf = ByteArray(64 * 1024)
                    var leidos = inicio
                    var ultimo = 0L
                    while (true) {
                        if (cancelada) throw InterruptedIOException("cancelada")
                        val n = entrada.read(buf)
                        if (n < 0) break
                        salida.write(buf, 0, n)
                        leidos += n
                        val ahora = SystemClock.uptimeMillis()
                        if (ahora - ultimo > 250) {
                            ultimo = ahora
                            val l = leidos
                            main.post { progreso(l, total) }
                        }
                    }
                    if (total > 0 && leidos < total) throw IOException("Descarga incompleta")
                }
            }
        } finally {
            c.disconnect()
        }
    }

    /** Un APK es un ZIP: empieza con "PK". Así detectamos enlaces que devuelven una página HTML. */
    private fun esApk(f: File): Boolean {
        if (f.length() < 4) return false
        return FileInputStream(f).use {
            val b = ByteArray(2)
            it.read(b) == 2 && b[0] == 'P'.code.toByte() && b[1] == 'K'.code.toByte()
        }
    }

    private fun huella(f: File): String {
        val md = MessageDigest.getInstance("SHA-256")
        FileInputStream(f).use { i ->
            val buf = ByteArray(256 * 1024)
            while (true) {
                val n = i.read(buf)
                if (n < 0) break
                md.update(buf, 0, n)
            }
        }
        return md.digest().joinToString("") { "%02x".format(it) }
    }
}
