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

/** Descarga un APK por enlace directo, con progreso, cancelación y verificación de que sea un APK real. */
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
        progreso: (Long, Long) -> Unit,
        listo: (File) -> Unit,
        error: (String) -> Unit
    ) {
        Thread {
            val carpeta = Instalador.carpeta(ctx)
            carpeta.listFiles()?.forEach { it.delete() } // los TV Box tienen poco espacio
            val nombre = base.lowercase().replace(Regex("[^a-z0-9._-]+"), "_").take(60).ifBlank { "app" } + ".apk"
            val tmp = File(carpeta, "$nombre.part")
            val destino = File(carpeta, nombre)
            try {
                val c = Red.conectar(url, 30000)
                try {
                    val total = c.getHeaderField("Content-Length")?.toLongOrNull() ?: -1L
                    if (total > 0 && carpeta.usableSpace < total + 5L * 1024 * 1024) {
                        throw IOException("No hay espacio suficiente en el equipo. Libera espacio e intenta de nuevo.")
                    }
                    c.inputStream.use { entrada ->
                        FileOutputStream(tmp).use { salida ->
                            val buf = ByteArray(64 * 1024)
                            var leidos = 0L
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
                        }
                    }
                } finally {
                    c.disconnect()
                }
                if (!esApk(tmp)) {
                    throw IOException("El enlace no entrega un APK directo (parece una página web). Usa un enlace de descarga directa, por ejemplo de GitHub Releases.")
                }
                destino.delete()
                if (!tmp.renameTo(destino)) throw IOException("No se pudo guardar el archivo")
                main.post { listo(destino) }
            } catch (e: Exception) {
                tmp.delete()
                if (!cancelada) {
                    val msg = when (e) {
                        is UnknownHostException -> "Sin internet o el servidor no existe."
                        is SocketTimeoutException -> "La conexión tardó demasiado. Intenta de nuevo."
                        else -> e.message ?: "Error desconocido"
                    }
                    main.post { error(msg) }
                }
            }
        }.start()
    }

    /** Un APK es un ZIP: empieza con "PK". Así detectamos enlaces que devuelven una página HTML. */
    private fun esApk(f: File): Boolean {
        if (f.length() < 4) return false
        return FileInputStream(f).use {
            val b = ByteArray(2)
            it.read(b) == 2 && b[0] == 'P'.code.toByte() && b[1] == 'K'.code.toByte()
        }
    }
}
