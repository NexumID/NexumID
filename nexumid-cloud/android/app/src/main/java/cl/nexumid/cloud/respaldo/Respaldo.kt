package cl.nexumid.cloud.respaldo

import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.content.pm.ServiceInfo
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.work.BackoffPolicy
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.ExistingWorkPolicy
import androidx.work.ForegroundInfo
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import cl.nexumid.cloud.NexumApp
import cl.nexumid.cloud.R
import cl.nexumid.cloud.datos.Ajustes
import cl.nexumid.cloud.datos.EnCola
import cl.nexumid.cloud.datos.Medios
import cl.nexumid.cloud.red.ErrorServidor
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.withContext
import java.io.FileNotFoundException
import java.io.IOException
import java.security.MessageDigest
import java.time.Instant
import java.util.UUID
import java.util.concurrent.TimeUnit

data class Avance(val activo: Boolean = false, val nombre: String = "", val enviado: Long = 0, val total: Long = 0, val aviso: String? = null, val puesto: Int = 0, val de: Int = 0)

object Respaldo {
    private const val MANUAL = "respaldo-manual"
    private const val PERIODICO = "respaldo-periodico"
    internal val turno = Mutex()
    internal val estado = MutableStateFlow(Avance())
    val avance: StateFlow<Avance> = estado

    private fun red(a: Ajustes) = if (a.soloWifi) NetworkType.UNMETERED else NetworkType.CONNECTED

    fun ahora(c: Context, a: Ajustes) {
        if (estado.value.activo) return
        val t = OneTimeWorkRequestBuilder<Trabajo>()
            .setConstraints(Constraints.Builder().setRequiredNetworkType(red(a)).build())
            .setBackoffCriteria(BackoffPolicy.EXPONENTIAL, 30, TimeUnit.SECONDS)
            .build()
        WorkManager.getInstance(c).enqueueUniqueWork(MANUAL, ExistingWorkPolicy.REPLACE, t)
    }

    /** Corta lo que está subiendo. El automático no se desactiva: vuelve en una hora. */
    fun pausar(c: Context, a: Ajustes) {
        WorkManager.getInstance(c).cancelUniqueWork(MANUAL)
        WorkManager.getInstance(c).cancelUniqueWork(PERIODICO)
        programar(c, a, 60)
    }

    fun programar(c: Context, a: Ajustes, esperaMinutos: Long = 0) {
        val wm = WorkManager.getInstance(c)
        if (!a.automatico) {
            wm.cancelUniqueWork(PERIODICO)
            return
        }
        val t = PeriodicWorkRequestBuilder<Trabajo>(15, TimeUnit.MINUTES)
            .setConstraints(
                Constraints.Builder().setRequiredNetworkType(red(a)).setRequiresCharging(a.soloCargando).build(),
            )
            .setBackoffCriteria(BackoffPolicy.EXPONENTIAL, 1, TimeUnit.MINUTES)
            .setInitialDelay(esperaMinutos, TimeUnit.MINUTES)
            .build()
        wm.enqueueUniquePeriodicWork(PERIODICO, ExistingPeriodicWorkPolicy.UPDATE, t)
    }

    fun detener(c: Context) {
        WorkManager.getInstance(c).cancelUniqueWork(MANUAL)
        WorkManager.getInstance(c).cancelUniqueWork(PERIODICO)
    }
}

class Trabajo(c: Context, p: WorkerParameters) : CoroutineWorker(c, p) {
    private val app = c.applicationContext as NexumApp

    override suspend fun getForegroundInfo() = notificacion("Preparando respaldo")

    override suspend fun doWork(): Result {
        // La tarea manual y la periódica nunca suben a la vez
        if (!Respaldo.turno.tryLock()) return Result.success()
        var aviso: String? = null
        try {
            Respaldo.estado.value = Avance(activo = true, nombre = "Buscando archivos nuevos")
            return respaldar { aviso = it }
        } finally {
            Respaldo.estado.value = Avance(aviso = aviso)
            Respaldo.turno.unlock()
        }
    }

