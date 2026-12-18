package cl.smartboxconnect.tienda

import android.annotation.SuppressLint
import android.content.Context
import android.os.Build
import android.provider.Settings
import org.json.JSONObject
import java.io.File
import java.net.URLEncoder
import java.security.MessageDigest
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Códigos de acceso.
 * - Con servidor (tienda/api.json): cada código sirve para UN solo equipo. Al activarlo,
 *   el servidor lo amarra a este equipo y entrega un token de sesión.
 * - Sin servidor (respaldo): se revisa la lista de huellas tienda/accesos.json.
 */
object Acceso {
    sealed class Resultado {
        class Valido(val vence: String) : Resultado()
        class Rechazado(val motivo: String) : Resultado()
    }

    private const val PREFS = "acceso"
    private const val GRACIA_MS = 3L * 24 * 3600 * 1000 // sin internet se acepta 3 días desde la última revisión

    private fun prefs(ctx: Context) = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    /** Código mostrado al cliente (con guion). */
    fun guardado(ctx: Context): String = prefs(ctx).getString("codigo", "") ?: ""
    fun vence(ctx: Context): String = prefs(ctx).getString("vence", "") ?: ""
    /** Token de sesión de este equipo (lo usa el soporte remoto para identificar al cliente). */
    fun tokenActual(ctx: Context): String = token(ctx)
    private fun token(ctx: Context): String = prefs(ctx).getString("token", "") ?: ""

    fun salir(ctx: Context) {
        prefs(ctx).edit().remove("codigo").remove("token").remove("vence").remove("ok").apply()
    }

    fun normalizar(c: String) = c.uppercase(Locale.ROOT).filter { it in 'A'..'Z' || it in '0'..'9' }
    fun formatear(c: String) = normalizar(c).let { if (it.length == 8) it.substring(0, 4) + "-" + it.substring(4) else it }

    @SuppressLint("HardwareIds")
    fun dispositivo(ctx: Context): String {
        val id = Settings.Secure.getString(ctx.contentResolver, Settings.Secure.ANDROID_ID) ?: ""
        return sha256("sbc:" + id + ":" + Build.MANUFACTURER + ":" + Build.MODEL).take(32)
    }

    private fun version(ctx: Context): String = try {
        ctx.packageManager.getPackageInfo(ctx.packageName, 0).versionName ?: ""
    } catch (e: Exception) { "" }

    // ---------- Servidor ----------

    /** Dirección del servidor, publicada por GitHub en tienda/api.json (se guarda por si no hay internet). */
    fun api(ctx: Context, refrescar: Boolean = false): String {
        val p = prefs(ctx)
        if (refrescar || !p.contains("api")) {
            try {
                val j = JSONObject(Red.texto(Config.API_JSON + "?t=" + System.currentTimeMillis() / 60000))
                p.edit().putString("api", j.optString("url").trimEnd('/')).apply()
            } catch (e: Red.ErrorHttp) {
                if (e.codigo == 404) p.edit().putString("api", "").apply()
            } catch (e: Exception) {
            }
        }
        return p.getString("api", "") ?: ""
    }

    /** Primera vez: activa el código en este equipo. */
    fun activar(ctx: Context, texto: String): Resultado {
        val codigo = normalizar(texto)
        val api = api(ctx, refrescar = true)
        if (api.isBlank()) return verificarLista(ctx, codigo)
        val cuerpo = JSONObject().put("codigo", codigo).put("dispositivo", dispositivo(ctx))
            .put("modelo", Build.MANUFACTURER + " " + Build.MODEL).put("version", version(ctx))
        val (st, j) = try { Red.postJson("$api/v1/activar", cuerpo) } catch (e: Exception) {
            return Resultado.Rechazado("Sin conexión. Conéctate a internet para activar tu código.")
        }
        if (st != 200 || !j.optBoolean("ok")) return Resultado.Rechazado(j.optString("error").ifBlank { "No se pudo activar (error $st)." })
        val vence = j.optString("vence")
        prefs(ctx).edit().putString("codigo", formatear(codigo)).putString("token", j.optString("token"))
            .putString("vence", vence).putLong("ok", System.currentTimeMillis()).apply()
        return Resultado.Valido(vence)
    }

