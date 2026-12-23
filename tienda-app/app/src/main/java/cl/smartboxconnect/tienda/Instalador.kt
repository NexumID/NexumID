package cl.smartboxconnect.tienda

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.Settings
import java.io.File

enum class Estado { NO_INSTALADA, INSTALADA, ACTUALIZAR }

/**
 * Instalación de APK compatible desde Android 5 hasta Android 16.
 *
 * Permiso para instalar:
 *  - Android 8 o más (API 26+): permiso por app, "Permitir de esta fuente" (canRequestPackageInstalls).
 *  - Android 7 o menos: interruptor general "Orígenes desconocidos" en Seguridad.
 *
 * Dónde se guardan las descargas (no pide permisos de almacenamiento en ninguna versión):
 *  - Carpeta propia de la app en el almacenamiento externo (Android/data/…/files/apks), o la interna si
 *    el equipo no tiene almacenamiento externo o tiene más espacio adentro. Se elige la que tenga más espacio.
 *  - Android 7+ entrega el APK al instalador con un content:// (ApkProvider); Android 5–6, con file://.
 */
object Instalador {
    const val MIME = "application/vnd.android.package-archive"

    // ---------- Carpeta de descargas ----------

    private fun externa(ctx: Context): File? = try {
        ctx.getExternalFilesDir(null)?.takeIf { Environment.getExternalStorageState(it) == Environment.MEDIA_MOUNTED }
    } catch (e: Exception) { null }

    /** Todas las carpetas donde puede haber APK de la tienda (el ApkProvider busca en ambas). */
    fun carpetas(ctx: Context): List<File> =
        listOfNotNull(externa(ctx)?.let { File(it, "apks") }, File(ctx.filesDir, "apks"))

    /** Carpeta para una descarga nueva: la que tenga más espacio libre. */
    fun carpeta(ctx: Context): File {
        val ext = externa(ctx)?.let { File(it, "apks") }
        val int = File(ctx.filesDir, "apks")
        val elegida = when {
            ext == null -> int
            Build.VERSION.SDK_INT < 24 -> ext // Android 5–6: el instalador lee file:// solo desde la externa
            else -> {
                ext.mkdirs(); int.mkdirs()
                if (int.usableSpace > ext.usableSpace + 50L * 1024 * 1024) int else ext
            }
        }
        return elegida.apply { mkdirs() }
    }

    /**
     * Borra los APK que ya quedaron instalados (o que tienen más de 2 días) para no llenar el equipo.
     * Si el cliente canceló la instalación, el APK se conserva y puede instalarlo sin volver a descargarlo.
     */
    @Suppress("DEPRECATION")
    fun limpiar(ctx: Context) {
        val pm = ctx.packageManager
        val viejo = System.currentTimeMillis() - 2L * 24 * 3600 * 1000
        for (dir in carpetas(ctx)) dir.listFiles()?.forEach { f ->
            if (!f.name.endsWith(".apk")) return@forEach
            val instalado = try {
                val a = pm.getPackageArchiveInfo(f.absolutePath, 0)
                val i = a?.let { pm.getPackageInfo(it.packageName, 0) }
                if (a == null || i == null) false
                else if (Build.VERSION.SDK_INT >= 28) i.longVersionCode >= a.longVersionCode else i.versionCode >= a.versionCode
            } catch (e: Exception) { false }
            if (instalado || f.lastModified() < viejo) f.delete()
        }
    }

    // ---------- Permiso para instalar ----------

    @Suppress("DEPRECATION")
    fun puedeInstalar(ctx: Context): Boolean {
        if (Build.VERSION.SDK_INT >= 26) return ctx.packageManager.canRequestPackageInstalls()
        // Android 7 o menos: "Orígenes desconocidos" (si no se puede leer, el propio instalador lo pedirá)
        return try {
            Settings.Global.getInt(ctx.contentResolver, Settings.Global.INSTALL_NON_MARKET_APPS) == 1
        } catch (e: Exception) {
            try {
                Settings.Secure.getInt(ctx.contentResolver, Settings.Secure.INSTALL_NON_MARKET_APPS) == 1
            } catch (e2: Exception) { true }
        }
    }

    /** Pasos a mano por si el equipo no abre el ajuste directo. */
    fun pasosPermiso(ctx: Context, esTv: Boolean): String = when {
        Build.VERSION.SDK_INT >= 26 && esTv ->
            "Ajustes › Preferencias del dispositivo › Seguridad y restricciones › Fuentes desconocidas › activa ${ctx.getString(R.string.app_name)}."
        Build.VERSION.SDK_INT >= 26 ->
            "Ajustes › Aplicaciones › ${ctx.getString(R.string.app_name)} › Instalar apps desconocidas › Permitir de esta fuente."
        esTv -> "Ajustes › Seguridad y restricciones › activa «Orígenes desconocidos»."
        else -> "Ajustes › Seguridad › activa «Orígenes desconocidos»."
    }

