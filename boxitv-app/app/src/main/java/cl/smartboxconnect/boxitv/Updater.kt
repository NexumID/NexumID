package cl.smartboxconnect.boxitv

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.LinearLayout
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.FileProvider
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.File

/**
 * Actualizaciones: la app lee update.json del repo. Si hay una versión mayor, avisa,
 * descarga la APK y la instala encima (misma firma = se conservan favoritos y ajustes).
 */
object Updater {
    class Info(val code: Int, val name: String, val apk: String, val notes: String, val force: Boolean)

    private var pendingApk: File? = null

    private suspend fun fetch(): Info? = withContext(Dispatchers.IO) {
        try {
            val j = JSONObject(Net.text(Net.fresh(Repo.updateUrl())))
            Info(j.optInt("versionCode"), j.optString("versionName"), j.optString("apk"), j.optString("notas"), j.optBoolean("obligatoria", false))
        } catch (_: Exception) { null }
    }

    fun check(act: AppCompatActivity, manual: Boolean) {
        act.lifecycleScope.launch {
            val info = fetch()
            Prefs.lastUpdateCheck = System.currentTimeMillis()
            if (info == null) { if (manual) Dialogs.toast(act, "No se pudo revisar. Comprueba tu internet."); return@launch }
            if (info.code <= BuildConfig.VERSION_CODE || info.apk.isEmpty()) {
                if (manual) Dialogs.toast(act, "Ya tienes la última versión (${BuildConfig.VERSION_NAME})."); return@launch
            }
            if (!manual && !info.force && Prefs.skippedVersion == info.code) return@launch
            if (act.isFinishing) return@launch
            val b = AlertDialog.Builder(act)
                .setTitle("¡Nueva versión de Boxi TV! ${info.name}")
                .setMessage(info.notes.ifBlank { "Hay mejoras nuevas disponibles." } + "\n\nTus favoritos y ajustes se mantienen.")
                .setPositiveButton("Actualizar ahora") { _, _ -> download(act, info) }
                .setCancelable(!info.force)
            if (!info.force) b.setNegativeButton("Después") { _, _ -> Prefs.skippedVersion = info.code }
            b.show()
        }
    }

    fun download(act: AppCompatActivity, info: Info) {
        downloadAndInstall(act, info.apk, "BoxiTV-${info.code}.apk", checkSelf = true)
    }

    /** También lo usan los plugins tipo APK. */
    fun downloadAndInstall(act: AppCompatActivity, url: String, fileName: String, checkSelf: Boolean, expectedPackage: String? = null) {
        val bar = ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal).apply { max = 100; isIndeterminate = true }
        val txt = TextView(act).apply { text = "Descargando…"; setTextColor(android.graphics.Color.WHITE) }
        val box = LinearLayout(act).apply {
            orientation = LinearLayout.VERTICAL
            val p = Look.dpi(act, 20); setPadding(p, p, p, p)
            addView(txt); addView(bar)
        }
        val dlg = AlertDialog.Builder(act).setTitle("Descargando").setView(box).setCancelable(false).show()
        act.lifecycleScope.launch {
            val dir = act.getExternalFilesDir(null) ?: act.cacheDir
            val f = File(dir, fileName.replace(Regex("[^A-Za-z0-9._-]"), "_"))
            val ok = withContext(Dispatchers.IO) {
                try {
                    dir.listFiles()?.filter { it.name.endsWith(".apk") }?.forEach { it.delete() }
                    Net.download(url, f) { done, total ->
                        if (total > 0) act.runOnUiThread {
                            bar.isIndeterminate = false
                            bar.progress = (done * 100 / total).toInt()
                            txt.text = "Descargando… ${done / 1_048_576} de ${total / 1_048_576} MB"
                        }
                    }
                    true
                } catch (_: Exception) { false }
            }
            dlg.dismiss()
            if (!ok) { Dialogs.toast(act, "No se pudo descargar. Intenta de nuevo."); return@launch }
            if (checkSelf || expectedPackage != null) {
                // Seguridad: solo instalar si es realmente Boxi TV y es más nueva
                @Suppress("DEPRECATION")
                val pi = act.packageManager.getPackageArchiveInfo(f.absolutePath, 0)
                if (pi == null || pi.packageName != (expectedPackage ?: act.packageName)) {
                    Dialogs.toast(act, "El archivo descargado no es una actualización válida."); f.delete(); return@launch
                }
            }
            install(act, f)
        }
    }

    fun install(act: Activity, f: File) {
        if (Build.VERSION.SDK_INT >= 26 && !act.packageManager.canRequestPackageInstalls()) {
            pendingApk = f
            Dialogs.toast(act, "Activa \"Permitir de esta fuente\" para Boxi TV y vuelve atrás.")
            try {
                act.startActivity(Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + act.packageName)))
                return
            } catch (_: Exception) { /* algunos TV Box no tienen esta pantalla: intentamos igual */ }
        }
        pendingApk = null
        val i = Intent(Intent.ACTION_VIEW).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        if (Build.VERSION.SDK_INT >= 24) {
            val uri = FileProvider.getUriForFile(act, act.packageName + ".files", f)
            i.setDataAndType(uri, "application/vnd.android.package-archive")
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        } else {
            f.setReadable(true, false)
            i.setDataAndType(Uri.fromFile(f), "application/vnd.android.package-archive")
        }
        try { act.startActivity(i) } catch (_: ActivityNotFoundException) {
            Dialogs.toast(act, "Este equipo no permite instalar desde la app.")
        }
    }

    /** Al volver de la pantalla de permisos, retoma la instalación. */
    fun resumePending(act: Activity) {
        val f = pendingApk ?: return
        if (Build.VERSION.SDK_INT >= 26 && !act.packageManager.canRequestPackageInstalls()) return
        if (f.exists()) install(act, f) else pendingApk = null
    }
}
