package cl.smartboxconnect.boxitv

import android.annotation.SuppressLint
import android.os.Bundle
import android.content.Intent
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.launch
import kotlinx.coroutines.CancellationException
import android.view.KeyEvent
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.appcompat.app.AppCompatActivity

/** Navegador interno para plugins web y enlaces (muchos TV Box no traen navegador). */
class WebActivity : AppCompatActivity() {
    private var web: WebView? = null

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Look.fullscreen(this)
        val url = intent.getStringExtra("url") ?: run { finish(); return }
        val w = try { WebView(this) } catch (_: Exception) {
            Dialogs.toast(this, "Este equipo no tiene visor web instalado."); finish(); return
        }
        web = w
        w.settings.javaScriptEnabled = true
        w.settings.domStorageEnabled = true
        w.settings.mediaPlaybackRequiresUserGesture = false
        w.settings.loadWithOverviewMode = true
        w.settings.useWideViewPort = true
        w.webViewClient = WebViewClient()
        w.webChromeClient = WebChromeClient()
        setContentView(w)
        if (!intent.getBooleanExtra("football", false)) {
            w.loadUrl(url)
            return
        }
        // El catálogo solo recibe la agenda pública. No tiene puente Android ni acceso a la red.
        w.settings.blockNetworkLoads = true
        w.settings.allowFileAccess = false
        w.settings.allowContentAccess = false
        w.settings.domStorageEnabled = false
        w.webViewClient = object : WebViewClient() {
            @Deprecated("Compatibilidad con Android 5")
            override fun shouldOverrideUrlLoading(view: WebView, link: String): Boolean {
                if (link.startsWith(SportsProvider.SITE)) {
                    startActivity(Intent(this@WebActivity, WebActivity::class.java).putExtra("url", link))
                }
                return true
            }
        }
        w.loadDataWithBaseURL(null, "<body style='background:#060d19;color:white'>Cargando agenda…</body>", "text/html", "utf-8", null)
        lifecycleScope.launch {
            try {
                val html = SportsProvider.html(this@WebActivity, intent.getStringExtra("zone") ?: "Eventos deportivos")
                w.loadDataWithBaseURL(null, html, "text/html", "utf-8", null)
                w.clearHistory()
            } catch (e: CancellationException) { throw e }
            catch (_: Exception) {
                w.loadDataWithBaseURL(null, "<body style='background:#060d19;color:white'>No se pudo cargar la agenda.</body>", "text/html", "utf-8", null)
                Dialogs.confirm(this@WebActivity, "Eventos deportivos", "No se pudo cargar la agenda.", "Reintentar") {
                    recreate()
                }
            }
        }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        val w = web
        if (keyCode == KeyEvent.KEYCODE_BACK && w != null && !intent.getBooleanExtra("football", false) && w.canGoBack()) { w.goBack(); return true }
        return super.onKeyDown(keyCode, event)
    }

    override fun onDestroy() {
        web?.destroy(); web = null
        super.onDestroy()
    }
}