    /** En cada inicio: revisa que el acceso de este equipo siga vigente. */
    fun revisar(ctx: Context): Resultado {
        val api = api(ctx, refrescar = true)
        val tk = token(ctx)
        if (api.isBlank()) return verificarLista(ctx, guardado(ctx))
        // Venía del sistema anterior (sin token): se activa con el mismo código
        if (tk.isBlank()) return if (guardado(ctx).isBlank()) Resultado.Rechazado("") else activar(ctx, guardado(ctx))

        val cuerpo = JSONObject().put("token", tk).put("dispositivo", dispositivo(ctx)).put("version", version(ctx))
        val (st, j) = try { Red.postJson("$api/v1/sesion", cuerpo) } catch (e: Exception) {
            return sinConexion(ctx)
        }
        if (st == 200 && j.optBoolean("ok")) {
            val vence = j.optString("vence")
            prefs(ctx).edit().putString("vence", vence).putLong("ok", System.currentTimeMillis()).apply()
            return Resultado.Valido(vence)
        }
        if (st in 500..599) return sinConexion(ctx)
        prefs(ctx).edit().remove("token").remove("ok").apply()
        return Resultado.Rechazado(j.optString("error").ifBlank { "Tu acceso ya no es válido." })
    }

    private fun sinConexion(ctx: Context): Resultado {
        val ok = prefs(ctx).getLong("ok", 0)
        val vence = vence(ctx)
        return if (System.currentTimeMillis() - ok < GRACIA_MS && (vence.isBlank() || vence >= hoy())) Resultado.Valido(vence)
        else Resultado.Rechazado("Sin conexión. Conéctate a internet para validar tu acceso.")
    }

    /** Enlace de descarga: con servidor, pasa por él para comprobar el acceso. */
    fun urlDescarga(ctx: Context, url: String): String {
        val api = api(ctx)
        val tk = token(ctx)
        if (api.isBlank() || tk.isBlank()) return url
        return "$api/v1/descargar?token=$tk&url=" + URLEncoder.encode(url, "UTF-8")
    }

    // ---------- Respaldo: lista de huellas en GitHub ----------

    private fun verificarLista(ctx: Context, texto: String): Resultado {
        val codigo = normalizar(texto)
        if (codigo.length < 6) return Resultado.Rechazado("")
        val cache = File(ctx.filesDir, "accesos.json")
        val contenido = try {
            Red.texto(Config.ACCESOS_URL + "?t=" + System.currentTimeMillis() / 60000).also { cache.writeText(it) }
        } catch (e: Exception) {
            if (cache.exists()) cache.readText()
            else return Resultado.Rechazado("Sin conexión. Conéctate a internet para validar tu código.")
        }
        return try {
            val raiz = JSONObject(contenido)
            val huella = sha256(raiz.optString("sal") + codigo)
            val lista = raiz.optJSONArray("codigos") ?: return Resultado.Rechazado("Código no válido")
            for (i in 0 until lista.length()) {
                val o = lista.optJSONObject(i) ?: continue
                if (o.optString("h") != huella) continue
                if (!o.optBoolean("activo", true)) return Resultado.Rechazado("Este código fue desactivado. Contacta a Smart Box Connect.")
                val vence = o.optString("vence")
                if (vence.isNotBlank() && vence < hoy()) return Resultado.Rechazado("Tu código venció el ${fecha(vence)}. Pide la renovación a Smart Box Connect.")
                prefs(ctx).edit().putString("codigo", formatear(codigo)).putString("vence", vence).apply()
                return Resultado.Valido(vence)
            }
            Resultado.Rechazado("Código no válido. Revísalo e intenta de nuevo.")
        } catch (e: Exception) {
            Resultado.Rechazado("No se pudo leer la lista de códigos. Intenta más tarde.")
        }
    }

    // ---------- Fechas ----------

    fun fecha(iso: String): String = if (iso.isBlank()) "sin vencimiento" else iso.split("-").reversed().joinToString("-")

    fun hoy(): String = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())

    /** Días que faltan para el vencimiento (null = sin vencimiento). */
    fun diasRestantes(vence: String): Int? {
        if (vence.isBlank()) return null
        return try {
            val f = SimpleDateFormat("yyyy-MM-dd", Locale.US)
            val fin = f.parse(vence) ?: return null
            val ini = f.parse(hoy()) ?: return null
            Math.round((fin.time - ini.time) / 86_400_000.0).toInt()
        } catch (e: Exception) { null }
    }

    private fun sha256(s: String): String =
        MessageDigest.getInstance("SHA-256").digest(s.toByteArray(Charsets.UTF_8))
            .joinToString("") { "%02x".format(it) }
}
