package cl.nexumid.cloud.respaldo

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import androidx.work.BackoffPolicy
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.Data
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.WorkInfo
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import androidx.work.workDataOf
import cl.nexumid.cloud.NexumApp
import cl.nexumid.cloud.red.Archivo
import cl.nexumid.cloud.red.ErrorServidor
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext
import java.io.FileNotFoundException
import java.io.IOException
import java.util.UUID
import java.util.concurrent.TimeUnit

data class Transferencia(val id: UUID, val nombre: String, val subida: Boolean, val hecho: Long, val total: Long, val estado: WorkInfo.State, val error: String?)

/** Cola persistente de subidas y descargas de Nextcloud. WorkManager la conserva si se cierra la app. */
object Archivos {
    private const val COLA = "archivos"

    /** Una transferencia a la vez; cancelar una no afecta a las demás. */
    internal val turno = Mutex()

    fun subir(c: Context, uri: Uri, carpeta: String) {
        // Permite retomar la subida aunque Android cierre la app
        try {
            c.contentResolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
        } catch (_: SecurityException) {
            // Algunos proveedores no lo ofrecen: la subida funciona mientras la app siga viva
        }
        val (nombre, tamano) = datos(c, uri)
        encolar(c, workDataOf("subida" to true, "uri" to uri.toString(), "carpeta" to carpeta, "nombre" to nombre, "total" to tamano, "clave" to UUID.randomUUID().toString()), nombre, true)
    }

    fun bajar(c: Context, a: Archivo) =
        encolar(c, workDataOf("subida" to false, "ruta" to a.ruta, "nombre" to a.nombre, "mime" to a.mime, "total" to a.tamano), a.nombre, false)

    private fun encolar(c: Context, d: Data, nombre: String, subida: Boolean) {
        val t = OneTimeWorkRequestBuilder<TrabajoArchivo>().setInputData(d).addTag(COLA).addTag((if (subida) "s:" else "b:") + nombre)
            .setConstraints(Constraints.Builder().setRequiredNetworkType(NetworkType.CONNECTED).build())
            .setBackoffCriteria(BackoffPolicy.LINEAR, 15, TimeUnit.SECONDS).build()
        WorkManager.getInstance(c).enqueue(t)
    }

    private fun datos(c: Context, uri: Uri): Pair<String, Long> {
        c.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE), null, null, null)?.use { q ->
            if (q.moveToFirst()) return (q.getString(0) ?: "archivo").replace('/', '_') to if (q.isNull(1)) -1L else q.getLong(1)
        }
        return "archivo" to -1L
    }

    fun lista(c: Context): Flow<List<Transferencia>> = WorkManager.getInstance(c).getWorkInfosByTagFlow(COLA).map { l ->
        l.mapNotNull { w ->
            val marca = w.tags.firstOrNull { it.startsWith("s:") || it.startsWith("b:") } ?: return@mapNotNull null
            Transferencia(w.id, marca.drop(2), marca.startsWith("s:"), w.progress.getLong("hecho", 0), w.progress.getLong("total", 0), w.state, w.outputData.getString("error"))
        }
    }

    fun cancelar(c: Context, id: UUID) = WorkManager.getInstance(c).cancelWorkById(id)
    fun cancelarTodo(c: Context) = WorkManager.getInstance(c).cancelAllWorkByTag(COLA)
    fun limpiar(c: Context) = WorkManager.getInstance(c).pruneWork()
}

class TrabajoArchivo(c: Context, p: WorkerParameters) : CoroutineWorker(c, p) {
    private val app = c.applicationContext as NexumApp

    override suspend fun getForegroundInfo() = notificacionDe(applicationContext, id, 8, "NexumID Cloud: archivos", inputData.getString("nombre").orEmpty())

    override suspend fun doWork(): Result {
        val nombre = inputData.getString("nombre").orEmpty()
        try {
            setForeground(getForegroundInfo())
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            // Desde segundo plano Android puede negarlo: sigue como tarea normal
        }
        return try {
            Archivos.turno.withLock { if (inputData.getBoolean("subida", false)) subir(nombre) else bajar(nombre) }
            Result.success()
        } catch (e: CancellationException) {
            throw e
        } catch (e: FileNotFoundException) {
            fallo("No se pudo leer el archivo del teléfono.")
        } catch (e: SecurityException) {
            fallo("Android ya no permite leer el archivo. Elígelo otra vez.")
        } catch (e: ErrorServidor) {
            if ((e.codigo >= 500 && e.codigo != 507 || e.codigo == 423) && runAttemptCount < 5) Result.retry() else fallo(e.message)
        } catch (e: IOException) {
            if (runAttemptCount < 8) Result.retry() else fallo("Se perdió la conexión con el servidor.")
        }
    }

    // success y no failure: un archivo con error no debe cancelar los que siguen en la cola
    private fun fallo(m: String?) = Result.success(workDataOf("error" to (m ?: "Error desconocido")))

    private suspend fun avance(hecho: Long, total: Long) = setProgress(workDataOf("hecho" to hecho, "total" to total))

    private suspend fun subir(nombre: String) = withContext(Dispatchers.IO) {
        val uri = Uri.parse(inputData.getString("uri"))
        val abrir = { applicationContext.contentResolver.openInputStream(uri) ?: throw FileNotFoundException() }
        // Se cuenta el tamaño real si el proveedor no lo informa
        val total = inputData.getLong("total", -1).takeIf { it >= 0 } ?: abrir().use { e ->
            val b = ByteArray(64 * 1024)
            var t = 0L
            while (true) { val n = e.read(b); if (n < 0) break; t += n }
            t
        }
        val carpeta = inputData.getString("carpeta").orEmpty()
        val clave = inputData.getString("clave")!!
        // El nombre elegido se guarda para que un reintento use el mismo destino
        val memoria = applicationContext.getSharedPreferences("transferencias", Context.MODE_PRIVATE)
        val final = memoria.getString(clave, null) ?: app.nube.nombreLibre(carpeta, nombre).also { memoria.edit().putString(clave, it).commit() }
        val destino = listOf(carpeta, final).filter { it.isNotEmpty() }.joinToString("/")
        avance(0, total)
        app.nube.subir(destino, total, System.currentTimeMillis(), clave, abrir, { !isStopped }) { avance(it, total) }
        memoria.edit().remove(clave).apply()
        app.cambiosNube.value++
    }

    private suspend fun bajar(nombre: String) {
        val total = inputData.getLong("total", 0)
        app.nube.abrir(inputData.getString("ruta").orEmpty()).use { r ->
            var ultimo = 0L
            app.medios.guardarDescarga(nombre, inputData.getString("mime"), r) { n ->
                if (isStopped) throw IOException("Detenida")
                if (n - ultimo > 512 * 1024) { ultimo = n; setProgressAsync(workDataOf("hecho" to n, "total" to total)) }
            }
        }
    }
}
