package cl.smartboxconnect.tienda

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.widget.Toast
import java.io.File

enum class Estado { NO_INSTALADA, INSTALADA, ACTUALIZAR }

object Instalador {
    const val MIME = "application/vnd.android.package-archive"

    fun carpeta(ctx: Context): File =
        File(ctx.getExternalFilesDir(null) ?: ctx.filesDir, "apks").apply { mkdirs() }

    fun puedeInstalar(ctx: Context): Boolean =
        Build.VERSION.SDK_INT < 26 || ctx.packageManager.canRequestPackageInstalls()

    /** Abre el ajuste "Permitir de esta fuente". Algunos TV Box no lo traen: se intenta el de Seguridad. */
    fun pedirPermiso(act: Activity) {
        try {
            act.startActivity(Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:${act.packageName}")))
        } catch (e: ActivityNotFoundException) {
            try {
                act.startActivity(Intent(Settings.ACTION_SECURITY_SETTINGS))
            } catch (e2: ActivityNotFoundException) {
                Toast.makeText(act, "Activa \"Orígenes desconocidos\" en Ajustes > Seguridad", Toast.LENGTH_LONG).show()
            }
        }
    }

    fun instalar(act: Activity, apk: File) {
        val uri = if (Build.VERSION.SDK_INT >= 24) Uri.parse("content://${act.packageName}.apks/${apk.name}")
        else Uri.fromFile(apk)
        val i = Intent(Intent.ACTION_VIEW)
            .setDataAndType(uri, MIME)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
        act.startActivity(i)
    }

    fun abrir(ctx: Context, paquete: String): Boolean {
        if (paquete.isBlank()) return false
        val pm = ctx.packageManager
        val i = pm.getLaunchIntentForPackage(paquete) ?: pm.getLeanbackLaunchIntentForPackage(paquete) ?: return false
        ctx.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        return true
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
