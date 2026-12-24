package cl.smartboxconnect.tienda

import android.content.ComponentName
import android.content.Context
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import org.json.JSONObject

/**
 * Soporte remoto: estado compartido entre la pantalla (SoporteActivity) y el servicio (SoporteServicio).
 *
 * Funciona desde Android 7 (API 24), que es desde donde la Accesibilidad puede tocar la pantalla.
 * El servidor es sbc-soporte: su dirección sale de tienda/api.json cambiando "sbc-tienda" por "sbc-soporte".
 */
object Soporte {
    const val MIN_SDK = 24

    enum class Fase { INACTIVO, PIDIENDO, ESPERANDO, CONECTADO }

    @Volatile var fase = Fase.INACTIVO
        private set
    @Volatile var codigo = ""
        private set
    /** Último aviso para el cliente (por qué terminó, un error…). */
    @Volatile var aviso = ""
        private set

    /** El cliente fue a Ajustes desde la pantalla de soporte: al activar el control, la tienda vuelve sola. */
    @Volatile var volverTrasActivar = false

    private val main = Handler(Looper.getMainLooper())
    private val oyentes = mutableListOf<() -> Unit>()

    fun disponible() = Build.VERSION.SDK_INT >= MIN_SDK

    fun escuchar(f: () -> Unit) { synchronized(oyentes) { oyentes += f } }
    fun dejar(f: () -> Unit) { synchronized(oyentes) { oyentes -= f } }

    fun cambiar(f: Fase, cod: String = codigo, msg: String = "") {
        fase = f
        codigo = if (f == Fase.INACTIVO) "" else cod
        aviso = msg
        main.post { synchronized(oyentes) { oyentes.toList() }.forEach { it() } }
    }

    fun limpiarAviso() { aviso = "" }

    /** Dirección del servidor de soporte (vacía si la tienda no usa servidor). */
    fun servidor(ctx: Context): String {
        val api = Acceso.api(ctx)
        if (api.isBlank()) return ""
        return api.replace("sbc-tienda", "sbc-soporte").trimEnd('/')
    }

    class Solicitud(val codigo: String, val ws: String, val expira: String)

    /** Pide ayuda al servidor. Se llama desde un hilo aparte (usa internet). */
    fun pedir(ctx: Context): Solicitud {
        val base = servidor(ctx)
        if (base.isBlank()) throw IllegalStateException("El soporte remoto no está disponible en este momento. Escríbenos por WhatsApp.")
        val tk = Acceso.tokenActual(ctx)
        if (tk.isBlank()) throw IllegalStateException("Primero ingresa tu código de acceso en la tienda.")
        val cuerpo = JSONObject()
            .put("token", tk)
            .put("dispositivo", Acceso.dispositivo(ctx))
            .put("modelo", (Build.MANUFACTURER + " " + Build.MODEL).trim())
            .put("android", Build.VERSION.RELEASE)
            .put("version", version(ctx))
        val (st, j) = try { Red.postJson("$base/v1/pedir", cuerpo) } catch (e: Exception) {
            throw IllegalStateException("Sin conexión. Revisa el internet del equipo e intenta de nuevo.")
        }
        if (st != 200 || !j.optBoolean("ok")) throw IllegalStateException(j.optString("error").ifBlank { "No se pudo pedir ayuda (error $st)." })
        return Solicitud(j.optString("codigo"), j.optString("ws"), j.optString("expira"))
    }

    fun version(ctx: Context): String = try {
        ctx.packageManager.getPackageInfo(ctx.packageName, 0).versionName ?: ""
    } catch (e: Exception) { "" }

    /** ¿Android tiene conectado el control remoto (Accesibilidad)? Es lo único que importa para manejar el equipo. */
    fun controlActivo(ctx: Context): Boolean = SoporteAccesibilidad.instancia != null

    /** ¿El interruptor de «Soporte remoto SBC» está encendido en Ajustes (aunque Android no lo haya conectado)? */
    fun controlEnAjustes(ctx: Context): Boolean {
        if (SoporteAccesibilidad.instancia != null) return true
        val nuestro = ComponentName(ctx, SoporteAccesibilidad::class.java)
        val lista = try {
            Settings.Secure.getString(ctx.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES) ?: ""
        } catch (e: Exception) { "" }
        return lista.split(':').any { ComponentName.unflattenFromString(it) == nuestro }
    }

    /**
     * Activación automática del control remoto.
     * Algunos TV (por ejemplo ciertos Google TV) apagan el control apenas se sale de Ajustes. Si el técnico da una vez
     * por ADB el permiso WRITE_SECURE_SETTINGS, la tienda lo enciende sola y lo vuelve a encender si el equipo lo apaga:
     *   adb shell pm grant cl.smartboxconnect.tienda android.permission.WRITE_SECURE_SETTINGS
     */
    fun puedeAutoActivar(ctx: Context): Boolean =
        ctx.checkCallingOrSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == android.content.pm.PackageManager.PERMISSION_GRANTED

    fun autoActivar(ctx: Context): Boolean {
        if (!puedeAutoActivar(ctx)) return false
        return try {
            val cr = ctx.contentResolver
            val nuestro = ComponentName(ctx, SoporteAccesibilidad::class.java)
            val actual = Settings.Secure.getString(cr, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES) ?: ""
            val lista = actual.split(':').filter { it.isNotBlank() }
            if (lista.none { ComponentName.unflattenFromString(it) == nuestro })
                Settings.Secure.putString(cr, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES, (lista + nuestro.flattenToString()).joinToString(":"))
            Settings.Secure.putInt(cr, Settings.Secure.ACCESSIBILITY_ENABLED, 1)
            true
        } catch (e: Exception) { false }
    }

    /** "482913" -> "482 913" (más fácil de dictar). */
    fun formatear(c: String) = if (c.length == 6) c.substring(0, 3) + " " + c.substring(3) else c
}
