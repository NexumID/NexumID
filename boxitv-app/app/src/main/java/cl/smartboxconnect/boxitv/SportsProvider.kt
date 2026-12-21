package cl.smartboxconnect.boxitv

import android.app.Activity
import android.content.Intent
import androidx.appcompat.app.AppCompatActivity
import kotlinx.coroutines.*
import okhttp3.Request
import java.security.MessageDigest

internal object SportsProvider {
    const val SITE = "https://futbollibrego.org/"
    private const val SCRIPT = "https://raw.githubusercontent.com/xuper-plugin/kino-plugin-futbol-libre/48ed01a67dc6f6bdd286cdf82c375e59d440818d/plugin.js"
    private const val DIGEST = "0339faf4cc7a4b752b9a0d14070f6247c940fba94cb03bc490abf5eb615b7d93"

    fun epic(a: Activity) {
        val pkg = "com.streamapp.mirror"
        val pm = a.packageManager
        val launch = pm.getLaunchIntentForPackage(pkg) ?: pm.getLeanbackLaunchIntentForPackage(pkg)
        if (launch != null) {
            try { a.startActivity(launch) }
            catch (_: Exception) { Dialogs.toast(a, "No se pudo abrir Epic+ TV.") }
        } else if (a is AppCompatActivity) {
            Dialogs.confirm(a, "Epic+ TV", "Epic+ funciona en su aplicación externa. ¿Descargar el instalador desde playlatam.site?", "Descargar") {
                Updater.downloadAndInstall(a, "https://playlatam.site/EpicTV.apk", "EpicTV.apk", false, pkg)
            }
        }
    }

    fun football(a: Activity, name: String) {
        a.startActivity(Intent(a, WebActivity::class.java).putExtra("zone", name).putExtra("football", true).putExtra("url", SITE))
    }

    private fun read(url: String, limit: Long): ByteArray {
        Net.client.newCall(Request.Builder().url(url).build()).execute().use { response ->
            check(response.isSuccessful)
            val source = checkNotNull(response.body).source()
            check(!source.request(limit + 1))
            return source.readByteArray()
        }
    }

    suspend fun html(a: Activity, zone: String): String = withContext(Dispatchers.IO) {
        val agenda = async {
            try { read("https://api.wqxag.com/diaries.json", 1024L * 1024) }
            catch (e: CancellationException) { throw e }
            catch (_: Exception) { "{}".toByteArray() }
        }
        val bytes = read(SCRIPT, 128L * 1024)
        val hash = MessageDigest.getInstance("SHA-256").digest(bytes).joinToString("") { "%02x".format(it) }
        check(hash == DIGEST)
        val script = bytes.toString(Charsets.UTF_8).replace("export async function ", "async function ")
        val data = android.util.Base64.encodeToString(agenda.await(), android.util.Base64.NO_WRAP)
        a.assets.open("football.html").bufferedReader().use { it.readText() }
            .replace("__ZONE__", android.text.TextUtils.htmlEncode(zone)).replace("/*PLUGIN*/", script).replace("__DATA__", data)
    }
}
