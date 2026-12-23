package cl.nexumid.cloud.datos

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.pm.PackageManager
import android.media.MediaScannerConnection
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import androidx.core.content.ContextCompat
import cl.nexumid.cloud.red.Elemento
import cl.nexumid.cloud.red.Immich
import cl.nexumid.cloud.red.Sesion
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.Response
import java.io.File
import java.io.FileNotFoundException
import java.io.IOException
import java.io.InputStream

data class Carpeta(val id: String, val nombre: String, val cantidad: Int, val portada: String? = null)

/** Fotos y videos del teléfono. Solo lee: nunca borra ni modifica originales. */
class Medios(private val c: Context) {

    fun permisos(): Array<String> = buildList {
        if (Build.VERSION.SDK_INT >= 33) {
            add(Manifest.permission.READ_MEDIA_IMAGES)
            add(Manifest.permission.READ_MEDIA_VIDEO)
            add(Manifest.permission.POST_NOTIFICATIONS)
        } else {
            add(Manifest.permission.READ_EXTERNAL_STORAGE)
        }
        if (Build.VERSION.SDK_INT >= 34) add(Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED)
        if (Build.VERSION.SDK_INT >= 29) add(Manifest.permission.ACCESS_MEDIA_LOCATION)
        if (Build.VERSION.SDK_INT <= 28) add(Manifest.permission.WRITE_EXTERNAL_STORAGE)
    }.toTypedArray()

    private fun tiene(p: String) = ContextCompat.checkSelfPermission(c, p) == PackageManager.PERMISSION_GRANTED

    fun puedeLeer() = if (Build.VERSION.SDK_INT >= 33) {
        tiene(Manifest.permission.READ_MEDIA_IMAGES) && tiene(Manifest.permission.READ_MEDIA_VIDEO)
    } else {
        tiene(Manifest.permission.READ_EXTERNAL_STORAGE)
    }

    fun conservaUbicacion() = Build.VERSION.SDK_INT < 29 || tiene(Manifest.permission.ACCESS_MEDIA_LOCATION)

    private val colecciones = listOf(
        MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
        MediaStore.Video.Media.EXTERNAL_CONTENT_URI,
    )

    private object Col {
        const val BUCKET = "bucket_id"
        const val BUCKET_NOMBRE = "bucket_display_name"
        const val TOMADA = "datetaken"
    }

    suspend fun carpetas(): List<Carpeta> = withContext(Dispatchers.IO) {
        if (!puedeLeer()) return@withContext emptyList()
        val total = LinkedHashMap<String, Carpeta>()
        for (col in colecciones) {
            // La portada es la foto más nueva; un video solo sirve si no hay fotos
            c.contentResolver.query(col, arrayOf(Col.BUCKET, Col.BUCKET_NOMBRE, MediaStore.MediaColumns._ID), null, null, MediaStore.MediaColumns.DATE_MODIFIED + " DESC")?.use { q ->
                while (q.moveToNext()) {
                    val id = q.getString(0) ?: continue
                    val previo = total[id]
                    total[id] = previo?.copy(cantidad = previo.cantidad + 1)
                        ?: Carpeta(id, q.getString(1) ?: "Sin nombre", 1, ContentUris.withAppendedId(col, q.getLong(2)).toString())
                }
            }
        }
        total.values.sortedByDescending { it.cantidad }
    }

