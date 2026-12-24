package cl.smartboxconnect.boxitv

import android.content.Context
import okhttp3.OkHttpClient
import okhttp3.Request
import java.io.File
import java.io.IOException
import java.util.concurrent.TimeUnit

object Net {
    val UA = "BoxiTV/" + BuildConfig.VERSION_NAME + " (Linux; Android) ExoPlayer"

    lateinit var client: OkHttpClient
        private set

    fun init(c: Context) {
        client = OkHttpClient.Builder()
            .connectTimeout(15, TimeUnit.SECONDS)
            .readTimeout(30, TimeUnit.SECONDS)
            .followRedirects(true)
            .followSslRedirects(true)
            .retryOnConnectionFailure(true)
            .build()
    }

    private fun req(url: String) = Request.Builder().url(url).header("User-Agent", UA).build()

    /** Evita la caché de GitHub raw agregando ?t= */
    fun fresh(url: String): String = url + (if (url.contains("?")) "&" else "?") + "t=" + (System.currentTimeMillis() / 60000)

    @Throws(IOException::class)
    fun text(url: String): String {
        client.newCall(req(url)).execute().use { r ->
            if (!r.isSuccessful) throw IOException("HTTP ${r.code}")
            return r.body?.string() ?: throw IOException("Respuesta vacía")
        }
    }

    /** Descarga a un archivo (escribe primero en .tmp para no dejar archivos a medias). */
    @Throws(IOException::class)
    fun download(url: String, dest: File, progress: ((Long, Long) -> Unit)? = null) {
        client.newCall(req(url)).execute().use { r ->
            if (!r.isSuccessful) throw IOException("HTTP ${r.code}")
            val body = r.body ?: throw IOException("Respuesta vacía")
            val total = body.contentLength()
            val tmp = File(dest.parentFile, dest.name + ".tmp")
            dest.parentFile?.mkdirs()
            body.byteStream().use { input ->
                tmp.outputStream().use { out ->
                    val buf = ByteArray(64 * 1024)
                    var done = 0L
                    var last = 0L
                    while (true) {
                        val n = input.read(buf)
                        if (n < 0) break
                        out.write(buf, 0, n)
                        done += n
                        if (progress != null && done - last > 256 * 1024) {
                            last = done
                            progress(done, total)
                        }
                    }
                    progress?.invoke(done, total)
                }
            }
            if (dest.exists()) dest.delete()
            if (!tmp.renameTo(dest)) throw IOException("No se pudo guardar")
        }
    }
}