    private suspend fun respaldar(avisar: (String) -> Unit): Result {
        val sesion = app.almacen.sesion.value ?: return Result.success()
        if (!app.medios.puedeLeer()) {
            avisar("Falta permiso para leer todas las fotos y videos.")
            return Result.success()
        }
        val cola = app.base.cola()
        val cuenta = Medios.cuentaDe(sesion)
        cola.agregar(app.medios.deCarpetas(app.almacen.ajustes.value.carpetas, sesion))
        if (cola.siguiente(cuenta) == null) {
            terminar()
            return Result.success()
        }
        // En otra Wi-Fi puede haber otro equipo con la misma IP: se comprueba sin enviar el token
        if (!app.immich.responde()) {
            avisar("No encuentro el servidor. Se reintentará solo.")
            return Result.retry()
        }
        var puesto = 0
        while (true) {
            val x = cola.siguiente(cuenta) ?: break
            puesto++
            val de = puesto - 1 + cola.pendientes(cuenta)
            if (app.almacen.sesion.value?.usuarioId != sesion.usuarioId) return Result.success()
            primerPlano(x.nombre)
            try {
                subir(x, puesto, de)
                cola.marcar(x.clave, EnCola.LISTO, 0, null)
            } catch (e: CancellationException) {
                throw e
            } catch (e: FileNotFoundException) {
                cola.marcar(x.clave, EnCola.ERROR, 1, "El archivo ya no está en el teléfono.")
            } catch (e: SecurityException) {
                cola.marcar(x.clave, EnCola.ERROR, 1, "Android no permitió leer el archivo.")
            } catch (e: ErrorServidor) {
                when {
                    e.codigo == 401 -> {
                        avisar("La sesión venció. Cierra sesión y vuelve a entrar.")
                        return Result.success()
                    }
                    e.codigo == 507 -> {
                        avisar(e.message.orEmpty())
                        return Result.success()
                    }
                    e.codigo >= 500 -> if (fallo(x, e.message)) {
                        avisar(e.message.orEmpty())
                        return Result.retry()
                    }
                    else -> cola.marcar(x.clave, EnCola.ERROR, 1, e.message)
                }
            } catch (e: IOException) {
                if (fallo(x, "Se cortó la conexión.")) {
                    avisar("Se cortó la conexión. Se reintentará solo.")
                    return Result.retry()
                }
            }
        }
        terminar()
        return Result.success()
    }

    /** Tras 5 intentos el archivo pasa a error y la cola sigue. Devuelve true si aún se reintentará. */
    private suspend fun fallo(x: EnCola, mensaje: String?): Boolean {
        val quedan = x.intentos + 1 < 5
        app.base.cola().marcar(x.clave, if (quedan) EnCola.PENDIENTE else EnCola.ERROR, 1, mensaje)
        return quedan
    }

    private fun terminar() = app.almacen.cambiar { it.copy(ultimoRespaldo = System.currentTimeMillis()) }

    private suspend fun subir(x: EnCola, puesto: Int, de: Int) = withContext(Dispatchers.IO) {
        Respaldo.estado.value = Avance(true, x.nombre, 0, x.tamano, null, puesto, de)
        // El tamaño se mide al leer: el del catálogo de Android puede no coincidir
        val md = MessageDigest.getInstance("SHA-1")
        var tamano = 0L
        app.medios.abrir(x.uri).use { e ->
            val b = ByteArray(64 * 1024)
            while (true) {
                if (isStopped) throw CancellationException()
                val n = e.read(b)
                if (n < 0) break
                md.update(b, 0, n)
                tamano += n
            }
        }
        val sha1 = md.digest().joinToString("") { "%02x".format(it) }
        if (app.immich.yaExiste(sha1)) return@withContext
        app.immich.subir(
            x.nombre, x.mime, tamano, sha1, Instant.ofEpochMilli(x.creado), Instant.ofEpochMilli(x.modificado),
            { app.medios.abrir(x.uri) },
        ) { Respaldo.estado.value = Avance(true, x.nombre, it, tamano, null, puesto, de) }
    }

    private suspend fun primerPlano(nombre: String) {
        try {
            setForeground(notificacion(nombre))
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            // Desde segundo plano Android 12+ puede negarlo: sigue como tarea normal y continúa luego
        }
    }

    private fun notificacion(texto: String) = notificacionDe(applicationContext, id, 7, "NexumID Cloud: respaldando", texto)
}

internal fun notificacionDe(c: Context, trabajo: UUID, numero: Int, titulo: String, texto: String): ForegroundInfo {
    val nm = c.getSystemService(NotificationManager::class.java)
    nm.createNotificationChannel(NotificationChannel("respaldo", "Respaldo y archivos", NotificationManager.IMPORTANCE_LOW))
    val n = NotificationCompat.Builder(c, "respaldo")
        .setSmallIcon(R.drawable.ic_mono).setContentTitle(titulo).setContentText(texto).setOngoing(true).setSilent(true)
        .addAction(0, "Detener", WorkManager.getInstance(c).createCancelPendingIntent(trabajo))
        .build()
    return if (Build.VERSION.SDK_INT >= 29) ForegroundInfo(numero, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC) else ForegroundInfo(numero, n)
}