    suspend fun deCarpetas(ids: Set<String>, s: Sesion): List<EnCola> = withContext(Dispatchers.IO) {
        if (ids.isEmpty() || !puedeLeer()) return@withContext emptyList()
        val cuenta = cuentaDe(s)
        val columnas = arrayOf(
            MediaStore.MediaColumns._ID, MediaStore.MediaColumns.DISPLAY_NAME, MediaStore.MediaColumns.MIME_TYPE,
            MediaStore.MediaColumns.SIZE, MediaStore.MediaColumns.DATE_MODIFIED, Col.TOMADA, Col.BUCKET,
        )
        buildList {
            for (col in colecciones) {
                c.contentResolver.query(col, columnas, null, null, null)?.use { q ->
                    while (q.moveToNext()) {
                        if (q.getString(6) !in ids) continue
                        val tamano = q.getLong(3)
                        if (tamano <= 0) continue
                        val uri = ContentUris.withAppendedId(col, q.getLong(0)).toString()
                        val modificado = q.getLong(4) * 1000
                        val tomada = if (q.isNull(5)) 0 else q.getLong(5)
                        add(
                            EnCola(
                                clave = "$cuenta|$uri|$modificado|$tamano", cuenta = cuenta, uri = uri,
                                nombre = q.getString(1) ?: "archivo", mime = q.getString(2), tamano = tamano,
                                creado = if (tomada > 0) tomada else modificado, modificado = modificado,
                            ),
                        )
                    }
                }
            }
        }
    }

    /** Abre el original. Con el permiso concedido conserva la ubicación guardada en la foto. */
    fun abrir(uri: String): InputStream {
        val u = Uri.parse(uri)
        val exacto = if (Build.VERSION.SDK_INT >= 29 && conservaUbicacion()) MediaStore.setRequireOriginal(u) else u
        return c.contentResolver.openInputStream(exacto) ?: throw FileNotFoundException("El archivo ya no está en el teléfono.")
    }

    suspend fun descargar(e: Elemento, api: Immich) = api.original(e.id).use { guardarDescarga(e.nombre, e.mime, it) { } }

    /** Guarda en Descargas/NexumID Cloud. Si algo falla, no deja archivos a medias. */
    suspend fun guardarDescarga(nombre: String, mime: String?, r: Response, avance: (Long) -> Unit) = withContext(Dispatchers.IO) {
        run {
            val cuerpo = r.body ?: throw IOException("Respuesta vacía.")
            val esperado = cuerpo.contentLength()
            fun copiar(salida: java.io.OutputStream) {
                val b = ByteArray(64 * 1024)
                val entrada = cuerpo.byteStream()
                var n = 0L
                while (true) {
                    val x = entrada.read(b)
                    if (x < 0) break
                    salida.write(b, 0, x)
                    n += x
                    avance(n)
                }
                if (esperado >= 0 && n != esperado) throw IOException("La descarga quedó incompleta.")
            }
            if (Build.VERSION.SDK_INT >= 29) {
                val v = ContentValues().apply {
                    put(MediaStore.MediaColumns.DISPLAY_NAME, nombre)
                    mime?.let { put(MediaStore.MediaColumns.MIME_TYPE, it) }
                    put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/NexumID Cloud")
                    put(MediaStore.MediaColumns.IS_PENDING, 1)
                }
                val cr = c.contentResolver
                val uri = cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, v) ?: throw IOException("No se pudo crear el archivo.")
                try {
                    (cr.openOutputStream(uri) ?: throw IOException("No se pudo escribir el archivo.")).use(::copiar)
                    cr.update(uri, ContentValues().apply { put(MediaStore.MediaColumns.IS_PENDING, 0) }, null, null)
                } catch (x: Throwable) {
                    cr.delete(uri, null, null) // solo la descarga incompleta recién creada
                    throw x
                }
            } else {
                @Suppress("DEPRECATION")
                val dir = File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "NexumID Cloud")
                dir.mkdirs()
                val limpio = nombre.replace(Regex("[/\\\\]"), "_")
                var f = File(dir, limpio)
                var n = 1
                while (f.exists()) f = File(dir, "${limpio.substringBeforeLast('.')} (${n++}).${limpio.substringAfterLast('.', "")}")
                try {
                    f.outputStream().use(::copiar)
                } catch (x: Throwable) {
                    f.delete()
                    throw x
                }
                MediaScannerConnection.scanFile(c, arrayOf(f.path), null, null)
            }
        }
    }

    companion object {
        fun cuentaDe(s: Sesion) = s.usuarioId
    }
}
