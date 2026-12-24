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
            val nombre = base.lowercase().replace(Regex("[^a-z0-9._-]+"), "_").take(60).ifBlank { "app" } + ".apk"
            // Si hay una descarga a medias de este APK se sigue en esa carpeta; si no, la de más espacio
            val carpeta = Instalador.carpetas(ctx).firstOrNull { File(it, "$nombre.part").exists() } ?: Instalador.carpeta(ctx)
            val tmp = File(carpeta, "$nombre.part")
            val destino = File(carpeta, nombre)
            val marca = File(carpeta, "$nombre.id")
            val marcaLista = File(carpeta, "$nombre.listo")
            val id = identidad(url, sha256)
            // ¿Ya está descargado completo y es esta misma versión? Se usa tal cual, sin volver a bajarlo
            val previo = Instalador.carpetas(ctx).map { File(it, nombre) }.firstOrNull { f ->
                f.exists() && File(f.parentFile, "$nombre.listo").let { it.exists() && it.readText() == id } && esApk(f) &&
                    (sha256.isBlank() || huella(f).equals(sha256.trim(), ignoreCase = true))
            }
            if (previo != null) {
                main.post { estado("Ya estaba descargada. Abriendo el instalador…"); listo(previo) }
                return@Thread
            }
            // Los TV Box tienen poco espacio: se borra todo menos la descarga a medias de este mismo APK
            carpeta.listFiles()?.filter { it.name != tmp.name && it.name != marca.name }?.forEach { it.delete() }
            if (!marca.exists() || marca.readText() != id) tmp.delete()
            marca.writeText(id)
            var enlace = url
            var limpio = false
            var intento = 0
            while (true) {
                try {
                    bajar(enlace, tmp, progreso)
                    if (!esApk(tmp)) {
                        tmp.delete()
                        throw IOException("El enlace no entrega un APK directo (parece una página web). Avísale a Smart Box Connect.")
                    }
                    if (sha256.isNotBlank()) {
                        main.post { estado("Comprobando el archivo…") }
                        if (!huella(tmp).equals(sha256.trim(), ignoreCase = true)) {
                            tmp.delete()
                            if (!limpio) {
                                // Puede ser una copia vieja guardada en caché: se baja una vez más desde cero, sin caché
                                limpio = true
                                enlace = sinCache(url)
                                main.post { estado("Comprobando de nuevo el archivo…") }
                                continue
                            }
                            throw IOException("El archivo llegó dañado. Este archivo se está actualizando en el servidor: intenta de nuevo en unos minutos.")
                        }
                    }
                    destino.delete()
                    marca.delete()
                    if (!tmp.renameTo(destino)) throw IOException("No se pudo guardar el archivo")
                    marcaLista.writeText(id)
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

    /** Identifica la versión del archivo: su huella, o el enlace sin token ni parámetros de caché. */
    private fun identidad(u: String, sha: String): String {
        if (sha.isNotBlank()) return sha.trim().lowercase()
        val k = u.indexOf("&url=")
        val real = if (u.contains("/v1/descargar?") && k > 0) java.net.URLDecoder.decode(u.substring(k + 5), "UTF-8") else u
        return real.substringBefore("&r=").substringBefore("?r=")
    }

    /** Agrega un parámetro que obliga a pedir el archivo al origen (también dentro del enlace del servidor de la tienda). */
    private fun sinCache(u: String): String {
        val r = "r=" + System.currentTimeMillis()
        val i = u.indexOf("/v1/descargar?")
        if (i >= 0) {
            val k = u.indexOf("&url=")
            if (k > 0) {
                val interno = java.net.URLDecoder.decode(u.substring(k + 5), "UTF-8")
                val nuevo = interno + (if ('?' in interno) "&" else "?") + r
                return u.substring(0, k + 5) + java.net.URLEncoder.encode(nuevo, "UTF-8")
            }
        }
        return u + (if ('?' in u) "&" else "?") + r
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
            if (resto > 0 && (tmp.parentFile?.usableSpace ?: 0L) < resto + 5L * 1024 * 1024) {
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
