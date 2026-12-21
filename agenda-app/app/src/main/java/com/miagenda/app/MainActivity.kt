package com.miagenda.app

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.OpenableColumns
import android.provider.Settings
import android.webkit.JavascriptInterface
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient

class MainActivity : Activity() {

    private lateinit var web: WebView

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.statusBarColor = 0xFF0A1A4A.toInt()
        window.navigationBarColor = 0xFF070B17.toInt()
        Alarms.ensureChannel(this)
        AlarmService.ensureChannel(this)

        web = WebView(this)
        web.setBackgroundColor(0xFF070B17.toInt())
        setContentView(web)

        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        web.settings.mediaPlaybackRequiresUserGesture = false
        web.addJavascriptInterface(Bridge(), "Android")
        web.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest): Boolean {
                val u = request.url
                if (u.scheme == "http" || u.scheme == "https") {
                    startActivity(Intent(Intent.ACTION_VIEW, u))
                    return true
                }
                return false
            }
        }
        web.loadUrl("file:///android_asset/index.html")
        askNotifications()
    }

    override fun onResume() {
        super.onResume()
        if (::web.isInitialized) web.evaluateJavascript("window.onAppResume && window.onAppResume()", null)
    }

    private fun askNotifications(): Boolean {
        if (Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 1)
            return true
        }
        return false
    }

    override fun onRequestPermissionsResult(code: Int, perms: Array<out String>, res: IntArray) {
        super.onRequestPermissionsResult(code, perms, res)
        // Si el sistema ya no muestra el cuadro (se rechazó antes), abrimos los ajustes.
        if (code == 2 && (res.isEmpty() || res[0] != PackageManager.PERMISSION_GRANTED)) open("notif_settings")
        web.evaluateJavascript("window.onAppResume && window.onAppResume()", null)
    }

    private fun open(what: String) {
        val pkg = Uri.parse("package:$packageName")
        val i = when (what) {
            "notif" -> {
                if (Build.VERSION.SDK_INT >= 33 &&
                    checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
                ) {
                    requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 2)
                    return
                }
                Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            }
            "notif_settings" -> Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            "exact" -> if (Build.VERSION.SDK_INT >= 31) Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, pkg) else null
            "battery" -> Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, pkg)
            "fullscreen" -> if (Build.VERSION.SDK_INT >= 34) Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT, pkg) else null
            "sound" -> Intent(Settings.ACTION_SOUND_SETTINGS)
            else -> Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, pkg)
        } ?: return
        try {
            startActivity(i)
        } catch (e: Exception) {
            try {
                startActivity(
                    if (what == "battery") Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)
                    else Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, pkg)
                )
            } catch (_: Exception) {
            }
        }
    }

    private fun pickSound(kind: String) {
        try {
            if (kind == "file") {
                startActivityForResult(
                    Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("audio/*"), 11
                )
            } else {
                val cur = Ajustes.uri(this)
                startActivityForResult(
                    Intent(RingtoneManager.ACTION_RINGTONE_PICKER)
                        .putExtra(RingtoneManager.EXTRA_RINGTONE_TYPE, RingtoneManager.TYPE_ALARM or RingtoneManager.TYPE_RINGTONE)
                        .putExtra(RingtoneManager.EXTRA_RINGTONE_TITLE, "Tono de alarma")
                        .putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_DEFAULT, true)
                        .putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_SILENT, false)
                        .putExtra(
                            RingtoneManager.EXTRA_RINGTONE_EXISTING_URI,
                            if (cur.isEmpty()) Settings.System.DEFAULT_ALARM_ALERT_URI else Uri.parse(cur)
                        ),
                    10
                )
            }
        } catch (_: Exception) {
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(req: Int, res: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(req, res, data)
        if (res != RESULT_OK || data == null) return
        if (req == 10) {
            @Suppress("DEPRECATION")
            val u: Uri = data.getParcelableExtra(RingtoneManager.EXTRA_RINGTONE_PICKED_URI) ?: return
            if (u == Settings.System.DEFAULT_ALARM_ALERT_URI) {
                Ajustes.set(this, "uri", "")
            } else {
                val name = try { RingtoneManager.getRingtone(this, u)?.getTitle(this) } catch (_: Exception) { null }
                Ajustes.set(this, "uri", u.toString())
                Ajustes.set(this, "name", name ?: "Tono del teléfono")
            }
        } else if (req == 11) {
            val u = data.data ?: return
            try {
                contentResolver.takePersistableUriPermission(u, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            } catch (_: Exception) {
            }
            var name = "Audio elegido"
            try {
                contentResolver.query(u, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use {
                    if (it.moveToFirst()) name = it.getString(0) ?: name
                }
            } catch (_: Exception) {
            }
            Ajustes.set(this, "uri", u.toString())
            Ajustes.set(this, "name", name.substringBeforeLast('.'))
        }
        web.evaluateJavascript("window.onAppResume && window.onAppResume()", null)
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        web.evaluateJavascript("window.cerrarHoja ? window.cerrarHoja() : false") { r ->
            if (r != "true") {
                @Suppress("DEPRECATION")
                super.onBackPressed()
            }
        }
    }

    inner class Bridge {
        @JavascriptInterface
        fun setAlarms(json: String) = Alarms.setAll(applicationContext, json)

        @JavascriptInterface
        fun isApp(): Boolean = true

        @JavascriptInterface
        fun status(): String = Alarms.status(applicationContext).toString()

        @JavascriptInterface
        fun test() = Alarms.test(applicationContext)

        @JavascriptInterface
        fun fix(what: String) = runOnUiThread { open(what) }

        @JavascriptInterface
        fun takeEvents(): String = Eventos.take(applicationContext)

        @JavascriptInterface
        fun getSettings(): String = Ajustes.json(applicationContext).toString()

        @JavascriptInterface
        fun setSetting(key: String, value: String) = Ajustes.set(applicationContext, key, value)

        @JavascriptInterface
        fun pick(kind: String) = runOnUiThread { pickSound(kind) }

        @JavascriptInterface
        fun preview() = Prueba.play(applicationContext)

        @JavascriptInterface
        fun stopPreview() = Prueba.stop()
    }
}
