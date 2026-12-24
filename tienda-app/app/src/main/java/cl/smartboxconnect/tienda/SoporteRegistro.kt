package cl.smartboxconnect.tienda

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.provider.Settings
import java.io.File
import java.io.PrintWriter
import java.io.StringWriter
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Diagnóstico del soporte remoto: guarda los últimos eventos (control conectado/desconectado, cortes…)
 * y el último error grave, para que el técnico los vea en la pestaña «Equipo».
 */
object SoporteRegistro {
    private const val MAX = 12
    private val eventos = ArrayDeque<String>()
    @Volatile private var instalado = false

    fun evento(ctx: Context, texto: String) {
        val l = SimpleDateFormat("HH:mm:ss", Locale.US).format(Date()) + " " + texto
        synchronized(eventos) {
            eventos.addLast(l)
            while (eventos.size > MAX) eventos.removeFirst()
        }
        try { File(ctx.filesDir, "soporte-eventos.txt").writeText(lista().joinToString("\n")) } catch (_: Exception) {}
    }

    fun lista(): List<String> = synchronized(eventos) { eventos.toList() }

    /** Eventos de antes (por si la app se reinició). */
    fun anteriores(ctx: Context): String = try { File(ctx.filesDir, "soporte-eventos.txt").readText() } catch (_: Exception) { "" }

    /** Guarda el error que cierre la app (y deja que Android siga como siempre). */
    fun instalar(ctx: Context) {
        if (instalado) return
        instalado = true
        val app = ctx.applicationContext
        val previo = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { hilo, e ->
            try {
                val sw = StringWriter(); e.printStackTrace(PrintWriter(sw))
                File(app.filesDir, "soporte-error.txt").writeText(
                    SimpleDateFormat("dd-MM HH:mm:ss", Locale.US).format(Date()) + " [" + hilo.name + "]\n" + sw.toString().take(3000))
            } catch (_: Exception) {}
            previo?.uncaughtException(hilo, e)
        }
    }

    fun ultimoError(ctx: Context): String = try {
        File(ctx.filesDir, "soporte-error.txt").readText().lines().take(6).joinToString("\n")
    } catch (_: Exception) { "" }

    /** Estado detallado del control: si está activado en Ajustes y si Android lo tiene conectado. */
    fun estadoControl(ctx: Context): String {
        val conectado = SoporteAccesibilidad.instancia != null
        val lista = try { Settings.Secure.getString(ctx.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES) ?: "" } catch (_: Exception) { "?" }
        val nuestro = ComponentName(ctx, SoporteAccesibilidad::class.java)
        val enAjustes = lista.split(':').any { ComponentName.unflattenFromString(it) == nuestro }
        val general = try { Settings.Secure.getInt(ctx.contentResolver, Settings.Secure.ACCESSIBILITY_ENABLED, 0) == 1 } catch (_: Exception) { false }
        return when {
            conectado -> "Conectado ✓"
            enAjustes -> "Activado en Ajustes pero Android NO lo conectó" + if (!general) " (accesibilidad general apagada)" else ""
            lista.contains(ctx.packageName) -> "Aparece en Ajustes con otro nombre: $lista"
            else -> "Apagado en Ajustes"
        }
    }

    /**
     * Si hay dos apps de Ajustes (pasa en Google TV), Android pregunta cuál usar.
     * Se elige la de TV directamente para que no aparezca esa pregunta.
     */
    fun sinPreguntar(ctx: Context, i: Intent): Intent {
        if (i.`package` != null || i.component != null) return i
        return try {
            @Suppress("DEPRECATION")
            val opciones = ctx.packageManager.queryIntentActivities(i, PackageManager.MATCH_DEFAULT_ONLY)
            if (opciones.size < 2) return i
            val elegida = opciones.firstOrNull { it.activityInfo.packageName == "com.android.tv.settings" }
                ?: opciones.firstOrNull { it.activityInfo.packageName.contains("tv", true) && it.activityInfo.packageName.contains("settings", true) }
                ?: opciones.first()
            Intent(i).setClassName(elegida.activityInfo.packageName, elegida.activityInfo.name)
        } catch (_: Exception) { i }
    }
}