    /** Abre el ajuste más directo que tenga el equipo. Devuelve false si no pudo abrir ninguno. */
    fun pedirPermiso(act: Activity): Boolean {
        val intentos = mutableListOf<Intent>()
        if (Build.VERSION.SDK_INT >= 26) {
            intentos += Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:${act.packageName}"))
            intentos += Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES)
        }
        intentos += Intent(Settings.ACTION_SECURITY_SETTINGS)
        intentos += Intent(Settings.ACTION_SETTINGS)
        for (i in intentos) {
            try {
                act.startActivity(i); return true
            } catch (e: ActivityNotFoundException) {
            } catch (e: SecurityException) {
            }
        }
        return false
    }

    /** Igual que pedirPermiso, pero desde un servicio (soporte remoto): abre el ajuste en una tarea nueva. */
    fun pedirPermisoDesde(ctx: Context): Boolean {
        val intentos = mutableListOf<Intent>()
        if (Build.VERSION.SDK_INT >= 26) {
            intentos += Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:${ctx.packageName}"))
            intentos += Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES)
        }
        intentos += Intent(Settings.ACTION_SECURITY_SETTINGS)
        for (i in intentos) {
            try {
                ctx.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); return true
            } catch (e: Exception) {
            }
        }
        return false
    }

    // ---------- Revisar e instalar ----------

    /** Revisa el APK antes de abrir el instalador. Devuelve un mensaje si no se podrá instalar. */
    @Suppress("DEPRECATION")
    fun revisar(ctx: Context, apk: File): String? {
        val info = try { ctx.packageManager.getPackageArchiveInfo(apk.absolutePath, 0) } catch (e: Exception) { null }
            ?: return "El archivo descargado no es un APK válido. Intenta descargarlo de nuevo."
        val ai = info.applicationInfo ?: return null
        // Android 14+ no deja instalar apps hechas para Android 5 o menos (targetSdk menor a 23)
        if (Build.VERSION.SDK_INT >= 34 && ai.targetSdkVersion in 1..22)
            return "Esta app fue hecha para Android muy antiguo y este equipo (Android 14 o más) no permite instalarla. Pide una versión más nueva a Smart Box Connect."
        // La app pide un Android más nuevo que el del equipo
        val minimo = if (Build.VERSION.SDK_INT >= 24) ai.minSdkVersion else 0
        if (minimo > Build.VERSION.SDK_INT)
            return "Esta app necesita un Android más nuevo que el de este equipo (${nombreAndroid(minimo)} o más; este tiene ${nombreAndroid(Build.VERSION.SDK_INT)})."
        return null
    }

    fun instalar(act: Context, apk: File) {
        val uri: Uri
        if (Build.VERSION.SDK_INT >= 24) {
            uri = Uri.parse("content://${act.packageName}.apks/${apk.name}")
        } else {
            apk.setReadable(true, false) // Android 5–6: el instalador debe poder leerlo
            uri = Uri.fromFile(apk)
        }
        val flags = Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK
        try {
            act.startActivity(Intent(Intent.ACTION_VIEW).setDataAndType(uri, MIME).addFlags(flags))
        } catch (e: ActivityNotFoundException) {
            @Suppress("DEPRECATION")
            act.startActivity(Intent(Intent.ACTION_INSTALL_PACKAGE).setDataAndType(uri, MIME).addFlags(flags))
        }
    }

    fun abrir(ctx: Context, paquete: String): Boolean {
        if (paquete.isBlank()) return false
        val pm = ctx.packageManager
        val i = pm.getLaunchIntentForPackage(paquete) ?: pm.getLeanbackLaunchIntentForPackage(paquete) ?: return false
        ctx.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        return true
    }

    fun nombreAndroid(api: Int): String = when {
        api >= 36 -> "Android 16"
        api == 35 -> "Android 15"
        api == 34 -> "Android 14"
        api == 33 -> "Android 13"
        api >= 31 -> "Android 12"
        api == 30 -> "Android 11"
        api == 29 -> "Android 10"
        api == 28 -> "Android 9"
        api >= 26 -> "Android 8"
        api >= 24 -> "Android 7"
        api >= 23 -> "Android 6"
        else -> "Android 5"
    }

    @Suppress("DEPRECATION")
    fun estado(ctx: Context, app: AppItem): Estado {
        if (app.paquete.isBlank()) return Estado.NO_INSTALADA
        val pi = try {
            ctx.packageManager.getPackageInfo(app.paquete, 0)
        } catch (e: PackageManager.NameNotFoundException) {
            return Estado.NO_INSTALADA
        }
        if (app.versionCode > 0) {
            val instalado = if (Build.VERSION.SDK_INT >= 28) pi.longVersionCode else pi.versionCode.toLong()
            return if (instalado < app.versionCode) Estado.ACTUALIZAR else Estado.INSTALADA
        }
        if (app.version.isNotBlank() && compararVersiones(pi.versionName ?: "", app.version) < 0) return Estado.ACTUALIZAR
        return Estado.INSTALADA
    }

    /** "1.2.10" vs "1.2.9" -> positivo. */
    fun compararVersiones(a: String, b: String): Int {
        val x = a.split(Regex("\\D+")).filter { it.isNotEmpty() }.map { it.toLongOrNull() ?: 0L }
        val y = b.split(Regex("\\D+")).filter { it.isNotEmpty() }.map { it.toLongOrNull() ?: 0L }
        for (i in 0 until maxOf(x.size, y.size)) {
            val d = x.getOrElse(i) { 0L }.compareTo(y.getOrElse(i) { 0L })
            if (d != 0) return d
        }
        return 0
    }
}
